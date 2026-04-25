Flutter Watchlist Reorder (BLoC)

A simple Flutter app that displays a stock watchlist and allows reordering of stocks using drag and drop. State management is handled using the BLoC pattern.

Objective

Build a watchlist UI similar to a trading app
Enable reordering of stocks
Use BLoC for state management
Use dummy data (no API integration)

Features

Display list of stocks with name, price, and change
Drag and drop to reorder items
State updates using BLoC
Separation of data layer and UI

Project Structure

lib/
├── data/
│ ├── models/
│ └── datasources/
├── presentation/
│ ├── bloc/
│ └── screens/

BLoC Flow

Events: LoadWatchlist, ReorderWatchlist
State: WatchlistLoaded
UI rebuilds automatically on state changes

Data

Uses local JSON as dummy data
Parsed into StockModel
No backend or API used

Coverage

Watchlist UI implemented
Reordering functionality implemented
BLoC architecture used
Dummy data structure maintained

Notes

Multiple watchlists UI added based on reference video
Currently uses a single BLoC instance, so data is shared across tabs

Future Improvements

Separate state for each watchlist
Add API integration
Add search and delete functionality
Improve UI and animations
