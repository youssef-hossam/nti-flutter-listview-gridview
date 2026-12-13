// XoGame = the XO (Tic-Tac-Toe) game screen.
// It is a StatefulWidget because the board and the scores CHANGE while playing,
// and every change must redraw the screen (setState).
// The player names come from the Login screen through the route arguments.

import 'package:flutter/material.dart';
import 'package:news_app/clickable_button.dart';

// StatefulWidget = a widget that has a State object which can change over time.
class XoGame extends StatefulWidget {
  XoGame({super.key});

  @override
  // createState() creates the State object that holds the changing data.
  State<XoGame> createState() => _XoGameState();
}

// All the game data lives here, inside the State (the underscore makes it private to this file).
class _XoGameState extends State<XoGame> {
  // final String? player1;
  // The board: 9 cells (index 0 to 8). An empty string means the cell is still free.
  //   0 | 1 | 2
  //   3 | 4 | 5
  //   6 | 7 | 8
  List<String> board = ['', '', '', '', '', '', '', '', ''];
  // Scores of both players (Player 1 = X, Player 2 = O).
  int player1Score = 0;
  int player2Score = 0;
  // How many moves were played: even -> X plays, odd -> O plays.
  int counter = 0;

  @override
  Widget build(BuildContext context) {
    // arguments = ModalRoute.of(context)!.settings.arguments as Map<String, String>;
    // Read the data sent with Navigator.pushNamed(..., arguments: {...}) from the Login screen.
    // It is nullable (?) because the screen could be opened without arguments.
    final arguments =
        ModalRoute.of(context)!.settings.arguments as Map<String, String>?;
    return Scaffold(
      appBar: AppBar(
        // surfaceTintColor: Colors.red,
        foregroundColor: Colors.white,
        title: Text('XO Game', style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [
          SizedBox(height: 30),
          Expanded(
            flex: 1,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      // ?. reads the value only if arguments is not null, ?? gives a default name if it is null.
                      arguments?['player1'] ?? 'Player 1',
                      style: TextStyle(color: Colors.black, fontSize: 32),
                    ),
                    Text(
                      player1Score.toString(),
                      style: TextStyle(color: Colors.black, fontSize: 32),
                    ),
                  ],
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      arguments?['player2'] ?? 'Player 2',
                      style: TextStyle(color: Colors.black, fontSize: 32),
                    ),
                    Text(
                      player2Score.toString(),
                      style: TextStyle(color: Colors.black, fontSize: 32),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            flex: 1,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ClickableButton(
                  symbol: board[0],
                  // Each button shows its board cell and sends its own index when pressed.
                  onPressed: () => boardclick(0),
                ),
                ClickableButton(
                  symbol: board[1],
                  onPressed: () => boardclick(1),
                ),
                ClickableButton(
                  symbol: board[2],
                  onPressed: () => boardclick(2),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 1,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ClickableButton(
                  symbol: board[3],
                  onPressed: () => boardclick(3),
                ),
                ClickableButton(
                  symbol: board[4],
                  onPressed: () => boardclick(4),
                ),
                ClickableButton(
                  symbol: board[5],
                  onPressed: () => boardclick(5),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 1,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ClickableButton(
                  symbol: board[6],
                  onPressed: () => boardclick(6),
                ),
                ClickableButton(
                  symbol: board[7],
                  onPressed: () => boardclick(7),
                ),
                ClickableButton(
                  symbol: board[8],
                  onPressed: () => boardclick(8),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // function to toggle the symbol between X and O
  // Called when a cell is pressed.
  boardclick(int index) {
    // A cell that already has X or O cannot be played again.
    if (board[index].isNotEmpty) {
      return;
    } else {
      // counter % 2 == 0 -> even move -> X, otherwise O.
      if (counter % 2 == 0) {
        board[index] = 'X';
        // setState() tells Flutter: "the data changed, rebuild the screen".
        setState(() {}); // to update the UI after changing the board
        print(board[index]);
      } else {
        board[index] = 'O';
        setState(() {}); // to update the UI after changing the board
        print(board[index]);
      }

      // Next move belongs to the other player.
      counter++;
      // After every move we check if someone won.
      checkWinner();
    }
  }

  // function to check if there is a winner

  checkWinner() {
    // Columns: cells (0,3,6), (1,4,7), (2,5,8) -> step of 3.
    // columns
    for (int i = 0; i < 3; i++) {
      if (board[i] == board[i + 3] &&
          board[i] == board[i + 6] &&
          board[i].isNotEmpty) {
        if (board[i] == 'X') {
          // X won: add a point and clear the board for a new round.
          player1Score++;
          setState(() {
            board = ['', '', '', '', '', '', '', '', ''];
            counter = 0;
          }); // to update the UI after changing the score
        } else {
          player2Score++;
          setState(() {
            board = ['', '', '', '', '', '', '', '', ''];
            counter = 0;
          }); // to update the UI after changing the score
        }
      }
    }

    // Rows: cells (0,1,2), (3,4,5), (6,7,8) -> start every 3 cells.
    // rows
    for (int i = 0; i < 9; i += 3) {
      if (board[i] == board[i + 1] &&
          board[i] == board[i + 2] &&
          board[i].isNotEmpty) {
        if (board[i] == 'X') {
          player1Score++;
          setState(() {
            board = ['', '', '', '', '', '', '', '', ''];
            counter = 0;
          }); // to update the UI after changing the score
        } else {
          player2Score++;
          setState(() {
            board = ['', '', '', '', '', '', '', '', ''];
            counter = 0;
          }); // to update the UI after changing the score
        }
      }
    }

    // diagonals
    // Main diagonal: cells 0, 4, 8.
    if (board[0] == board[4] && board[0] == board[8] && board[0].isNotEmpty) {
      if (board[0] == 'X') {
        player1Score++;
        setState(() {
          board = ['', '', '', '', '', '', '', '', ''];

          counter = 0;
        }); // to update the UI after changing the score
      } else {
        player2Score++;
        setState(() {
          board = ['', '', '', '', '', '', '', '', ''];
          counter = 0;
        }); // to update the UI after changing the score
      }
    }
    // diagonals

    // Second diagonal: cells 2, 4, 6.
    if (board[2] == board[4] && board[2] == board[6] && board[2].isNotEmpty) {
      if (board[2] == 'X') {
        player1Score++;
        setState(() {
          board = ['', '', '', '', '', '', '', '', ''];
          counter = 0;
        }); // to update the UI after changing the score
      } else {
        player2Score++;
        setState(() {
          board = ['', '', '', '', '', '', '', '', ''];
          counter = 0;
        }); // to update the UI after changing the score
      }
    }
  }
}
