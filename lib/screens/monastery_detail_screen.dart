import 'package:flutter/material.dart';
import '../data/app_data.dart';
import '../models/monastery_model.dart';
import '../theme.dart';

class MonasteryDetailScreen extends StatelessWidget {
  final Monastery monastery;
  const MonasteryDetailScreen({super.key, required this.monastery});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background Image
          Container(
            height: MediaQuery.of(context).size.height * 0.5,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: ResizeImage(AssetImage(monastery.imageAsset), width: 800),
                fit: BoxFit.cover,
              ),
            ),
          ),
          // Gradient Overlay
          Container(
            height: MediaQuery.of(context).size.height * 0.5,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.black.withAlpha(153), Colors.transparent],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
          // Back Button
          Positioned(
            top: 40,
            left: 16,
            child: CircleAvatar(
              backgroundColor: Colors.black.withAlpha(128),
              child: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () => Navigator.pop(context),
              ),
            ),
          ),
          // Content Sheet
          DraggableScrollableSheet(
            initialChildSize: 0.6,
            minChildSize: 0.6,
            maxChildSize: 0.9,
            builder: (context, scrollController) {
              return Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).scaffoldBackgroundColor,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(32),
                    topRight: Radius.circular(32),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withAlpha(26),
                      blurRadius: 20,
                      offset: const Offset(0, -10),
                    ),
                  ],
                ),
                child: ListView(
                  controller: scrollController,
                  padding: const EdgeInsets.all(24.0),
                  children: [
                    Text(
                      monastery.name,
                      style: Theme.of(context).textTheme.displayLarge,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      monastery.location,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 18, color: Theme.of(context).colorScheme.secondary),
                    ),
                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildActionButton(
                          context,
                          icon: Icons.threesixty,
                          label: '360° Tour',
                        ),
                        _buildActionButton(
                          context,
                          icon: Icons.book_online,
                          label: 'History',
                        ),
                        _buildActionButton(
                          context,
                          icon: Icons.lightbulb,
                          label: 'AI Story',
                        ),
                      ],
                    ),
                     const SizedBox(height: 32),
                    _buildSectionTitle(context, 'About This Place'),
                    const SizedBox(height: 16),
                    Text(
                      'Nestled in the breathtaking landscapes of Sikkim, this monastery is a sanctuary of peace and spiritual energy. Its traditional architecture, adorned with intricate murals and vibrant prayer flags, tells a story of ancient wisdom and enduring faith. Visitors are welcomed by the serene chants of monks and the crisp mountain air, making it a perfect retreat for contemplation and discovery.',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 24),
                    _buildSectionTitle(context, 'Photo Gallery'),
                     const SizedBox(height: 16),
                    SizedBox(
                      height: 120,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: AppData.monasteries.length,
                        itemBuilder: (context, index) {
                          return Container(
                            width: 150,
                            margin: const EdgeInsets.only(right: 16),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              image: DecorationImage(
                                image: ResizeImage(AssetImage(AppData.monasteries[index].imageAsset), width: 300),
                                fit: BoxFit.cover,
                              )
                            ),
                          );
                        },
                      ),
                    )
                  ],
                ),
              );
            },
          )
        ],
      ),
    );
  }

  Widget _buildActionButton(BuildContext context,
      {required IconData icon, required String label}) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Theme.of(context).colorScheme.primary.withAlpha(26),
            boxShadow: [
              BoxShadow(
                color: AppColors.marigoldOrange.withAlpha(77),
                blurRadius: 10,
                spreadRadius: 2
              )
            ]
          ),
          child: Icon(icon, size: 30, color: Theme.of(context).colorScheme.tertiary),
        ),
        const SizedBox(height: 12),
        Text(
          label,
          style: Theme.of(context)
              .textTheme
              .bodyMedium
              ?.copyWith(fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.primary),
        ),
      ],
    );
  }

   Widget _buildSectionTitle(BuildContext context, String title) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleLarge?.copyWith(
        fontSize: 22,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
