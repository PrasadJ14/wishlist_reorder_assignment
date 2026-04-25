# 📈 Flutter Watchlist Reorder (BLoC)

A simple Flutter app that shows a stock watchlist and allows users to **reorder stocks using drag & drop**, built using the **BLoC pattern**.

---

## 🎯 Objective

* Build a watchlist UI (like a trading app)
* Allow **reordering of stocks**
* Manage state using **BLoC**
* Use **dummy data (no API)**

---

## ✨ Features

* View list of stocks (name, price, change)
* Drag & drop to reorder
* State handled using BLoC
* Clean separation of data and UI

---

## 🏗 Structure

```plaintext
lib/
 ├── data/
 │    ├── models/
 │    └── datasources/
 ├── presentation/
 │    ├── bloc/
 │    └── screens/
```

---

## 📦 Data

* Uses local dummy JSON
* Converted into `StockModel`
* No backend used

---

## ▶️ Run

```bash
flutter pub get
flutter run
```

---

## ✅ Covers

* Watchlist UI ✔
* Reordering ✔
* BLoC usage ✔
* Dummy data ✔

---

## ⚠️ Note

* UI includes only single watchlist
* Currently uses a single BLoC, so data is shared across tabs

---

## 🔮 Future Improvements

* Separate data per watchlist
* Add API integration
* Add search & delete
* Improve UI/animations

