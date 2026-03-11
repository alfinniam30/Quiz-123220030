import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/movie_model.dart';

class MovieDetailPage extends StatelessWidget {
final MovieModel movie;

const MovieDetailPage({super.key, required this.movie});

Future<void> _openWikipedia() async {
final Uri url = Uri.parse(movie.movieUrl);

if (await canLaunchUrl(url)) {
  await launchUrl(url, mode: LaunchMode.externalApplication);
}


}

@override
Widget build(BuildContext context) {
final String castText = movie.casts.join(', ');

return Scaffold(
  appBar: AppBar(
    title: const Text('Movie Detail'),
    centerTitle: true,
  ),
  body: SingleChildScrollView(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Image.network(
          movie.imgUrl,
          width: double.infinity,
          height: 350,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              width: double.infinity,
              height: 350,
              color: Colors.grey,
              child: const Icon(Icons.broken_image, size: 80),
            );
          },
        ),

        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Text(
                movie.title,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 16),

              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    _buildInfoRow("Year", movie.year.toString()),
                    const SizedBox(height: 8),
                    _buildInfoRow("Genre", movie.genre),
                    const SizedBox(height: 8),
                    _buildInfoRow("Director", movie.director),
                    const SizedBox(height: 8),
                    _buildInfoRow("Cast", castText),
                    const SizedBox(height: 8),
                    _buildInfoRow("Rating", movie.rating.toString()),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                "Synopsis",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                movie.synopsis,
                style: const TextStyle(
                  fontSize: 16,
                  height: 1.5,
                ),
                textAlign: TextAlign.justify,
              ),

              const SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _openWikipedia,
                  icon: const Icon(Icons.open_in_browser),
                  label: const Text("Open Wikipedia"),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: const Icon(Icons.arrow_back),
                  label: const Text("Back to Movie List"),
                ),
              ),

            ],
          ),
        ),
      ],
    ),
  ),
);


}

Widget _buildInfoRow(String title, String value) {
return Row(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
SizedBox(
width: 100,
child: Text(
"$title:",
style: const TextStyle(
fontWeight: FontWeight.bold,
),
),
),
Expanded(
child: Text(value),
),
],
);
}
}
