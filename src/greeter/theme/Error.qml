import QtQuick 2.15
import QtQuick.Window 2.15

Window {
    id: rootWindow
    visible: true
    // Explicitly forces fullscreen
    visibility: Window.FullScreen
    // Removes the window title bar and decorations for a true fullscreen look
    flags: Qt.Window | Qt.FramelessWindowHint

    // Background Container
    Rectangle {
        id: background
        anchors.fill: parent
        color: "#1e1e2e" // Catppuccin Mocha Crust style background

        // Add your SDDM theme elements here
        Text {
            anchors.centerIn: parent
            text: "Welcome to SDDM"
            color: "white"
            font.pixelSize: 36
        }
    }
}
