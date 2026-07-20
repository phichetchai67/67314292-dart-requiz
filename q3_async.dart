Future<Map<String,dynamic>> fetchOrder(int orderId) async{
  await Future.delayed(Duration(seconds: 2));

  if(orderId <= 0){
    throw Exception("รหัสคำสั้งซื้อไม่ถูกต้อง");
  }return{
    "id":orderId,
    "menu":"ลาเต้",
    "total":65.0
  };

}
Stream trackOrder()async*{

  await Future.delayed(Duration(seconds: 1));
  yield "รับออร์เดอร์แล้ว";
  await Future.delayed(Duration(seconds: 1));
  yield "กำลังจัดทำ";
  await Future.delayed(Duration(seconds: 1));
  yield "จัดส่งเรียบร้อย";
}
Future<void> main()async{
  print("เริ่มโหลดข้อมูล...");

  try{
    var order1 = await fetchOrder(7);
    print("ได้ข้อมูลออร์เดอร์: $order1");
  }catch (e){
    print("เกิดข้อผิดพลาด: $e");
  }
  print("จบรายการ");
  print("---");

  try{
    var order1 = await fetchOrder(0);
    print("ได้ข้อมูลออร์เดอร์: $order1");
  }catch (e){
    print("เกิดข้อผิดพลาด: $e");
  }
  print("จบรายการ");
  print("---");

  await for(String i in trackOrder()){
    print("สถาณะ: $i");
  }
  print("ติดตามสถาณะเสร็จสิ้น");
}