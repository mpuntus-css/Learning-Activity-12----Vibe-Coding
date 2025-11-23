# Calorie Tracker App Blueprint

## Overview

This document outlines the plan and progress for the Calorie Tracker app. This app will allow users to track their daily calorie intake by providing a list of ingredients for their meals. The app uses Firebase for authentication and data storage.

## Current Features

*   **Firebase Integration:** The app is connected to a Firebase project, and the necessary dependencies have been added.
*   **Authentication:** Users can sign up and log in using email and password. The authentication state is managed to show the appropriate screen.
*   **Calorie Tracking:**
    *   A predefined list of ingredients with calorie data is available.
    *   Users can select ingredients from a list to create a meal.
    *   The app calculates and displays the total calories for the selected ingredients.
    *   The user's daily calorie intake is stored in the Firestore database.
*   **UI:** 
    *   A login screen with email and password fields.
    *   A registration screen for new users.
    *   A home screen to display the total daily calorie intake and a button to add a new meal.
    *   An "Add Meal" screen to select ingredients and save the meal.

## Plan

1.  **Connect to Firebase:**
    *   **DONE:** Add Firebase dependencies to the project.
    *   **DONE:** Configure Firebase for the Android and Web platforms.
    *   **DONE:** Initialize Firebase in the `main.dart` file.
2.  **Implement Authentication:**
    *   **DONE:** Create a login screen with email and password fields.
    *   **DONE:** Create a registration screen for new users.
    *   **DONE:** Use Firebase Authentication to manage user sessions.
3.  **Develop Calorie Tracking:**
    *   **DONE:** Create a predefined list of ingredients and their calorie values.
    *   **DONE:** Build a UI for users to select ingredients from the list.
    *   **DONE:** Calculate and display the total calories for the selected ingredients.
    *   **DONE:** Store the user's daily calorie intake in the Firestore database.
4.  **Build the UI:**
    *   **DONE:** Design a home screen to display the daily calorie intake.
    *   **DONE:** Create a screen to add new meals and select ingredients.
    *   **DONE:** Ensure a user-friendly and responsive layout.
