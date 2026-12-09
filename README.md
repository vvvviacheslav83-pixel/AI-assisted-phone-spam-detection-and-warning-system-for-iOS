# AI Call Shield

AI-assisted phone spam detection and warning system for iOS.

## Project status

Development prototype. The source code and architecture are being prepared. The project has not yet been compiled or tested on a physical iPhone.

## Main goals

- Detect suspicious patterns in phone activity.
- Explain risk assessments.
- Reduce false-positive warnings.
- Maintain trusted and suspicious number lists.
- Provide warning notifications.
- Keep automatic blocking disabled.

## Configuration

- Sensitivity: Balanced
- Reaction: Warning
- Automatic blocking: Disabled

## Architecture

- SwiftUI application
- Risk Core
- Unified Event Processor
- Local Storage
- Feedback Engine
- Call Directory Extension
- XCTest

## iOS limitations

Ordinary third-party iOS applications do not have unrestricted access to the complete phone call history or universal real-time monitoring of every incoming call.

Call Directory Extension supports identification and blocking through Apple's supported interfaces and prepared number lists. This project does not claim universal call monitoring.

## Build

The project is intended to use XcodeGen and GitHub Actions. Build instructions will be added after the project configuration is verified.

## Privacy

Never commit real phone numbers, personal call records, passwords, Apple certificates, private keys, or provisioning profiles.

## License

No license has been selected yet. All rights are reserved unless a license is explicitly added.
