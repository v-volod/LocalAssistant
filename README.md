# LocalAssistant

## Summary

LocalAssistant is a simple native macOS application designed to explore and evaluate the capabilities of running language models locally on Apple Silicon using the MLX framework. The app provides a chat interface for users to interact with different models, load them, and generate responses directly on their device.

The user interface is built with SwiftUI and leverages a local `LMKit` Swift package to manage model loading and conversation sessions.

## Requirements

- **Xcode:** 26.3 or newer
- **macOS:** 26.3 or newer

## How to Build and Run

1.  Clone the repository to your local machine.
2.  Open the `LocalAssistant.xcodeproj` file in Xcode.
3.  In the project navigator, select the `LocalAssistant` project.
4.  Go to the `Signing & Capabilities` tab for the `LocalAssistant` target.
5.  Select your development team from the 'Team' dropdown menu.
6.  Press the **Run** button (or `Cmd+R`) to build and run the application.
