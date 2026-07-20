final vatRate = 0.07;

double calcTotal({required int price,required int qty,required double discount}){
  return (price * qty - discount) * (1 + vatRate);
}
void main(){
  final shopName = "Dart Cafe";
  print("ร้าน: $shopName");
  print("อัตราภาษี (vatRate): $vatRate");
  print("---");

  List<String> categories = ["เครื่องดื่ม","ของคาว","ของหวาน"];
  var menu = {
    "ลาเต้":55,
    "ข้าวผัด":60,
    "ไข่เจียว":30,
    "เค้ก":20,
  };
  print("หมวดเมนู: $categories");
  print("จำนวนเมนูทั้งหมด: ${menu.length} รายการ");
  print("ราคาลาเต้: ${menu['ลาเต้']} บาท");
  print("---");

  print("เมนูราคาตั้งแต่ 50 บาทขึ้นไป:");
  for(var i in menu.entries){
    if(i.value > 50){
      print("${i.key} : ${i.value} บาท");
    }
  }
  print("---");
  var total1 = calcTotal(price: 110, qty: 1, discount: 0);
  print("ยอดสุทธิ (ไม่มีส่วนลด): $total1 บาท");
  var total2 = calcTotal(price: 110, qty: 1, discount: 10);
  print("ยอดสุทธิ (ส่วนลด 10 บาท): $total2 บาท");
  print("---");

  String? coupon;
  print("ความยาวคูปอง: ${coupon?.length?? 0}");
  coupon = 'NO-COUPON';
  print("คูปองหลังกำหนดค่า: $coupon");
}