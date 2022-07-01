import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Item {
    ColumnLayout {
        spacing: 0

        Button {
            contentItem: Label {
                text: qsTr("Settings")
                anchors.verticalCenter: parent.verticalCenter
            }

            Layout.fillWidth: true
        }

        Button {
            contentItem: Label {
                text: qsTr("Keyword")
                anchors.verticalCenter: parent.verticalCenter
            }

            Layout.fillWidth: true
        }

        Button {
            contentItem: Label {
                text: qsTr("Knowledge Fragments")
                anchors.verticalCenter: parent.verticalCenter
            }

            Layout.fillWidth: true
        }
    }
}
