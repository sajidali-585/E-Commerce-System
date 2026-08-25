import 'dart:io';

class Product {
  int productId;
  String productName;
  String productCategory;
  double productPrice;
  int stockQuantity;

  Product(
    this.productId,
    this.productName,
    this.productCategory,
    this.productPrice,
    this.stockQuantity,
  );
}

// ========================= SHOPPING CLASS ====================================
class ShoppingSystem {
  List<Product> products = [];
  List<Order> orders = [];

  ShoppingSystem() {
    products.add(Product(1, "Laptop", "Electronics", 120000.0, 1));

    products.add(Product(2, "Mouse", "Electronics", 4000.0, 5));

    products.add(Product(3, 'Keyboard', "Electronics", 5000.0, 2));
  }

  // ================ VALIDATION =================================

  int readInt(String message) {
    while (true) {
      stdout.write(message);

      String input = stdin.readLineSync()!;

      int? value = int.tryParse(input);

      if (value != null) {
        return value;
      }
      print("Please Enter a Valid Number!");
    }
  }

  double readDouble(String message) {
    while (true) {
      stdout.write(message);

      String input = stdin.readLineSync()!;

      double? value = double.tryParse(input);

      if (value != null) {
        return value;
      }

      print("Please Enter a Valid Float Number!");
    }
  }

  String readString(String message) {
    while (true) {
      stdout.write(message);

      String input = stdin.readLineSync()!.trim();

      if (input.isNotEmpty) {
        return input;
      }

      print("Please Enter a Valid String!");
    }
  }
  // ================ VALIDATION =================================

  // ================ ADD PRODUCT =================================
  void addProduct() {
    int productId;
    while (true) {
      productId = readInt("Enter the Product Id: ");
      bool exists = false;

      for (var product in products) {
        if (product.productId == productId) {
          exists = true;
          break;
        }
      }

      if (exists) {
        print("Id Already Exists. Enter Another Id!");
      } else {
        break;
      }
    }

    String productName = readString("Enter the Product Name: ");

    String productCategory = readString("Enter Product Category: ");

    double productPrice;
    while (true) {
      productPrice = readDouble("Enter the Product Price: ");

      if (productPrice > 0) {
        break;
      } else {
        print("Price Must Be Greater Than 0!");
      }
    }

    int stockQuantity;
    while (true) {
      stockQuantity = readInt("Enter the Product Stored Stock Quantity: ");

      if (stockQuantity > 0) {
        break;
      } else {
        print("Quantity Must Be Greater Than 0!");
      }
    }

    var newProduct = Product(
      productId,
      productName,
      productCategory,
      productPrice,
      stockQuantity,
    );

    products.add(newProduct);
    print("Product Details Added Successfully!");
  }

  // ================ VIEW SINGLE PRODUCT =================================
  void viewProduct(Product product) {
    print("Product ID is: ${product.productId}");
    print("Product Name is: ${product.productName}");
    print("Product Category is: ${product.productCategory}");
    print("Product Price is: ${product.productPrice.toStringAsFixed(2)}");
    print("Stock Quantity is: ${product.stockQuantity}");
    print("--------------------------------------------\n");
  }

  // ================ VIEW MULTIPLE PRODUCT =================================
  void viewProducts() {
    if (products.isEmpty) {
      print("No Products Available!");
      return;
    }

    print("\n===== Display of Products =====");
    for (var product in products) {
      viewProduct(product);
    }
  }

  // ================ VIEW MULTIPLE PRODUCT =================================
  void searchProduct() {
    String searchName = readString("Enter The Name To Search: ");
    bool found = false;

    for (var product in products) {
      if (product.productName.toLowerCase() == searchName.toLowerCase()) {
        found = true;
        viewProduct(product);
      }
    }

    if (!found) {
      print("The Product With Name: $searchName Doesn't Exist!");
    }
  }

  // ================ FILTER PRODUCT BY CATEGOY ==============================
  void filterProductByCategory() {
    String filterCategory = readString("Enter The Product Categoy To Search: ");
    bool found = false;

    for (int i = 0; i < products.length; i++) {
      if (products[i].productCategory.toLowerCase() ==
          filterCategory.toLowerCase()) {
        found = true;
        viewProduct(products[i]);
      }
    }

    if (!found) {
      print("The Product With Category: $filterCategory Doesn't Exist!");
    }
  }

  // ================ SORT PRODUCT ==============================
  void sortProductByPrice() {
    products.sort((a, b) {
      return a.productPrice.compareTo(b.productPrice);
    });
    viewProducts();
  }

  // ================ UPDATE PRODUCT ==============================
  void updateProduct() {
    int updateId = readInt("Enter the Product ID To Update: ");

    bool found = false;

    for (var product in products) {
      if (product.productId == updateId) {
        found = true;

        String newName = readString("Enter the New Product Name: ");

        product.productName = newName;

        String newCategory = readString("Enter the New Product Category: ");

        product.productCategory = newCategory;

        double newPrice;

        while (true) {
          newPrice = readDouble("Enter The New Price For The Product: ");

          if (newPrice > 0) {
            break;
          } else {
            print("Price Must Be Greater Than 0!");
          }
        }

        product.productPrice = newPrice;

        int newQuantity;

        while (true) {
          newQuantity = readInt("Enter the New Quantity For the Product: ");

          if (newQuantity > 0) {
            break;
          } else {
            print("Quantity Must Be Greater Than 0!");
          }
        }

        product.stockQuantity = newQuantity;

        viewProduct(product);
        return;
      }
    }

    if (!found) {
      print("The Product is Not Found With This ID!");
    }
  }

  int generateOrderId() {
    if (orders.isEmpty) {
      return 1;
    }

    return orders.length + 1;
  }

  // ================ ORDER HISTORY ==============================
  void orderHistory() {
    if (orders.isEmpty) {
      print("No Order History Available!");
      return;
    }

    print("\n========== ORDER HISTORY ==========");

    for (var order in orders) {
      print("\n-----------------------------------------");
      print("Order ID is: ${order.orderId}");
      print("Order Date is: ${order.orderDate}");
      print("-----------------------------------------");

      for (var item in order.purchasedProducts) {
        print("Product ID is: ${item.product.productId}");
        print("Product Name is: ${item.product.productName}");
        print("Product Quantity is: ${item.quantity}");
        print(
          "Product Price is: "
          "${item.product.productPrice.toStringAsFixed(2)}",
        );

        double subTotal = item.product.productPrice * item.quantity;

        print(
          "Product Subtotal is: "
          "${subTotal.toStringAsFixed(2)}",
        );

        print("-----------------------------------------");
      }

      print(
        "Order Total Price is: "
        "${order.totalPrice.toStringAsFixed(2)}",
      );

      print("=========================================");
    }
  }
}

// ========================= CART ITEM CLASS ====================================
class CartItem {
  Product product;
  int quantity;

  CartItem(this.product, this.quantity);
}

// ========================= SHOPPING CART CLASS ====================================
class ShoppingCart {
  List<CartItem> cartItems = [];

  ShoppingSystem shoppingSystem;

  ShoppingCart(this.shoppingSystem);

  void addToCart() {
    int requestedQuantity;

    // ================= GET PRODUCT =================

    int enteredId = shoppingSystem.readInt(
      "Enter The Product ID To Add To Cart: ",
    );

    Product? selectedProduct;

    for (var product in shoppingSystem.products) {
      if (product.productId == enteredId) {
        selectedProduct = product;
        break;
      }
    }

    // ================= PRODUCT NOT FOUND =================

    if (selectedProduct == null) {
      print("No Product With ID: $enteredId Found!");
      return;
    }

    // ================= STOCK CHECK =================

    // Stock remains unchanged when adding to cart.
    // Stock will only decrease during checkout.

    if (selectedProduct.stockQuantity <= 0) {
      print("The Store is Out of Stock!");
      return;
    }

    // ================= GET QUANTITY =================

    while (true) {
      requestedQuantity = shoppingSystem.readInt(
        "Enter The Purchasing Product Quantity: ",
      );

      if (requestedQuantity > 0 &&
          requestedQuantity <= selectedProduct.stockQuantity) {
        break;
      } else {
        print(
          "Quantity must be greater than 0 and cannot exceed available stock.",
        );
      }
    }

    // ================= CHECK EXISTING CART ITEM =================

    CartItem? existingItem;

    for (var item in cartItems) {
      if (item.product.productId == selectedProduct.productId) {
        existingItem = item;
        break;
      }
    }

    // ================= EXISTING ITEM =================

    if (existingItem != null) {
      int totalQuantity = existingItem.quantity + requestedQuantity;

      // Combined cart quantity cannot exceed store stock.
      if (totalQuantity <= selectedProduct.stockQuantity) {
        existingItem.quantity = totalQuantity;

        print("Product Quantity Updated In Cart Successfully!");
      } else {
        print("Cannot add product. Total quantity exceeds available stock!");
        return;
      }
    }
    // ================= NEW CART ITEM =================
    else {
      CartItem newItem = CartItem(selectedProduct, requestedQuantity);

      cartItems.add(newItem);

      print("Product Added To Cart Successfully!");
    }
  }

  // ========== VIEW CART ==========
  void viewCart() {
    if (cartItems.isEmpty) {
      print("No Cart Items!");
      return;
    }

    double total = 0;
    print("========== SHOPPING CART ==========");
    for (int i = 0; i < cartItems.length; i++) {
      double subtotal =
          cartItems[i].product.productPrice * cartItems[i].quantity;

      total += subtotal;

      print("Product ID is: ${cartItems[i].product.productId}");
      print("Product Name is: ${cartItems[i].product.productName}");
      print("Product Category  is: ${cartItems[i].product.productCategory}");
      print(
        "Product Price is: ${cartItems[i].product.productPrice.toStringAsFixed(2)}",
      );
      print("Product Quantity is: ${cartItems[i].quantity}");
      print("Product Subtotal is: ${subtotal.toStringAsFixed(2)}");
      print("-------------------------------------------------");
    }
    print("Cart Total Price is: ${total.toStringAsFixed(2)}");
  }

  // ========== UPDATE CART ==========
  void updateCartQuantity() {
    if (cartItems.isEmpty) {
      print("No Items in Cart!");
      return;
    }

    CartItem? selectedItem;

    int updateQuantityId = shoppingSystem.readInt(
      "Enter The Id to Update The Quantity of The Product: ",
    );

    for (var item in cartItems) {
      if (item.product.productId == updateQuantityId) {
        selectedItem = item;
        break;
      }
    }

    if (selectedItem == null) {
      print("Product is Not in The Cart!");
      return;
    }
    int newQuantity;
    while (true) {
      newQuantity = shoppingSystem.readInt(
        "Enter The New Quantity To Update: ",
      );

      if (newQuantity > 0 &&
          newQuantity <= selectedItem.product.stockQuantity) {
        break;
      } else {
        print(
          "Quantity must be greater than 0 and cannot exceed available stock!",
        );
      }
    }

    selectedItem.quantity = newQuantity;
    print("Cart Quantity Updated Successfully!");
  }

  // ========== REMOVE PRODUCT FROM CART ==========
  void removeProductFromCart() {
    if (cartItems.isEmpty) {
      print("The Cart is Empty!");
      return;
    }

    int removeProductId = shoppingSystem.readInt(
      "Enter the ID of Product To Remove From Cart: ",
    );

    bool found = false;

    for (int i = 0; i < cartItems.length; i++) {
      if (cartItems[i].product.productId == removeProductId) {
        found = true;
        cartItems.removeAt(i);
        print("The Product With ID: $removeProductId is Removed Successfully!");
        return;
      }
    }

    if (!found) {
      print("The Product is Not Found!");
    }
  }

  // ========== CLEAR CART ==========
  void clearCart() {
    if (cartItems.isEmpty) {
      print("The Cart is Already Empty!");
      return;
    }

    cartItems.clear();
    print("The Cart is Cleared Successfully!");
  }

  // ============================== CHECKOUT =================================
  void checkOut() {
    if (cartItems.isEmpty) {
      print("The Cart is Empty!");
      return;
    }

    // ================= STOCK VALIDATION =================
    for (var item in cartItems) {
      if (item.product.stockQuantity < item.quantity) {
        print("Insufficient stock for ${item.product.productName}!");
        return;
      }
    }

    // ================= CALCULATE TOTAL =================
    double total = 0;

    for (var item in cartItems) {
      double subTotal = item.product.productPrice * item.quantity;

      total += subTotal;
    }

    for (var item in cartItems) {
      item.product.stockQuantity -= item.quantity;
    }

    int orderId = shoppingSystem.generateOrderId();

    Order newOrder = Order(
      orderId,
      total,
      List<CartItem>.from(cartItems),
      DateTime.now(),
    );

    // ================= SAVE ORDER =================
    shoppingSystem.orders.add(newOrder);

    // ================= CLEAR CART =================
    cartItems.clear();

    print("Checkout Successful!");
    print("Order ID: $orderId");
    print("Total Price: ${total.toStringAsFixed(2)}");
  }
}

// ========================= ORDER CLASS ===============================
class Order {
  int orderId;
  List<CartItem> purchasedProducts;
  double totalPrice;
  DateTime orderDate;

  Order(this.orderId, this.totalPrice, this.purchasedProducts, this.orderDate);
}

void main() {
  ShoppingSystem shoppingSystem = ShoppingSystem();
  ShoppingCart shoppingCart = ShoppingCart(shoppingSystem);

  while (true) {
    print("\n========== E-COMMERCE SYSTEM ==========");
    print("1. Add Product");
    print("2. View Products");
    print("3. Search Product");
    print("4. Filter Product By Category");
    print("5. Sort Product By Price");
    print("6. Update Product");
    print("7. Add Product To Cart");
    print("8. View Cart");
    print("9. Update Cart Quantity");
    print("10. Remove Product From Cart");
    print("11. Clear Cart");
    print("12. Checkout");
    print("13. Order History");
    print("0. Exit");

    int choice = shoppingSystem.readInt("Enter Your Choice: ");

    switch (choice) {
      case 1:
        shoppingSystem.addProduct();
        break;

      case 2:
        shoppingSystem.viewProducts();
        break;

      case 3:
        shoppingSystem.searchProduct();
        break;

      case 4:
        shoppingSystem.filterProductByCategory();
        break;

      case 5:
        shoppingSystem.sortProductByPrice();
        break;

      case 6:
        shoppingSystem.updateProduct();
        break;

      case 7:
        shoppingCart.addToCart();
        break;

      case 8:
        shoppingCart.viewCart();
        break;

      case 9:
        shoppingCart.updateCartQuantity();
        break;

      case 10:
        shoppingCart.removeProductFromCart();
        break;

      case 11:
        shoppingCart.clearCart();
        break;

      case 12:
        shoppingCart.checkOut();
        break;

      case 13:
        shoppingSystem.orderHistory();
        break;

      case 0:
        print("Thank You For Using The E-Commerce System!");
        return;

      default:
        print("Invalid Choice! Please Try Again.");
    }
  }
}
