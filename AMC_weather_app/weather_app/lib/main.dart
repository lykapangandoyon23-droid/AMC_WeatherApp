import 'package:flutter/material.dart';
import 'models/weather.dart';
import 'services/weather_service.dart';

void main() {
  runApp(const WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Weather App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const WeatherHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class WeatherHomePage extends StatefulWidget {
  const WeatherHomePage({super.key});

  @override
  State<WeatherHomePage> createState() => _WeatherHomePageState();
}

class _WeatherHomePageState extends State<WeatherHomePage> {
  final TextEditingController _cityController = TextEditingController();
  Future<Weather>? _weatherFuture;

  void _fetchWeather() {
    if (_cityController.text.isNotEmpty) {
      setState(() {
        // Trigger the future to be built by the FutureBuilder
        _weatherFuture = WeatherService.getWeather(_cityController.text);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Weather App'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // --- INPUT SECTION ---
            TextField(
              controller: _cityController,
              decoration: InputDecoration(
                labelText: 'Enter City Name',
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: _fetchWeather,
                ),
                border: const OutlineInputBorder(),
              ),
              onSubmitted: (_) => _fetchWeather(),
            ),
            const SizedBox(height: 20),

            // --- DISPLAY SECTION ---
            Expanded(
              child: _buildWeatherDisplay(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWeatherDisplay() {
    // If the future hasn't been initialized yet, show a prompt.
    if (_weatherFuture == null) {
      return const Center(
        child: Text('Enter a city to get the weather forecast.'),
      );
    }

    // Use a FutureBuilder to handle the async operation's state.
    return FutureBuilder<Weather>(
      future: _weatherFuture,
      builder: (context, snapshot) {
        // 1. Loading State
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        // 2. Error State
        if (snapshot.hasError) {
          return Center(
            child: Text(
              'Error: ${snapshot.error}',
              style: const TextStyle(color: Colors.red),
              textAlign: TextAlign.center,
            ),
          );
        }
        // 3. Success State
        if (snapshot.hasData) {
          final weather = snapshot.data!;
          return _buildWeatherCard(weather);
        }
        // Default case (shouldn't be reached if _weatherFuture is not null)
        return const Center(child: Text('Something went wrong.'));
      },
    );
  }

  // A widget to display the weather data in a nice card format.
  Widget _buildWeatherCard(Weather weather) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${weather.cityName}, ${weather.country}',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              '${weather.temp.toStringAsFixed(1)}°C',
              style: const TextStyle(fontSize: 48, fontWeight: FontWeight.w300),
            ),
            Text(
              'Feels like ${weather.feelsLike.toStringAsFixed(1)}°C. ${weather.description}.',
              style: const TextStyle(fontSize: 16),
            ),
            const Divider(height: 20, thickness: 1),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Wind: ${weather.windSpeed} m/s'),
                Text('Humidity: ${weather.humidity}%'),
                Text('Pressure: ${weather.pressure} hPa'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _cityController.dispose();
    super.dispose();
  }
}