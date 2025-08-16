🍔 Foodie – Customer Zomato App
📖 Project Overview

The Customer App is designed for end-users to browse restaurants, add food items to cart, and place orders. Customers can also track their orders in real-time as the status changes from New → Preparing → Ready → Out for Delivery → Delivered.

This app focuses on clean UI inspired by Zomato with a red-themed design.

🏗 BLoC Architecture Overview

This app follows BLoC (Business Logic Component) architecture for state management.

AuthBloc – Handles login, signup, logout, and authentication flow.

CartBloc – Manages items added to cart, quantity updates, and total amount.

OrderBloc – Places orders and tracks their statuses.

ThemeBloc – Manages global theming (colors, dark mode, etc).

Data Flow:

UI → Event → Bloc → State → UI


⚙️ Setup & Run Instructions

Clone the repository

git clone https://github.com/Nishtha-7/customer_app.git
cd foodie-customer


Install dependencies

flutter pub get

Run the app

flutter run