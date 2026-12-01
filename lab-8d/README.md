# Lab 8D - SwiftUI Layout and Form Interaction

## Objective
Build a responsive event registration form using SwiftUI
and implement declarative form validation.

## Features
- Participant name, email and phone fields.
- Event selection using Picker.
- Online attendance using Toggle.
- Event update preference using Toggle.
- Submit button with disabled state.
- Inline validation feedback.
- Registration success screen.
- Registration summary.
- Register another participant option.

## SwiftUI Concepts Used

### @State
Stores registration information, validation messages
and success screen state.

### Form
Organizes input controls into a scrollable form.

### Section
Separates personal details, event preferences
and submission controls.

### TextField
Accepts participant information.

### Picker
Allows the user to select an event.

### Toggle
Controls attendance mode and update preferences.

### Button
Submits the registration and resets the form.

### Disabled State
Prevents submission when required fields are incomplete.

## Validation Rules
1. Name cannot be empty.
2. Email must have a valid basic email format.
3. Phone number must contain exactly 10 digits.
4. An event must be selected.

## Manual Test Cases
- Empty form and disabled submit button.
- Valid registration.
- Invalid email.
- Invalid phone number.
- Long participant name.
- Event selection.
- Toggle interaction.
- Success confirmation.
- Form reset.
- Small-screen layout.

## Deployment Target
iOS 17 or later.
