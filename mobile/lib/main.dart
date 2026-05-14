import 'package:dartz_plus/dartz_plus.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:mobile/data/core/api_client.dart';
import 'package:mobile/data/data_sources/movie_remote_data_source.dart';
import 'package:mobile/data/repositories/movie_repository_impl.dart';
import 'package:mobile/domain/entities/app_error.dart';
import 'package:mobile/domain/entities/movie_entity.dart';
import 'package:mobile/domain/entities/no_params.dart';
import 'package:mobile/domain/repositories/movie_repository.dart';
import 'package:mobile/domain/usecases/get_trending.dart';

Future<void> main() async {
  ApiClient apiClient = ApiClient(Client());
  MovieRemoteDataSource dataSource = MovieRemoteDataSourceImpl(apiClient);
  MovieRepository movieRepository = MovieRepositoryImpl(dataSource);
  GetTrending getTrending = GetTrending(movieRepository);
  final Either<AppError, List<MovieEntity>> eitherResponse = await getTrending(NoParams());
  eitherResponse.fold(
    (l) {
      debugPrint('error');
      debugPrint(l.toString());
    },
    (r) {
      debugPrint('list of movies');
      debugPrint(r.toString());
    },
  );
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: Container(),
    );
  }
}

  class MyHomePage extends StatefulWidget {
    const MyHomePage({super.key, required this.title});

    final String title;

    @override
    _MyHomePageState createState() => _MyHomePageState();
  }

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              'You have pushed the button this many times:',
            ),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: Icon(Icons.add),
      ),
    );
  }
}