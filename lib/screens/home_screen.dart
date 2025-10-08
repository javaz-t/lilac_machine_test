import 'package:flutter/material.dart';
import 'package:lilac_machine_test/extensions/sized_box_extension.dart';
import 'package:lilac_machine_test/provider/movie_provider.dart';
import 'package:lilac_machine_test/widget/corousile_slider.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  final List<IconData> icons = [
    Icons.home_rounded,
    Icons.search_rounded,
    Icons.bookmark_border_rounded,
    Icons.person_rounded,
  ];

  final List<String> labels = ["Home", "Find", "Saved", "Profile"];
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<MovieProvider>(context, listen: false).fetchMovies();
    });
  }
  @override
  Widget build(BuildContext context) {
    final provider = Provider .of<MovieProvider>(context);
     return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.black.withOpacity(.2),
          currentIndex: 0,
           selectedItemColor: Colors.white,
          unselectedItemColor: Colors.white.withOpacity(.3),
          items: [
        BottomNavigationBarItem(icon: Icon(Icons.home),label: "Home"),
        BottomNavigationBarItem(icon: Icon(Icons.search),label: "Find"),
        BottomNavigationBarItem(icon: Icon(Icons.ac_unit),label: "Saved"),
        BottomNavigationBarItem(icon: Icon(Icons.access_alarm_outlined),label: "Profile"),

      ]),
      backgroundColor: Colors.red,
      body: SingleChildScrollView(
        child: Stack(
          children: [
            // Main background image
            Stack(
              children: [
                Image.asset(
                  'assets/home.png',
                  fit: BoxFit.cover,
                  width: double.infinity,
                ),
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: Container(
            height: 100,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [
                  Colors.red,
                  Colors.red.withOpacity(0.0),
                ],
              ),
            ),
          ),
        )
              ],
            ),


            Column(
              children: [
                40.vs(),
                _transparentSearchBar( ),
                100.vs(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    transparentContainer('Drama'),
                    transparentContainer('12+'),
                    transparentContainer('Drama'),
                  ],
                ),
                40.vs(),
                provider.isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : provider.error != null
                    ? Center(child: Text("Please Wait ",style: TextStyle(color: Colors.white),))
                    : CorousileSlider(movies: provider.movies,),
                20.vs(),
                Row(
                  children: [
                    20.hs(),
                    Text('Trending movie near you',style: TextStyle(color: Colors.white,fontSize: 20,fontWeight: FontWeight.w600),),
                  ],
                ),
                provider.isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : provider.error != null
                    ? Center(child: Text(provider.error!,style: TextStyle(color: Colors.white),))
                    : SizedBox(
                  height: 100,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      var movie = provider.movies[index];
                      return Container(
                        margin: EdgeInsets.all(15),
                        height: 94,
                        width: 169,
                          child:  Image.network(movie.poster,fit: BoxFit.fitWidth,)
                      );
                    },
                  ),
                ),
                20.vs(),
                Row(
                  children: [
                    20.hs(),
                    Text('upcoming',style: TextStyle(color: Colors.white,fontSize: 20,fontWeight: FontWeight.w600),),
                  ],
                ),
                provider.isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : provider.error != null
                    ? Center(child: Text(provider.error!,style: TextStyle(color: Colors.white),))
                    :SizedBox(
                  height: 187,
                  child: ListView.builder(
                    itemCount: provider.movies.length,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      var movie = provider.movies[index];
                      return Container(

                        margin: EdgeInsets.all(15),
                        height: 187,
                        width: 126,
                        child: Image.network(movie.poster),
                      );
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
  Widget _transparentSearchBar(){
    return Container(
      height: 50,
      margin: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.3),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.white, width: 1.5), // white border
      ),
      child: TextField(
        onChanged: (val){
          Provider.of<MovieProvider>(context, listen: false).fetchMovies(search: val);
        },
         style: const TextStyle(color: Colors.white),
        cursorColor: Colors.white,
        decoration: InputDecoration(
          prefixIcon: const Icon(Icons.search, color: Colors.white),
          hintText: 'Search Movies',
          hintStyle: TextStyle(color: Colors.white.withOpacity(0.7)),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 14),
        ),
      ),
    );
  }

}


Widget transparentContainer(String text) {
  return Container(
    margin: EdgeInsets.symmetric(horizontal: 15),
    padding: EdgeInsets.all(5),
    height: 30,
    decoration: BoxDecoration(
      color: Colors.white.withOpacity(0.3),
      borderRadius: BorderRadius.circular(15),
      border: Border.all(
        color: Colors.white.withOpacity(0.8),
        width: 1.5,
      ), // softer border
    ),
    child: Center(
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w500,
        ),
      ),
    ),
  );
}
