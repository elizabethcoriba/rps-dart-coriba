// IT 120 - Laboratory Activity
// Class Code: ICLX3
import 'dart:io';

/// Gets a player's name and uses a default name when the input is empty.
String getPlayerName(String defaultName) {
  stdout.write('Enter $defaultName name: ');
  String? input = stdin.readLineSync();

  String playerName = input?.trim() ?? '';

  if (playerName.isEmpty) {
    print('(No name entered. Using "$defaultName".)');
    return defaultName;
  }

  return playerName;
}

/// Checks whether a move is valid and returns it in lowercase.
String? validateMove(String? input) {
  List<String> validMoves = ['rock', 'paper', 'scissors'];
  String move = input?.trim().toLowerCase() ?? '';

  if (validMoves.contains(move)) {
    return move;
  }

  return null;
}

/// Keeps asking a player for a move until a valid move is entered.
String getMove(String playerName) {
  String? validMove;

  while (validMove == null) {
    stdout.write(
        '$playerName, enter your move (rock/paper/scissors): ');
    String? input = stdin.readLineSync();

    validMove = validateMove(input);

    if (validMove == null) {
      print('Invalid move. Please type rock, paper, or scissors.');
    }
  }

  return validMove;
}

/// Decides the winner of a round, or returns null when the round is a draw.
String? decideWinner(String playerOneMove, String playerTwoMove) {
  if (playerOneMove == playerTwoMove) {
    return null;
  }

  switch (playerOneMove) {
    case 'rock':
      return playerTwoMove == 'scissors' ? 'Player 1' : 'Player 2';
    case 'paper':
      return playerTwoMove == 'rock' ? 'Player 1' : 'Player 2';
    case 'scissors':
      return playerTwoMove == 'paper' ? 'Player 1' : 'Player 2';
    default:
      return null;
  }
}

/// Asks the players whether they want another round.
bool playAgain() {
  String? answer;

  do {
    stdout.write('Play again? (y/n): ');
    String? input = stdin.readLineSync();
    answer = input?.trim().toLowerCase() ?? '';

    if (answer != 'y' && answer != 'n') {
      print('Please enter y or n.');
    }
  } while (answer != 'y' && answer != 'n');

  return answer == 'y';
}

/// Runs the game, updates the scores, and displays the final result.
void main() {
  print('===== ROCK, PAPER, SCISSORS =====');

  String playerOneName = getPlayerName('Player 1');
  String playerTwoName = getPlayerName('Player 2');

  int playerOneScore = 0;
  int playerTwoScore = 0;
  int roundNumber = 1;
  bool continuePlaying;

  do {
    print('\n--- Round $roundNumber ---');

    String playerOneMove = getMove(playerOneName);

    // Print 30 blank lines so Player 2 cannot see Player 1's move.
    for (int line = 0; line < 30; line++) {
      print('');
    }

    String playerTwoMove = getMove(playerTwoName);

    print('\n$playerOneName chose $playerOneMove. '
        '$playerTwoName chose $playerTwoMove.');

    String? winner = decideWinner(playerOneMove, playerTwoMove);

    if (winner == null) {
      print('Result: ${winner ?? "It\'s a draw!"}');
    } else if (winner == 'Player 1') {
      playerOneScore++;
      print('Result: $playerOneName wins the round!');
    } else {
      playerTwoScore++;
      print('Result: $playerTwoName wins the round!');
    }

    print('Score -> $playerOneName: $playerOneScore | '
        '$playerTwoName: $playerTwoScore');

    continuePlaying = playAgain();
    roundNumber++;
  } while (continuePlaying);

  print('\n===== FINAL SCORE =====');
  print('$playerOneName: $playerOneScore | '
      '$playerTwoName: $playerTwoScore');

  if (playerOneScore > playerTwoScore) {
    print('Overall winner: $playerOneName');
  } else if (playerTwoScore > playerOneScore) {
    print('Overall winner: $playerTwoName');
  } else {
    print('Overall result: It\'s a draw!');
  }
}
