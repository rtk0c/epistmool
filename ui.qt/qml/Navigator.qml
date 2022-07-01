import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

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
