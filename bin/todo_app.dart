import 'dart:io';
import '../lib/todo.dart';
import '../lib/todo_repositoriy.dart';
import 'package:ansicolor/ansicolor.dart';

final AnsiPen greenPen = AnsiPen()..green();
final AnsiPen redPen = AnsiPen()..red();
final AnsiPen bluePen = AnsiPen()..blue();
final AnsiPen yellowPen = AnsiPen()..yellow();

void main() {
  TodoRepositoriy repo = TodoRepositoriy();
  printMenu();
  while(true) {
    stdout.write('> ');
    String? input = stdin.readLineSync();
    if (input == null) {
      continue;
    }
    input = input.trim();
    if(input.isEmpty) {
      continue;
    }
    bool shouldExit = handleCommand(repo, input);
    if (shouldExit) {
      break;
    }
  }
}


void printMenu() {
  print(yellowPen('Консольное Приложение todo'));
  print(bluePen('Команды'));
  print(bluePen(' add <текст>       - добавить задачу'));
  print(bluePen(' list              - показать список'));
  print(bluePen(' done<id>          - отметить выполненной'));
  print(bluePen(' delete<id>        - удалить задачу'));
  print(bluePen(' exit              - выход'));
  print(yellowPen(''));
}

void addCommand(TodoRepositoriy repo, String input) {
  if(input.length <= 4) {
    print(redPen('Ошибка: введите текст!'));
    return;
  }
  String title = input.substring(4).trim();
  repo.add(title);
  print(greenPen('Задача добавлена'));
}

void listCommand(TodoRepositoriy repo) {
  List<Todo> todos = repo.getAll();
  if (todos.isEmpty) {
    print(redPen('Список задач пуст!'));
    return;
  }
  for (var todo in todos) {
    print(todo);
  }
}

void doneCommand(TodoRepositoriy repo, List<String> parts) {
  if (parts.length < 2) {
    print(redPen("Ошибка: укажите id"));
    return;
  }
  int id = int.parse(parts[1]);
  repo.complete(id);
  print(greenPen("Задача отмечена выполнена"));
}

void deleteCommand(TodoRepositoriy repo, List<String> parts) {
  if (parts.length < 2) {
    print(redPen("Ошибка: укажите id"));
    return;
  }
  int id = int.parse(parts[1]);
  repo.delete(id);
  print(greenPen("Задача удалена"));
}

bool handleCommand(repo, String input) {
  List<String> parts = input.split(" ");
  String command = parts[0].toLowerCase();
  try {
    switch (command) {
      case "add":
        addCommand(repo, input);
        break;
      case "list":
        listCommand(repo);
        break;
      case "done":
        doneCommand(repo, parts);
        break;
      case "delete":
        deleteCommand(repo, parts);
        break;
      case "exit":
        print("Выход из программы");
        return true;
      default:
        print(bluePen("Неизвестная команда"));
    }
  } catch (e) {
    print(redPen("Ошибка: $e"));
  }
  return false;
}