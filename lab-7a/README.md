# Lab 7A — UIKit Profile Form

## Objective

Build a profile form using UIKit with Auto Layout, input validation, keyboard handling and accessibility support.

## Components Used

- UIView
- UIViewController
- UILabel
- UITextField
- UIButton
- UIStackView
- UIPickerView
- UIAlertController
- NSLayoutConstraint

## Features

1. Profile form with name, email and course.
2. Responsive layout using Auto Layout.
3. Course selection using UIPickerView.
4. Required-field validation.
5. Email format validation.
6. Inline error messages.
7. Successful submission alert.
8. Appropriate keyboard types and text content types.
9. Keyboard dismissal when tapping outside the fields.
10. Accessibility labels and Dynamic Type support for important labels.

## Validation Test Cases

1. Valid profile.
2. Empty name.
3. Invalid email.
4. Empty course.
5. Whitespace-only name.
6. Invalid email domain.

## Running Validation Tests

```bash
swiftc -swift-version 6 ProfileForm/ProfileValidator.swift Tests/main.swift -o ProfileTests
./ProfileTests
```

## Simulator Testing

Tested/planned for:
- iPhone 16 Pro
- iPhone 16 Pro Max

Both should be tested in portrait orientation.

## Screenshots

Add actual screenshots from Xcode showing:
- Empty profile form.
- Validation error.
- Successful profile submission.
- Form on two simulator sizes.

## Platform Note

The validation logic can be compiled and tested in GitHub Codespaces.

UIKit requires macOS and Xcode to build and run the complete iOS application.

## Conclusion

This lab demonstrates UIKit development, Auto Layout, input validation, keyboard management, accessibility and responsive interface design.
