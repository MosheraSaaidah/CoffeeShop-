Map<String, int> menu = {
  'cappuccino': 5,
  'latte ': 6,
  'icelatte': 4,
  'Moka': 5,
  'Espresso': 3,
};

List<String> orderitem = [];

class Order {
  String customerName;
  String item;
  String status;

  Order(this.customerName, this.item) : status = 'pending';

  @override
  String toString() {
    return 'Customer : $customerName , Item: $item , Status: $status';
  }
} //End order class

class CoffeeShop {
  List<Order> orderQu = [];

  void addOrder(String cusName, String item) {
    if (!menu.containsKey(item)) {
      print('Sorry, we don’t serve $item.');
      return;
    }

    final pendingOrder = orderQu.any(
      (order) =>
          order.customerName == cusName &&
          order.item == item &&
          order.status == 'pending',
    );
    if (pendingOrder) {
      print(
        "$cusName already has a pending $item order. No duplicate order added.",
      );
      return;
    }
    orderQu.add(Order(cusName, item));
    print('New order added for $cusName :$item');
  } //End addOrder Function

  void completeOrder(String cusName) {
    for (var order in orderQu) {
      if (order.customerName == cusName && order.status == 'pending') {
        order.status = 'completed';
        print('Order for $cusName has been completed.');
        return;
      }
    }
    print('No pending order found for $cusName');
  } //End completeOrder Function

  double calculateRevenue() {
    double totalRevenue = 0.0;
    for (var order in orderQu) {
      if (order.status == 'completed') {
        final price = menu[order.item];
        if (price != null) {
          totalRevenue += price;
        }
      }
    }

    return totalRevenue;
  } // End calculateRevenue Function
} //End CoffeeShop class

void main() {
  final coffShop = CoffeeShop();

  coffShop.addOrder('Mohera', 'Moka');
  coffShop.addOrder('Sama', 'icelatte');
  coffShop.addOrder('Salma', 'Espresso');
  coffShop.addOrder('Farah', 'latte');
  coffShop.addOrder('Ahlam', 'cappuccino');
  coffShop.addOrder('Farah', 'cappuccino');
  coffShop.addOrder('Jamela', 'Tea');
  coffShop.addOrder('Rana', 'iceCoffee');

  coffShop.completeOrder('Farah');
  coffShop.completeOrder('Moshera');
  coffShop.completeOrder('Ahlam');
  coffShop.completeOrder('Rana');

  print('\n => Order After Completed');
  coffShop.orderQu.forEach(print);

  final revenue = coffShop.calculateRevenue();
  print('\n Total Revenue from completed orders : \$${revenue.toStringAsFixed(2)}');
} //End MAin
