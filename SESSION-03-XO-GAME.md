# Session 03 · XO Game (Tic-Tac-Toe)

> NTI Flutter 2026 · Youssef Hadwa (Timor) · 13 Dec 2026

In this session we turned the Login screen into a **players screen** and built a full **XO game** on top of it.
The goal was to learn how a screen **changes while the user is using it** (state), and how to **move between screens with data**.

---

## 1. What we built

| Screen | What it does | File |
|---|---|---|
| **Players screen** | Two text fields for the player names, validated with a `Form` | `lib/login_screen.dart` |
| **XO game** | 3×3 board, X and O take turns, winner detection, live score for both players | `lib/xo_game.dart` |
| **Board cell** | One reusable button used 9 times on the board | `lib/clickable_button.dart` |
| **Routes** | The app's screens registered by name | `lib/my_app.dart` |

**The flow:** enter both names → press the button → the game opens with the names on top → play → every win adds a point and starts a new round.

---

## 2. Concepts covered

### 2.1 StatelessWidget vs StatefulWidget
- **StatelessWidget**: draws once from the data it receives and never changes by itself (e.g. `ClickableButton`).
- **StatefulWidget**: has a **State** object that keeps data that changes over time (the board, the scores, the move counter).
- The widget class (`XoGame`) only creates the state with `createState()`; all the data and the `build` method live in `_XoGameState`.

### 2.2 `setState()`
- Changing a variable alone does **not** update the screen.
- `setState(() { ... })` tells Flutter *"the data changed, rebuild this screen"*.
- We call it after placing X/O and after resetting the board when someone wins.

### 2.3 Named routes
- In `MyApp` we replaced `home:` with a `routes` map:
  - `'/'` → `LoginScreen` (the first screen)
  - `'/xoGame'` → `XoGame`
- Open a screen by its name: `Navigator.pushNamed(context, '/xoGame')`.

### 2.4 Passing data between screens
- **Sending:** `Navigator.pushNamed(context, '/xoGame', arguments: {'player1': ..., 'player2': ...})`
- **Receiving:** `ModalRoute.of(context)!.settings.arguments as Map<String, String>?`
- The result is nullable, so we show a default name with `??`: `arguments?['player1'] ?? 'Player 1'`.
- The old way (`Navigator.push` + constructor parameters) is kept in comments for comparison.

### 2.5 Reusable widgets and callbacks
- `ClickableButton` receives `symbol` (what to show) and `onPressed` (what to do).
- The button doesn't know the game rules; it only reports the click. The **parent** (`XoGame`) decides what happens.
- Result: 9 cells = 9 short lines instead of 9 copies of the full button design.

### 2.6 Layout with `Expanded` and `flex`
- The screen is a `Column` of 4 `Expanded(flex: 1)` parts: the score row + 3 board rows → equal heights.
- Inside every row, each cell is `Expanded` → the 3 cells share the width equally.
- `SizedBox.expand` makes each button fill its cell.

---

## 3. The game logic

### 3.1 The board as a list
```
index:   0 | 1 | 2
         3 | 4 | 5
         6 | 7 | 8
```
`List<String> board` with 9 items. `''` = empty cell.

### 3.2 Whose turn? (`boardclick`)
1. If the cell is not empty → ignore the click.
2. `counter % 2 == 0` → put **X**, otherwise **O**.
3. `setState` to redraw, `counter++`, then `checkWinner()`.

### 3.3 Checking the winner (`checkWinner`)
| Line | Cells | How we loop |
|---|---|---|
| Columns | (0,3,6) (1,4,7) (2,5,8) | `i` from 0 to 2, compare `i`, `i+3`, `i+6` |
| Rows | (0,1,2) (3,4,5) (6,7,8) | `i` = 0, 3, 6, compare `i`, `i+1`, `i+2` |
| Diagonal 1 | (0,4,8) | direct check |
| Diagonal 2 | (2,4,6) | direct check |

If the three cells are equal and not empty → the owner of that symbol gets a point, the board is cleared and `counter` goes back to 0.

---

## 4. How to run

```bash
flutter create .      # only the first time: generates android/ios/web folders
flutter pub get
flutter run
```

The app opens on the players screen. Enter two names and press the button to start the game.

---

## 5. Notes

- `ClickableButton` has an `Expanded` inside `Padding` inside another `Expanded`. Flutter allows `Expanded` only as a **direct** child of a `Row`/`Column`/`Flex`, so keep only the outer one if you see *"Incorrect use of ParentDataWidget"* in the console.
- A draw (all 9 cells full, no winner) is not handled yet; see the challenges below.

---

## 6. 💪 Challenges

1. **Draw:** when all 9 cells are full and nobody won, show "Draw!" and clear the board.
2. **Whose turn:** show *"X's turn"* / *"O's turn"* under the names, using the real player names.
3. **Winner dialog:** show the winner's name in a `showDialog` before starting the new round.
4. **Reset button:** add a button in the `AppBar` that resets the scores to 0.
5. **Cleaner code:** `checkWinner` repeats the same "add point + reset board" code 4 times. Move it into one function `win(String symbol)`.
6. **Colors:** make X blue and O orange.

---
Made with 💙 by **Youssef Hadwa · Timor** for the NTI Flutter 2026 course.
