package main

import (
	"encoding/json"
	"fmt"
	"io"
	"net/http"
	"os"
	"strings"
	"time"
)

const OPENMETEO_API_URL = "https://api.open-meteo.com/v1/forecast"
const LATITUDE = "14.5375"
const LONGITUDE = "121.0014"

var weatherIcons = map[string]string{
	"Clear":             "󰖙",
	"Sunny":             "󰖙",
	"PartlyCloudy":      "󰖕",
	"Cloudy":            "󰖐",
	"Overcast":          "󰖐",
	"Mist":              "󰖑",
	"Fog":               "󰖑",
	"LightRain":         "󰖗",
	"HeavyRain":         "󰖖",
	"Rain":              "󰖗",
	"LightSnow":         "󰖘",
	"HeavySnow":         "󰖘",
	"Snow":              "󰖘",
	"Thunderstorm":      "󰖓",
	"ThunderyShowers":   "󰖓",
	"ThunderySnow":      "󰖓",
	"Drizzle":           "󰖗",
	"LightShowers":      "󰖗",
	"HeavyShowers":      "󰖖",
	"LightSleet":        "󰖘",
	"HeavySleet":        "󰖘",
	"Sleet":             "󰖘",
	"Clear Night":       "󰖔",
	"PartlyCloudyNight": "󰼱",
}

var weatherCodeIcons = map[int]string{
	0:  "󰖙", // Clear sky
	1:  "󰖙", // Mainly clear
	2:  "󰖕", // Partly cloudy
	3:  "󰖐", // Overcast
	45: "󰖑", // Fog
	48: "󰖑", // Depositing rime fog
	51: "󰖗", // Light drizzle
	53: "󰖗", // Moderate drizzle
	55: "󰖗", // Dense drizzle
	56: "󰖘", // Light freezing drizzle
	57: "󰖘", // Dense freezing drizzle
	61: "󰖗", // Slight rain
	63: "󰖗", // Moderate rain
	65: "󰖖", // Heavy rain
	66: "󰖘", // Light freezing rain
	67: "󰖘", // Heavy freezing rain
	71: "󰖘", // Slight snow fall
	73: "󰖘", // Moderate snow fall
	75: "󰖘", // Heavy snow fall
	77: "󰖘", // Snow grains
	80: "󰖗", // Slight rain showers
	81: "󰖖", // Moderate rain showers
	82: "󰖖", // Violent rain showers
	85: "󰖘", // Slight snow showers
	86: "󰖘", // Heavy snow showers
	95: "󰖓", // Thunderstorm
	96: "󰖓", // Thunderstorm with slight hail
	99: "󰖓", // Thunderstorm with heavy hail
}

type OpenMeteoResponse struct {
	Latitude       float64 `json:"latitude"`
	Longitude      float64 `json:"longitude"`
	CurrentWeather struct {
		Temperature   float64 `json:"temperature"`
		Windspeed     float64 `json:"windspeed"`
		Winddirection float64 `json:"winddirection"`
		Weathercode   int     `json:"weathercode"`
		Time          string  `json:"time"`
	} `json:"current_weather"`
	Hourly struct {
		Time                []string  `json:"time"`
		Temperature         []float64 `json:"temperature_2m"`
		RelativeHumidity    []int     `json:"relativehumidity_2m"`
		ApparentTemperature []float64 `json:"apparent_temperature"`
		Precipitation       []float64 `json:"precipitation"`
	} `json:"hourly"`
}

type WaybarOutput struct {
	Text    string `json:"text"`
	Tooltip string `json:"tooltip"`
	Alt     string `json:"alt"`
	Class   string `json:"class"`
}

func getIcon(weatherCode int) string {
	if icon, exists := weatherCodeIcons[weatherCode]; exists {
		return icon
	}
	return "󰖐"
}

func getConditionText(weatherCode int) string {
	conditions := map[int]string{
		0:  "Clear sky",
		1:  "Mainly clear",
		2:  "Partly cloudy",
		3:  "Overcast",
		45: "Fog",
		48: "Depositing rime fog",
		51: "Light drizzle",
		53: "Moderate drizzle",
		55: "Dense drizzle",
		56: "Light freezing drizzle",
		57: "Dense freezing drizzle",
		61: "Slight rain",
		63: "Moderate rain",
		65: "Heavy rain",
		66: "Light freezing rain",
		67: "Heavy freezing rain",
		71: "Slight snow",
		73: "Moderate snow",
		75: "Heavy snow",
		77: "Snow grains",
		80: "Slight rain showers",
		81: "Moderate rain showers",
		82: "Violent rain showers",
		85: "Slight snow showers",
		86: "Heavy snow showers",
		95: "Thunderstorm",
		96: "Thunderstorm with slight hail",
		99: "Thunderstorm with heavy hail",
	}
	if condition, exists := conditions[weatherCode]; exists {
		return condition
	}
	return "Unknown"
}

func getWindDirection(degrees float64) string {
	directions := []string{"N", "NNE", "NE", "ENE", "E", "ESE", "SE", "SSE", "S", "SSW", "SW", "WSW", "W", "WNW", "NW", "NNW"}
	index := int((degrees + 11.25) / 22.5)
	return directions[index%16]
}

func getWeather() (WaybarOutput, error) {
	url := fmt.Sprintf("%s?latitude=%s&longitude=%s&current_weather=true&hourly=temperature_2m,relativehumidity_2m,apparent_temperature,precipitation&timezone=auto",
		OPENMETEO_API_URL, LATITUDE, LONGITUDE)

	client := &http.Client{
		Timeout: 10 * time.Second,
	}

	resp, err := client.Get(url)
	if err != nil {
		return WaybarOutput{}, err
	}
	defer resp.Body.Close()

	if resp.StatusCode != http.StatusOK {
		return WaybarOutput{}, fmt.Errorf("API error: %s", resp.Status)
	}

	body, err := io.ReadAll(resp.Body)
	if err != nil {
		return WaybarOutput{}, err
	}

	var weather OpenMeteoResponse
	if err := json.Unmarshal(body, &weather); err != nil {
		return WaybarOutput{}, err
	}

	current := weather.CurrentWeather

	// Find current hour in hourly data for humidity and feels like
	currentHour := 0
	humidity := 0
	feelsLike := current.Temperature
	precipitation := 0.0

	if len(weather.Hourly.Time) > 0 {
		for i, t := range weather.Hourly.Time {
			if strings.HasPrefix(t, current.Time) {
				currentHour = i
				break
			}
		}
		if currentHour < len(weather.Hourly.RelativeHumidity) {
			humidity = weather.Hourly.RelativeHumidity[currentHour]
		}
		if currentHour < len(weather.Hourly.ApparentTemperature) {
			feelsLike = weather.Hourly.ApparentTemperature[currentHour]
		}
		if currentHour < len(weather.Hourly.Precipitation) {
			precipitation = weather.Hourly.Precipitation[currentHour]
		}
	}

	locationName := "Pasay, Philippines"
	weatherCondition := getConditionText(current.Weathercode)
	weatherIcon := getIcon(current.Weathercode)
	temperatureText := fmt.Sprintf("%.0f°C", current.Temperature)
	outputText := fmt.Sprintf("%s %s", weatherIcon, temperatureText)

	windDir := getWindDirection(current.Winddirection)

	tooltip := fmt.Sprintf(
		"%s\n%s\nTemperature: %.1f°C\nFeels like: %.1f°C\nHumidity: %d%%\nWind: %.1f m/s %s\nPrecipitation: %.1f mm\nUpdated: %s",
		locationName,
		weatherCondition,
		current.Temperature,
		feelsLike,
		humidity,
		current.Windspeed,
		windDir,
		precipitation,
		time.Now().Format("15:04:05"),
	)

	weatherClass := "normal"
	lowerCondition := strings.ToLower(weatherCondition)
	if strings.Contains(lowerCondition, "rain") ||
		strings.Contains(lowerCondition, "shower") ||
		strings.Contains(lowerCondition, "drizzle") {
		weatherClass = "rain"
	} else if strings.Contains(lowerCondition, "snow") ||
		strings.Contains(lowerCondition, "sleet") ||
		strings.Contains(lowerCondition, "ice") {
		weatherClass = "snow"
	} else if strings.Contains(lowerCondition, "clear") ||
		strings.Contains(lowerCondition, "sunny") {
		weatherClass = "clear"
	} else if strings.Contains(lowerCondition, "cloud") ||
		strings.Contains(lowerCondition, "overcast") {
		weatherClass = "cloud"
	} else if strings.Contains(lowerCondition, "thunder") ||
		strings.Contains(lowerCondition, "storm") {
		weatherClass = "thunder"
	} else if strings.Contains(lowerCondition, "fog") ||
		strings.Contains(lowerCondition, "mist") {
		weatherClass = "fog"
	}

	return WaybarOutput{
		Text:    outputText,
		Tooltip: tooltip,
		Alt:     weatherCondition,
		Class:   weatherClass,
	}, nil
}

func main() {
	output, err := getWeather()
	if err != nil {
		errorOutput := WaybarOutput{
			Text:    "󰅧 N/A",
			Tooltip: fmt.Sprintf("Error fetching weather: %v", err),
			Alt:     "Error",
			Class:   "error",
		}
		jsonOutput, _ := json.Marshal(errorOutput)
		fmt.Println(string(jsonOutput))
		return
	}

	jsonOutput, err := json.Marshal(output)
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error creating JSON: %v\n", err)
		return
	}

	fmt.Println(string(jsonOutput))
}
