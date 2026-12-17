# NTI Flutter 2026 · Course Log

Everything we built for the course so far, in one place: slides, code, tasks and designs.

**Group:** CRI 26 (Creativa) · **Schedule:** Sun · Tue · Thu · **Format:** 18 sessions × 5 hours (90 h)
**Trainer:** Youssef Hadwa · Timor

## Curriculum (6 modules)

| Module | Sessions | Topics |
|---|---|---|
| A · Dart | S1–S4 | Variables, types, null safety, operators, collections, control flow, functions, OOP, async |
| B · UI | S5–S9 | Widgets, layout, ListView / GridView, forms, navigation, animations · Project 1: UI clone |
| C · State | S10–S12 | setState, Provider, Cubit / Bloc, Riverpod, MVVM architecture |
| D · Data | S13–S15 | JSON, http / Dio, local storage · Project 2: API app |
| E · Firebase | S16–S17 | Auth, Firestore, notifications, Firebase AI (Gemini) |
| F · Release | S18 | Testing, localization (Arabic RTL), Play Store · final project demos |

## Slides

| Deck | What's inside | Link |
|---|---|---|
| **Session 01 · Getting Started with Dart** | Computer history (Babbage, Ada Lovelace, Turing) · how we talk to the machine · the mobile story: Java's "write once, run anywhere", Android vs iOS, native vs hybrid vs cross-platform (with architecture diagrams), Flutter's approach and its official definition · SDLC & Agile · Dart basics, null safety, user input · operators & collections · control flow · practice | [Canva](https://www.canva.com/d/Hd38x2ZQMpRETmO) |
| **Session 02 · Functions & Thinking in Objects** | Set vs List, every / any, Map tools (fromIterables, MapEntry, map, removeWhere) · functions (positional, named, optional, arrow) · 3 kinds of errors, tryParse, try / catch · OOP: Class & Object, Encapsulation (the bank account), Abstraction (the socket and the power plant), abstract class (the cashier's Item), Inheritance vs Composition, Polymorphism · summary table · tasks | [Canva](https://www.canva.com/d/arsvy-7SzfpCKdV) |

## Code (this repo)

| Session | Topic | Where |
|---|---|---|
| 1–2 | Dart OOP: the Zoo system (classes, enums, abstract, encapsulation, inheritance, composition) | [`dart-oop-zoo/`](dart-oop-zoo/) |
| 10 Dec | ListView, GridView, forms & validation | [`lib/`](lib/) · [README](README.md) |
| 13 Dec | XO game: StatefulWidget, setState, named routes, passing data | [`SESSION-03-XO-GAME.md`](SESSION-03-XO-GAME.md) |
| 17 Dec | Islami: native splash screen + onboarding (introduction_screen), assets, packages | [`islami-onboarding/`](islami-onboarding/) |

## Tasks (sessions 1–2)

Every task has a story, a goal, the definitions you need and the expected output.

| # | Task | Practises |
|---|---|---|
| 1 | Gym card | int / double / bool / String, final, const, late, interpolation |
| 2 | Uncle Sayed's koshary cashier | Map, List, stdin, int.tryParse, ??, ~/ and % |
| 3 | The attendance sheet with "ghost" scans | Set vs List, contains, every, any |
| 4 | Class grade sheet | Map.fromIterables, MapEntry, map(), removeWhere, if / else if, switch |
| 5 | ATM machine | functions (positional, named, optional, arrow), do-while, switch, try / catch |
| 6 | Bug hunter | syntax vs runtime vs logical errors, var vs dynamic, null safety |
| 7 | Thinking in objects (on paper) | Class / Object, Encapsulation, Abstraction, is-a vs has-a, Polymorphism, CRC cards · design the bank system |

**Submission:** one GitHub repo per trainee called `nti-flutter-2026`, one folder per task (`task01/`, `task02/` …), before the next session.
**Grading /10:** works correctly 4 · uses the session's concepts 2 · clean naming & structure 2 · README + meaningful commits 1 · creativity / bonus 1.

## UI practice designs (Figma)

[NTI Flutter 2026 · Practice App Designs](https://www.figma.com/design/5sZp8yxvBfin5hRgdXP3Hs)

| App | Screens | Flutter skills |
|---|---|---|
| **Akla** (recipes) | Home grid · Recipe details | GridView, Stack, horizontal ListView, Navigator.push |
| **Quizzy** (quiz) | Question · Result | StatefulWidget, setState, ListView, named routes + arguments |
| **Shopy** (shop) | Products · Cart | ListView.builder, counters with setState, Stack badge, totals |

Under each app there's a **Specs** board with the colors (ready as `Color(0xFF...)`), fonts and sizes, corner radius, spacing and the width × height of every widget. The images used in the designs are in the **Assets** row at the bottom: export them into `assets/images/`.

Made with 💙 by Youssef Hadwa · Timor for the NTI Flutter 2026 course.
