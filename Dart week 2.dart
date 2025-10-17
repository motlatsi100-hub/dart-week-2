void main() {
  // Sample list of item prices
  List<double> cartItems = [5.0, 15.0, 25.0, 8.0, 50.0];

  print("Original Cart Items: $cartItems");

  // -----------------------------
  // 1. Filter out items below $10 using an anonymous function
  // -----------------------------
  cartItems = cartItems.where((item) => item >= 10).toList();
  print("Filtered Cart Items (>= \$10): $cartItems");

  // -----------------------------
  // 2. Define a discount function (higher-order)
  // -----------------------------
  double discountRate = 10; // 10% discount
  double discountFunction(double price) => price * (1 - discountRate / 100);

  // -----------------------------
  // 3. Apply discount using higher-order function
  // -----------------------------
  List<double> discountedCart = applyDiscount(cartItems, discountFunction);
  print("Discounted Cart Items: $discountedCart");

  // -----------------------------
  // 4. Calculate total including optional tax
  // -----------------------------
  double taxRate = 5; // 5% tax
  double totalPrice = calculateTotal(discountedCart, tax: taxRate);
  print("Total Price after Discount & Tax: \$${totalPrice.toStringAsFixed(2)}");

  // -----------------------------
  // 5. Apply special factorial discount
  // -----------------------------
  int numItems = discountedCart.length;
  double factorialDiscountPercent = calculateFactorialDiscount(numItems);
  double finalPrice = totalPrice * (1 - factorialDiscountPercent / 100);

  print("Factorial Discount: ${factorialDiscountPercent.toStringAsFixed(2)}%");
  print("Final Price after Factorial Discount: \$${finalPrice.toStringAsFixed(2)}");
}

// -----------------------------
// Function: Calculate total with optional tax
// -----------------------------
double calculateTotal(List<double> prices, {double tax = 0}) {
  double sum = prices.reduce((a, b) => a + b);
  return sum * (1 + tax / 100);
}

// -----------------------------
// Higher-order function: Apply discount to list of prices
// -----------------------------
List<double> applyDiscount(List<double> prices, double Function(double) discountFunc) {
  return prices.map((price) => discountFunc(price)).toList();
}

// -----------------------------
// Recursive function: Calculate factorial-based discount
// -----------------------------
double calculateFactorialDiscount(int n) {
  if (n <= 1) return 1;
  return n * calculateFactorialDiscount(n - 1);
}
