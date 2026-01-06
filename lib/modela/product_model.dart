class ProductModel{
   final String image;
   final String name;
   final int price;
   final String description;
   ProductModel({
     required this.image,
     required this.name,
     required this.price,
     required this.description
   });
   static List<ProductModel> product=[
     ProductModel(
       image:"assets/product/product1.png",
       name:"October",
       price:200,
       description:"reversible angora cardigan"
     ),
     ProductModel(
         image:"assets/product/product2.png",
         name:"October",
         price:300,
         description:"reversible angora cardigan"
     ),
     ProductModel(
         image:"assets/product/product3.png",
         name:"October",
         price:400,
         description:"reversible angora cardigan"
     ),
     ProductModel(
         image:"assets/product/product4.png",
         name:"October",
         price:500,
         description:"reversible angora cardigan"
     ),
     ProductModel(
         image:"assets/product/product5.png",
         name:"October",
         price:600,
         description:"reversible angora cardigan"
     ),
     ProductModel(
         image:"assets/product/product6.png",
         name:"October",
         price:700,
         description:"reversible angora cardigan"
     ),
   ];
}