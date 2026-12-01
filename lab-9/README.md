# Lab 9 - Project Configuration Audit

## Objective
Understand iOS project configuration and safely
manage application metadata using Xcode.

## Settings Inspected

### General
- Display name
- Bundle identifier
- Marketing version
- Build number
- Deployment target
- Supported orientations
- Signing configuration

### Build Settings
- PRODUCT_BUNDLE_IDENTIFIER
- MARKETING_VERSION
- CURRENT_PROJECT_VERSION
- IPHONEOS_DEPLOYMENT_TARGET
- CODE_SIGN_STYLE
- DEVELOPMENT_TEAM
- TARGETED_DEVICE_FAMILY

### Info Settings
Reviewed application metadata and supported
interface orientations.

No sensitive permissions are required by this application.

## Feature Added
Created an About App screen that displays:
- Application name
- Version
- Build number
- Bundle identifier

The information is retrieved using Bundle.main.

## Configuration Levels

### Project Level
Contains shared configuration inherited by targets.

### Target Level
Contains settings for an individual application target.

### Build Configuration
Contains Debug and Release settings.

## Privacy and Security
- No unnecessary permissions requested.
- No certificates committed.
- No private keys committed.
- No secrets committed.

## Testing
- Verified application metadata.
- Opened Settings and About App screens.
- Checked supported orientations.
- Inspected signing configuration.

## Platform
iOS
