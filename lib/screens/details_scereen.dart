import 'package:flutter/material.dart';
import 'package:lilac_machine_test/extensions/sized_box_extension.dart';
import 'package:lilac_machine_test/model/movie.dart';
import 'package:lilac_machine_test/screens/home_screen.dart';
import 'package:lilac_machine_test/widget/date_time_selector.dart';
import 'package:provider/provider.dart';

import '../provider/movie_provider.dart';

class DetailsScreen extends StatefulWidget {
  final Movie movie;
  const DetailsScreen({super.key,required this.movie});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<MovieProvider>(context, listen: false).fetchMovieDetail(widget.movie.imdbID);
    });    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    final provider = Provider .of<MovieProvider>(context);

    return Scaffold(
      body: provider.isLoading?Center(child: CircularProgressIndicator(),): SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                Image.network(
                 widget.movie.poster,
                  height: 243,
                  width: double.maxFinite,
                  fit: BoxFit.fitWidth,
                ),
                Positioned(
                  top: 30,
                  right: 2,
                  child: SizedBox(
                    width: 100,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisAlignment: MainAxisAlignment.end,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CircleAvatar(
                          backgroundColor: Colors.black.withOpacity(.3),
                          child: Icon(
                            Icons.heart_broken_sharp,
                            color: Colors.white,
                          ),
                        ),
                        3.hs(),
                        CircleAvatar(
                          backgroundColor: Colors.black.withOpacity(.3),
                          child: Icon(Icons.share, color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            Stack(
              children: [
                Container(
                  height: 600,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.black, Colors.red],
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          10.vs(),
                          Row(
                            children: [
                              transparentContainer('‍💥 Action'),
                              transparentContainer('‍🌠 Sci-Fi'),
                            ],
                          ),
                          10.vs(),
                          Row(
                            children: [
                              Text(
                                widget.movie.title,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 24,
                                ),
                              ),
                            ],
                          ),
                          20.vs(),
                          provider.movieDetail==null?const SizedBox.shrink(): Text(style: TextStyle(color: Colors.white), provider.movieDetail!.plot)
                        ,
                          20.vs(),
                          DateTimeSelector(),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
