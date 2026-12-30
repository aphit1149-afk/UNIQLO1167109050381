class Uniqulo {
  final String imageUrl;
  final String title;
  final String category;
  final int price;

  Uniqulo({
    required this.imageUrl,
    required this.title,
    required this.category,
    required this.price,
  });

  static final List<Uniqulo> samples = [
    Uniqulo(imageUrl: 'assets/images/img1.png', title: 'AIRism Cotton T-Shirt', category: 'Women', price: 390),
    Uniqulo(imageUrl: 'assets/images/img2.png', title: 'Crew Neck T-Shirt', category: 'Men', price: 390),
    Uniqulo(imageUrl: 'assets/images/img3.png', title: 'Linen Blend Shirt', category: 'Women', price: 790),
    Uniqulo(imageUrl: 'assets/images/img4.png', title: 'Oxford Shirt', category: 'Men', price: 990),
    Uniqulo(imageUrl: 'assets/images/img5.png', title: 'Crew Neck Sweater', category: 'Men', price: 1290),
    Uniqulo(imageUrl: 'assets/images/img6.png', title: 'Sweat Pullover Hoodie', category: 'Men', price: 1490),
    Uniqulo(imageUrl: 'assets/images/img7.png', title: 'Pullover Hoodie', category: 'Women', price: 1490),
    Uniqulo(imageUrl: 'assets/images/img8.png', title: 'Wide Straight Pants', category: 'Women', price: 1290),
    Uniqulo(imageUrl: 'assets/images/img9.png', title: 'Straight Jeans', category: 'Men', price: 1290),
    Uniqulo(imageUrl: 'assets/images/img10.png', title: 'Pleated Skirt', category: 'Women', price: 990),
    Uniqulo(imageUrl: 'assets/images/img11.png', title: 'Cotton Chino Pants', category: 'Men', price: 990),
    Uniqulo(imageUrl: 'assets/images/img12.png', title: 'Socks 3 Pairs', category: 'Accessories', price: 290),
    Uniqulo(imageUrl: 'assets/images/img13.png', title: 'Ribbed Socks', category: 'Accessories', price: 190),
    Uniqulo(imageUrl: 'assets/images/img14.png', title: 'Canvas Tote Bag', category: 'Accessories', price: 590),
    Uniqulo(imageUrl: 'assets/images/img15.png', title: 'Round Mini Shoulder Bag', category: 'Accessories', price: 590),
    Uniqulo(imageUrl: 'assets/images/img16.png', title: 'Cotton Cap', category: 'Accessories', price: 490),
    Uniqulo(imageUrl: 'assets/images/img17.png', title: 'Sunglasses', category: 'Accessories', price: 590),
    Uniqulo(imageUrl: 'assets/images/img18.png', title: 'Utility Zip Jacket', category: 'Men', price: 1490),
    Uniqulo(imageUrl: 'assets/images/img19.png', title: 'V-Neck Cardigan', category: 'Women', price: 1290),
    Uniqulo(imageUrl: 'assets/images/img20.png', title: 'Court Sneakers', category: 'Accessories', price: 1490),
  ];
}
