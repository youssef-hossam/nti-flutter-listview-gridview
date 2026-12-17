# NTI Flutter 2026 · Session Code

Session code from the NTI Flutter course (Youssef Hadwa · Timor).
Every Dart file has comments that explain **what** each widget does and **why** we used it.

## Sessions

📒 Everything we built in the course (slides, code, tasks, Figma designs): **[COURSE-LOG.md](COURSE-LOG.md)**

| Session | Topic | Docs |
|---|---|---|
| 02 · 10 Dec 2026 | ListView, GridView, Forms & validation | this README |
| 03 · 13 Dec 2026 | **XO Game**: StatefulWidget, `setState`, named routes, passing data | [SESSION-03-XO-GAME.md](SESSION-03-XO-GAME.md) |
| 17 Dec 2026 | **Islami**: native splash, onboarding with `introduction_screen`, assets, packages | [islami-onboarding/](islami-onboarding/) |
| Dart · sessions 1–2 | **OOP Zoo system**: classes, enums, abstract, encapsulation, inheritance, composition | [dart-oop-zoo/](dart-oop-zoo/) |

## What's inside

| App | Main widget | Files |
|---|---|---|
| **Contact App** | `ListView.builder` + `ListTile` | `contact_app.dart`, `contact_app_bar.dart`, `custom_list_view.dart`, `contact_model.dart` |
| **News App** | `GridView.builder` + `Stack` + `Navigator.push` | `my_app.dart`, `content_body.dart`, `custom_item.dart`, `item_model.dart`, `detailes_screen.dart`, `custom_app_bar.dart` |
| **Login Screen** | `Form` + `TextFormField` + validation | `login_screen.dart` |
| **XO Game** | `StatefulWidget` + `setState` + named routes | `xo_game.dart`, `clickable_button.dart`, `login_screen.dart`, `my_app.dart` |
| **AnimatedContainer** (reference) | `AnimatedContainer` + `setState` | `animated_container.dart` |

## How to run

```bash
flutter create .      # only the first time: generates android/ios/web folders
flutter pub get
flutter run
```

The app starts with the **players screen** (`/`), which opens the **XO game** (`/xoGame`).

- To open the **Contact App (ListView)**: in `lib/main.dart` change `runApp(MyApp());` to `runApp(ContactApp());`.
- To open the **News grid (GridView)**: in `lib/my_app.dart` set the `'/'` route to a `Scaffold` whose body is
  `Column(children: [CustomAppBar(), ContentBody(itemsData: itemsData)])`.

## Key ideas

- **`.builder` constructors** build only the rows/cells visible on screen. Always give them an `itemCount` when the data is finite.
- **Models** (`ItemModel`, `ContactModel`) keep related data together in one object.
- **Small widgets** (`CustomItem`, `CustomListView`) keep each file short and reusable.
- **`gridDelegate`** controls the grid layout: number of columns, spacing and the width/height ratio of each cell.
- **`Navigator.push`** opens a new screen and passes data to it through its constructor.

## 💪 Challenges

1. **Contact App:** create a `List<ContactModel>` with 5 real contacts and show them in the `ListView` (use `itemCount`).
2. **Contact App:** add a `Divider` between the rows using `ListView.separated`.
3. **News App:** make the grid show **3** columns on wide screens and **2** on phones (hint: `MediaQuery.of(context).size.width`).
4. **News App:** show the category image on the `DetailsScreen`, not only the title.
5. **Login:** after a valid login, navigate to the News grid with `Navigator.pushReplacement`.

---
Made with 💙 by **Youssef Hadwa · Timor** for the NTI Flutter 2026 course.
