abstract class MenuItem{
  final String name;
  final double basePrice;

  MenuItem(this.name,this.basePrice);

  double get price;

  void show(){
    print("$name - $basePrice บาท");
  }
}
class Drink extends MenuItem{

  int toppings;

  Drink(String name,double basePrice,this.toppings)
  :super(name,basePrice);

  @override
  double total1() => basePrice + (10 * toppings);
}
class Food extends MenuItem{

  String size;

  Food(String name,double basePrice,this.size)
  :super(name,basePrice);

  var multesize ={
    'S':1.0,
    'M':1.2,
    'L':1.5,
  };

  @override
  double total2() => basePrice * multesize[size]!;
}
void main(){
  List
}

