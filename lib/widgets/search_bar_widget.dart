import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';
class SearchBarWidget extends StatefulWidget {
  const SearchBarWidget({super.key});
  @override
  State<SearchBarWidget> createState() => _SearchBarWidgetState();
}
class _SearchBarWidgetState extends State<SearchBarWidget> {
  final _controller = TextEditingController();
  bool _expanded = false;
  void _search() async {
    final city = _controller.text.trim();
    if (city.isEmpty) return;
    final provider = context.read<WeatherProvider>();
    await provider.fetchWeather(city: city);
// Show error as SnackBar if fetch failed
    if (mounted && provider.errorMesage != null) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(provider.errorMesage!),
            backgroundColor: Colors.redAccent,
            behavior: SnackBarBehavior.floating,
          ),
      );
    }
    setState(() => _expanded = false);
    _controller.clear();
  }
  @override
  Widget build(BuildContext context) {
    if (!_expanded) {
      return IconButton(
        icon: const Icon(Icons.search, color: Colors.white),
        onPressed: () => setState(() => _expanded = true),
      );
    }
// Expanded search field
    return SizedBox(
        width: 200,
        child: TextField(
            controller: _controller,
            autofocus: true,
            style: const TextStyle(color: Colors.white),
            textInputAction: TextInputAction.search,
            onSubmitted: (_) => _search(),
            decoration: InputDecoration(
                hintText: 'Search city...',
                hintStyle: const TextStyle(color: Colors.white54),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(color: Colors.white.withOpacity(0.5)),
                ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
                borderSide: BorderSide(color: Colors.white.withOpacity(0.5)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
                borderSide: const BorderSide(color: Colors.white),
              ),
              contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 8),
              suffixIcon: IconButton(
                icon: const Icon(Icons.arrow_forward, color: Colors.white),
                onPressed: _search,
              ),
            ),
        ),
    );
  }
  @override
  void dispose() {
    _controller.dispose(); // always dispose controllers!
    super.dispose();
  }
}