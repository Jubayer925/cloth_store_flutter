

import 'dart:ui';

var categoryData = {
  "Tops" : ["T-shirt", "Polo Shirt", "Dress Shirt", "Blouse", "Tank Top", "Crop Top", "Hoodie", "Sweater", "Sweatshirt", "Jacket", "Coat", "Cardigan", "Vest", ],
  "Bottoms" : ["Jeans", "Chinos", "Shorts", "Cargo Pants", "Skirt", "Trousers", "Joggers", "Leggings", "Dress Pants", "Culottes", "Capris", "Overalls", ],
  "Shoes" : ["Running Shoes", "Running Shoes", "Formal Shoes", "Boots", "Sandals", "Heels", "Loafers", "Wedges", "Flats", "Flip-Flops", "Slippers", "Hiking Shoes",],
  "Headwear" : ["Cap", "Hat", "Beanie", "Headband", "Bandana", "Sun Hat", "Bucket Hat", "Fedora", "Beret", "Visor", "Scarf",],
  "Accessories" : ["Watch", "Sunglasses", "Wallet", "Tie", "Bow Tie", "Necklace", "Belt", "Bracelet", "Ring", "Handbag", "Backpack", "Clutch","Gloves"],

};

var occasionData = {
  "Daily Life" : ["Work", "Office", "School", "College", "Shopping", "Travel", "Casual Hangout", "Coffee Date", ],
  "Events & Celebrations" : ["Party", "Night Out", "Wedding Guest", "Birthday Celebration", "Festival Look", "Music Festival", "Holiday Gathering", "Concert", "Dress Pants",],
  "Special & Formal" : ["Business Meeting", "Job Interview", "Seminar", "Networking Event", "Gala", "Award Night", "Presentation", "Formal Dinner",],
  "Seasonal & Outdoor" : ["Beach Day", "Picnic", "Hiking", "Park", "Adventure", "Summer BBQ", "Rainy Day Out", "Winter Gathering",],
  "Sports & Fitness" : ["Gym", "Workout", "Yoga Class", "Running", "Jogging", "Sports Match",],

};

 List<Map<String, dynamic>> colorDataWhite = [
  {
    "Name" : "White",
    "Color" : Color(0xffffffff)
  },
  {
    "Name" : "Soft White",
    "Color" : Color(0xffFAFAFA)
  },
  {
    "Name" : "Off White",
    "Color" : Color(0xffF5F5F5)
  },
  {
    "Name" : "Ivory",
    "Color" : Color(0xffF5F5F5)
  },
  {
    "Name" : "Cream",
    "Color" : Color(0xffFFFDD0)
  },
  {
    "Name" : "Shell",
    "Color" : Color(0xffFDF3E7)
  },
];

List<Map<String, dynamic>> colorDataBlack = [
  {
    "Name" : "Black",
    "Color" : Color(0xff000000)
  },
  {
    "Name" : "Charcoal",
    "Color" : Color(0xff333333)
  },
  {
    "Name" : "Dark Gray",
    "Color" : Color(0xff4F4F4F)
  },
  {
    "Name" : "Medium Gray",
    "Color" : Color(0xff808080)
  },
  {
    "Name" : "Light Gray",
    "Color" : Color(0xffD3D3D3)
  },
  {
    "Name" : "Silver",
    "Color" : Color(0xffC0C0C0)
  },
];

List<Map<String, dynamic>> colorDatRed = [
  {
    "Name" : "Red",
    "Color" : Color(0xffFF0000)
  },
  {
    "Name" : "Crimson",
    "Color" : Color(0xffDC143C)
  },
  {
    "Name" : "Burgundy",
    "Color" : Color(0xff800020)
  },
  {
    "Name" : "Rose",
    "Color" : Color(0xffFF007F)
  },
  {
    "Name" : "Blush Pink",
    "Color" : Color(0xffFFC0CB)
  },
  {
    "Name" : "Coral",
    "Color" : Color(0xffFF7F50)
  },

];

List<Map<String, dynamic>> colorDataOrange = [

  {
    "Name" : "Dark orange",
    "Color" : Color(0xffB85B1E)
  },
  {
    "Name" : "Orange",
    "Color" : Color(0xffFFA500)
  },
  {
    "Name" : "Amber",
    "Color" : Color(0xffFFBF00)
  },
  {
    "Name" : "Mustard",
    "Color" : Color(0xffFFDB58)
  },
  {
    "Name" : "Gold",
    "Color" : Color(0xffFFD700)
  },
  {
    "Name" : "Lemon Yellow",
    "Color" : Color(0xffFFF44F)
  },
  {
    "Name" : "Peach",
    "Color" : Color(0xffFFDAB9)
  },
];

List<Map<String, dynamic>> colorGreenData = [
  {
    "Name" : "Emerald",
    "Color" : Color(0xff50C878)
  },
  {
    "Name" : "Mint",
    "Color" : Color(0xff3EB489)
  },
  {
    "Name" : "Olive",
    "Color" : Color(0xff808000)
  },
  {
    "Name" : "Lime",
    "Color" : Color(0xff32CD32)
  },
  {
    "Name" : "Forest Green",
    "Color" : Color(0xff228B22)
  },
  {
    "Name" : "Seafoam",
    "Color" : Color(0xff9FE2BF)
  },
];

List<Map<String, dynamic>> colorBlueData = [
  {
    "Name" : "Navy Blue",
    "Color" : Color(0xff000080)
  },
  {
    "Name" : "Royal Blue",
    "Color" : Color(0xff4169E1)
  },
  {
    "Name" : "Sky Blue",
    "Color" : Color(0xff87CEEB)
  },
  {
    "Name" : "Teal",
    "Color" : Color(0xff008080)
  },
  {
    "Name" : "Turquoise",
    "Color" : Color(0xff40E0D0)
  },
  {
    "Name" : "Baby Blue",
    "Color" : Color(0xff89CFF0)
  },

];

List<Map<String, dynamic>> colorPurpleData = [
  {
    "Name" : "Purple",
    "Color" : Color(0xff800080)
  },
  {
    "Name" : "Plum",
    "Color" : Color(0xff8E4585)
  },
  {
    "Name" : "Lilac",
    "Color" : Color(0xffC8A2C8)
  },
  {
    "Name" : "Magenta",
    "Color" : Color(0xffFF00FF)
  },
  {
    "Name" : "Lavender",
    "Color" : Color(0xffE6E6FA)
  },
];

List<Map<String, dynamic>> colorBrownData = [
  {
    "Name" : "Brown",
    "Color" : Color(0xff964B00)
  },
  {
    "Name" : "Chocolate",
    "Color" : Color(0xff7B3F00)
  },
  {
    "Name" : "Coffee",
    "Color" : Color(0xff6F4E37)
  },
  {
    "Name" : "Camel",
    "Color" : Color(0xffC19A6B)
  },
  {
    "Name" : "Tan",
    "Color" : Color(0xffD2B48C)
  },
  {
    "Name" : "Beige",
    "Color" : Color(0xffF5F5DC)
  },
];