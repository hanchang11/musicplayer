import QtQuick 2.15

Rectangle{
    id:loginBtn
    height: 50
    width: 200
    radius: height/2
    property string name: "name"
    property int textSize: 20
    property bool textBold: false
    property url imgUrl: ""
    signal clicked()
    gradient: Gradient{
        orientation: Gradient.Horizontal
        GradientStop{color:"#e93b63";position: 0}
        GradientStop{color:"#e84f50";position: 1}
    }
    Item{
        anchors.centerIn: parent
        width: img.width+label.width
        Image{
            id:img
            anchors.left: parent.left
            anchors.verticalCenter: parent.verticalCenter
            source: loginBtn.imgUrl
            width: source=="" ? 0 : loginBtn.height*0.7
            height: width
        }
        Text{
            id:label
            text:loginBtn.name
            font.family: "microsoft yahei"
            font.pixelSize: loginBtn.textSize
            font.bold: loginBtn.textBold
            anchors.right: parent.right
            anchors.verticalCenter: parent.verticalCenter
            width: contentWidth
            height: contentHeight
            color: "white"
        }
    }
    MouseArea{
        anchors.fill: parent
        hoverEnabled: true
        onEntered: {
            loginBtn.opacity=0.9
            cursorShape=Qt.PointingHandCursor
        }
        onExited: {
            loginBtn.opacity=1
            cursorShape=Qt.ArrowCursor
        }
        onClicked: {
            loginBtn.clicked()
        }
    }
}
