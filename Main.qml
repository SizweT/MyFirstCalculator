import QtQuick
import QtQuick.Controls
import QtQuick.Controls.Basic
import QtQuick.Layouts

ApplicationWindow {
    id: window

    width: 450
    height: 550
    visible: true
    title: "My First Calculator"
    color: "#202129"

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 15

        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 100

            color: "#303134"
            radius: 12

            Text {
                id: display

                anchors.fill: parent
                anchors.margins: 15

                text: "0"
                color: "white"

                font.pixelSize: 32

                horizontalAlignment: Text.AlignRight
                verticalAlignment: Text.AlignVCenter
            }
        }

        GridLayout {
            columns: 2
            Layout.fillWidth: true
            Layout.fillHeight: true

            rowSpacing: 12
            columnSpacing: 12

            Button {
                text: "5"
                Layout.fillWidth: true
                Layout.fillHeight: true
                onClicked: {
                    display.text = display.text === "0"
                        ? "5" : display.text + "5"
                }
            }
            Button {
                text: "7"
                Layout.fillWidth: true
                Layout.fillHeight: true
                onClicked: {
                    display.text = display.text === "0"
                        ? "7" : display.text + "7"
                }
            }

            Button {
                text: "8"
                Layout.fillWidth: true
                Layout.fillHeight: true
                onClicked: {
                    display.text = display.text === "0"
                        ? "8" : display.text + "8"
                }
            }

            Button {
                text: "9"
                Layout.fillWidth: true
                Layout.fillHeight: true
                onClicked: {
                    display.text = display.text === "0"
                        ? "9" : display.text + "9"
                }
            }

            Button {
                text: "Clear"
                Layout.fillWidth: true
                Layout.fillHeight: true
                onClicked: {
                    display.text = "0"
                }
            }
        }
    }
}