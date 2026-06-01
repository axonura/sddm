import QtQuick 2.0

FocusScope {
    id: container

    width: 150; height: 185
    clip: true

    property alias name: name.text
    property alias icon: icon.source
    property alias password: password.text
    property bool showPassword: true
    property bool hasFingerprint: false

    signal login()
    signal fingerprintLogin()

    states: [
        State {
            name: ""
            PropertyChanges { target: container; height: 185 }
        },
        State {
            name: "active"
            PropertyChanges { target: container; height: 225 }
        }
    ]

    transitions: Transition {
        NumberAnimation { property: "height"; duration: 100 }
    }

    Rectangle {
        id: shadow
        anchors.fill: parent
        color: "#55000000"
    }

    Rectangle {
        id: canvas
        anchors.fill: shadow
        anchors.margins: 2
        color: "white"
    }

    MouseArea {
        id: mouseArea
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
    }

    Column {
        id: column
        anchors.fill: canvas
        anchors.margins: 5
        spacing: 5

        clip: true

        Image {
            id: icon
            width: parent.width; height: 150
            clip: true
            smooth: true
            fillMode: Image.PreserveAspectCrop
        }

        Text {
            id: name
            height: 20
            anchors { left: parent.left; right: parent.right }
            color: "#666666"
            elide: Text.ElideRight
            font { bold: true; capitalization: Font.AllUppercase }
            horizontalAlignment: Text.AlignHCenter
        }

        PasswordBox {
            id: password
            width: parent.width; height: showPassword ? 30 : 0
            font.pixelSize: 14

            focus: true
            visible: showPassword

            Keys.onPressed: function (event) {
                if (event.key === Qt.Key_Return || event.key === Qt.Key_Enter) {
                    container.login();
                    event.accepted = true
                }
            }
        }

        Text {
            id: pressToLogin
            height: 30
            font.pixelSize: 14
            anchors { left: parent.left; right: parent.right }
            color: "#666666"
            elide: Text.ElideRight
            font { bold: true; capitalization: Font.AllUppercase }
            horizontalAlignment: Text.AlignHCenter
            text: qsTr("Press to login")
            visible: !hasFingerprint
        }

        Image {
            id: fingerprintIcon
            width: parent.width; height: 30
            fillMode: Image.PreserveAspectFit
            smooth: true
            visible: hasFingerprint
            source: "qrc:///theme/fingerprint.png"

            MouseArea {
                anchors.fill: parent
                onClicked: {
                    container.fingerprintLogin();
                }
            }
        }
    }
}
