import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wishlist_reorder_assignment/data/repository/watchlist_local_data_source.dart';
import 'package:wishlist_reorder_assignment/presentation/bloc/watchlist_bloc.dart';
import 'package:wishlist_reorder_assignment/presentation/bloc/watchlist_event.dart';
import 'package:wishlist_reorder_assignment/presentation/screen/watchlist_tab.dart';
import 'package:wishlist_reorder_assignment/presentation/widgets/searchbar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 1, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final TextEditingController searchController = TextEditingController();
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(title: Text('Stock App'), backgroundColor: Colors.white),
        body: Column(
          children: [
            SearchBarWidget(searchController: searchController),
            const SizedBox(height: 10),
            TabBar(
              controller: _tabController,
              isScrollable: true,
              labelColor: Colors.black,
              unselectedLabelColor: Colors.grey,
              indicatorColor: Colors.black,
              indicatorWeight: 2,
              tabAlignment: TabAlignment.start,
              tabs: const [Tab(text: "Watchlist 1")],
            ),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  BlocProvider(
                    create: (_) =>
                        WatchlistBloc(dataSource: WatchlistLocalRepository())
                          ..add(LoadWatchlist(watchlistId: 1)),
                    child: WatchlistPage(watchlistId: 1),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
