import 'dart:io';

List<menuItem> menu = [
  menuItem('classic burger', 120.0),
  menuItem('chicken wrap', 95.0),
  menuItem('french fries', 45.0),
  menuItem('iced cola', 30.0),
  menuItem('cheese cake', 75.0),
];
final order currentOrder = order();
void displaymenu() {
  print('------------ Menu ------------ ');
  print('''1. Classic Burger - 120.0 EGP
2. Chicken Wrap - 95.0 EGP
3. French Fries - 45.0 EGP
4. Iced Cola - 30.0 EGP
5. Cheesecake - 75.0 EGP''');
}

void addItem() {
  print('Enter Item number');
  int n = int.parse(stdin.readLineSync()!);
  if (n <= 0 || n > menu.length) {
    print('Invalid Order');
  } else {
    print('Enter quantity');
    int m = int.parse(stdin.readLineSync()!);
    if (m > 0) {
      menuItem selectedItem = menu[n - 1];
      currentOrder.addItem(selectedItem, m);
      print("$m x ${selectedItem.name} added succesfully!");
    }
  }
}

void viewCurrentOrder() {
  currentOrder.viewOrder();
}

Future<void> checkout() async {
  await currentOrder.checkOut();
}

Future<void> mainMenu() async {
  while (true) {
    print('Choose an Option:');
    String? input = stdin.readLineSync();
    int? choice = int.tryParse(input ?? '');
    switch (choice) {
      case 1:
        displaymenu();
        break;
      case 2:
        addItem();
        break;
      case 3:
        viewCurrentOrder();
        break;
      case 4:
        await checkout();
        break;
      case 5:
        print('Thank you for visiting!');
        print('Goodbye!');
        exit(0);
      default:
        print('Invalid choice ,Please Enter nu');
    }
  }
}

Future<void> main() async {
  print('========== Welcome to RoboTech Restaurant ==========');
  print('''1. Show Menu
2. Add Item to Order
3. View Current Order
4. Checkout
5. Exit''');
  await mainMenu();
}

class menuItem {
  String? name;
  double price;
  menuItem(this.name, this.price);
}

class order {
  List<menuItem> items = [];
  List<int> quantities = [];
  //additem
  void addItem(menuItem item, int quantity) {
    items.add(item);
    quantities.add(quantity);
  }

  //calculate total
  num calculatetotal() {
    double total = 0.0;
    for (int i = 0; i < items.length; i++) {
      total += items[i].price * quantities[i];
    }
    return total;
  }

  // view order
  void viewOrder() {
    if (items.isEmpty) {
      print('Order is empty');
    } else {
      num totalBill = calculatetotal();
      print('------------ Current Order ------------');
      for (int i = 0; i < items.length; i++) {
        print('${quantities[i]} x ${items[i].name} _ ${items[i].price} EGP');
        
      }
      print('------------------------------------------');
        print(' Total Bill :$totalBill EGP');
    }
  }

  // checkout
  Future<void> checkOut() async {
    if (items.isEmpty) {
      print('Your order is empty');
    } else {
      print('Processing your order....');
      print('------------ Final Receipt ------------');
      await Future.delayed(Duration(seconds: 2));
      num totalAmount = calculatetotal();
      for (int i = 0; i < items.length; i++) {
        print('${quantities[i]} x ${items[i].name} _ ${items[i].price} EGP');
      }
      print('------------------------------------------');
      print(' Total Amount :$totalAmount EGP');
      print('Order Confirmed!');
      print('Thank you for visiting!');
      items.clear();
      quantities.clear();
    }
  }
}
