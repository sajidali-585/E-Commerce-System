# E-Commerce System

A **Dart Practice Project** designed to build a strong understanding of Dart programming, Object-Oriented Programming (OOP), collections, functions, validation, and business logic by developing a console-based **E-Commerce System**.

## 📌 Project Overview

The E-Commerce System simulates the basic functionality of an online shopping application. Users can manage products, search and filter products, add products to a shopping cart, update quantities, remove items, checkout orders, and view previous orders.

This project focuses mainly on **building programming logic in Dart** rather than creating a graphical user interface. The project can later be converted into a complete **Flutter E-Commerce application** with a modern UI.

## 🎯 Project Objectives

The main objectives of this project are:

* Practice Dart programming fundamentals.
* Improve logical problem-solving skills.
* Understand and apply Object-Oriented Programming.
* Work with classes and objects.
* Practice using `List` collections.
* Create reusable functions.
* Implement input validation.
* Practice searching and filtering data.
* Practice sorting data.
* Understand relationships between different classes.
* Build real-world business logic.
* Prepare the project for future Flutter development.

## 🛍️ Main Features

The system provides the following features:

1. **Add Product**

   * Add a new product to the system.
   * Store product ID, name, category, price, and stock quantity.
   * Prevent duplicate product IDs.
   * Validate user input.

2. **View Products**

   * Display all available products.
   * Show product details such as:

     * Product ID
     * Product name
     * Category
     * Price
     * Stock quantity

3. **Search Product**

   * Search for a product using its name or other relevant information.
   * Display matching products.

4. **Filter Products**

   * Filter products according to their category.
   * Display only products belonging to the selected category.

5. **Sort Products**

   * Sort products according to their price.
   * Display products from lowest to highest price.

6. **Add Product to Cart**

   * Select a product using its ID.
   * Specify the required quantity.
   * Check whether enough stock is available.
   * Add the selected product to the shopping cart.

7. **View Cart**

   * Display all products currently added to the cart.
   * Show quantity and price for each item.
   * Calculate the total cart amount.

8. **Update Cart Quantity**

   * Increase or decrease the quantity of an item.
   * Validate the requested quantity.
   * Ensure the quantity does not exceed available stock.

9. **Remove Product from Cart**

   * Remove a specific product from the shopping cart.

10. **Clear Cart**

    * Remove all products from the cart at once.

11. **Checkout**

    * Calculate the final order total.
    * Confirm the purchase.
    * Create an order from the cart.
    * Clear the cart after a successful checkout.

12. **View Order History**

    * Store completed orders.
    * Display previously completed orders.

## 🧱 Main Classes

The project can be organized using several classes:

### Product

Represents a product available in the e-commerce system.

Example properties:

* `productId`
* `productName`
* `productCategory`
* `productPrice`
* `stockQuantity`

### ShoppingSystem

Responsible for managing products and product-related operations.

Responsibilities include:

* Adding products
* Viewing products
* Searching products
* Filtering products
* Sorting products
* Finding products by ID

### CartItem

Represents one product inside the shopping cart.

It can contain:

* Product
* Quantity
* Price information

### ShoppingCart

Responsible for managing the user's shopping cart.

Responsibilities include:

* Adding products
* Viewing cart
* Updating quantities
* Removing products
* Clearing cart
* Calculating total price
* Checkout processing

### Order

Represents a completed purchase.

An order can contain:

* Order ID
* Ordered products
* Total amount
* Order date

## 🧠 Dart Concepts Practiced

This project provides practice with important Dart concepts such as:

* Variables
* Data types
* Strings
* Integers
* Doubles
* Boolean values
* Functions
* Parameters
* Return values
* Conditional statements
* `if/else`
* `switch`
* `for` loops
* `while` loops
* `List`
* `Map`
* Classes
* Objects
* Constructors
* Methods
* Null safety
* Exception handling
* Input validation
* Searching
* Filtering
* Sorting
* Object relationships

## 🛡️ Input Validation

The system should validate user input before performing operations.

For example:

* Product ID should be a valid number.
* Product name should not be empty.
* Product price should be greater than zero.
* Stock quantity should not be negative.
* Product IDs should be unique.
* Cart quantity should be greater than zero.
* Cart quantity should not exceed available stock.
* A product should exist before adding it to the cart.
* An item should exist before updating or removing it.

## 📚 Why This Project Is Useful

This project is more than a simple Dart exercise because it simulates the logic of a real-world application.

It helps develop the ability to think about:

**Input → Validation → Processing → Data Update → Output**

For example:

User selects Product
        ↓
Enter Product ID
        ↓
Find Product
        ↓
Check Product Exists
        ↓
Enter Quantity
        ↓
Check Stock
        ↓
Add to Cart
        ↓
Display Updated Cart


## 🚀 Future Flutter Version

After completing the Dart console version, the project can be converted into a Flutter application.

Possible Flutter screens include:

* 🏠 Home Screen
* 🛍️ Product Screen
* 🔍 Search Screen
* 🏷️ Category Screen
* 🛒 Shopping Cart Screen
* 💳 Checkout Screen
* 📦 Order History Screen
* 👤 Profile Screen

The Dart business logic developed in this project can later help when implementing the actual Flutter application.

## 📈 Learning Outcome

After completing this project, you should have better experience with **building logic from requirements instead of simply writing isolated Dart syntax**.

The project is especially useful for practicing how multiple classes work together:

Product
   ↓
ShoppingSystem
   ↓
ShoppingCart
   ↓
CartItem
   ↓
Order


This makes the project a good intermediate-level Dart practice project and a strong foundation for building a complete **Flutter E-Commerce application** in the future.

## 🛠️ Technologies

* **Language:** Dart
* **Application Type:** Console Application
* **Future Framework:** Flutter
* **Programming Approach:** Object-Oriented Programming (OOP)

## ⭐ Project Status

**Status:** Completed / Practice Project

This project was created to strengthen Dart programming, OOP, collection handling, validation, and real-world application logic before moving toward Flutter development.

