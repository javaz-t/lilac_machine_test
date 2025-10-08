import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:lilac_machine_test/extensions/navigation_extension.dart';
import 'package:lilac_machine_test/model/movie.dart';
import 'package:lilac_machine_test/screens/details_scereen.dart';

class CorousileSlider extends StatefulWidget {
  final List<Movie> movies;
  const CorousileSlider({super.key,required this.movies});

  @override
  State<CorousileSlider> createState() => _CorousileSliderState();
}

class _CorousileSliderState extends State<CorousileSlider> {
  final CarouselSliderController _controller = CarouselSliderController();
  int _current = 0;



  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // 🖼 Carousel
        CarouselSlider.builder(
          carouselController: _controller,
          itemCount: widget.movies.length,
          options: CarouselOptions(
            height: 300,
            enlargeCenterPage: true,
            viewportFraction: 0.7, // <— shows side containers
            enableInfiniteScroll: true,
            autoPlay: true,
            autoPlayInterval: const Duration(seconds: 3),
            onPageChanged: (index, reason) {
              setState(() {
                _current = index;
              });
            },
          ),
          itemBuilder: (context, index, realIdx) {
            var movie = widget.movies[index];
            return InkWell(
              onTap: () {
                pushToScreen(DetailsScreen(movie: movie,), context);
              },
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 6.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(15.0),
                  child: Image.network(movie.poster),
                ),
              ),
            );
          },
        ),

        const SizedBox(height: 10),

        // ⚪ Dot Indicator
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: widget.movies.asMap().entries.map((entry) {
            return GestureDetector(
              onTap: () => _controller.animateToPage(entry.key),
              child: Container(
                width: 10.0,
                height: 10.0,
                margin: const EdgeInsets.symmetric(
                  vertical: 8.0,
                  horizontal: 4.0,
                ),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _current == entry.key
                      ? Colors.white
                      : Colors.white.withOpacity(0.4),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
