import QtQuick 2.15
import QtQuick.Controls 2.15
import QtGraphicalEffects 1.15
import QtQuick.Layouts 1.15
import "./basic"
import "./commonUI"
Popup{
    id:root
    clip:true
    closePolicy: Popup.NoAutoClose
    onAboutToShow:{
        showFlag=true
        showAnimation.start()
    }
    property bool showFlag: false
    background: Rectangle{
        anchors.fill: parent
        radius: 10
        color: "#1b1b23"
        border.width: 1
        border.color: "#75777f"
        //关闭
        Image {
            id:closeLoginPopImg
            source: "./imgs/window_close.png"
            width: 20
            height: width
            anchors.top: parent.top
            anchors.right: parent.right
            anchors.topMargin: 20
            anchors.rightMargin: 20
            layer.effect: ColorOverlay{
                source: closeLoginPopImg
                color: "white"
            }
            MouseArea{
                anchors.fill: parent
                hoverEnabled: true
                onEntered: {
                    closeLoginPopImg.layer.enabled=true
                    cursorShape=Qt.PointingHandCursor
                }
                onExited: {
                    closeLoginPopImg.layer.enabled=false
                    cursorShape=Qt.ArrowCursor
                }
                onClicked: {
                    root.close()
                }
            }
        }
        StackLayout{
            id:popStack
            anchors.fill: parent
            //扫码登录页
            Item{
                Text{
                    id:scanText
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.top: parent.top
                    anchors.topMargin: 80
                    width: contentWidth
                    height: contentHeight
                    text: "扫码登录"
                    font.bold: true
                    font.family: "microsoft yahei"
                    font.pointSize: 16
                    color: "white"
                }
                Image{
                    id:pic
                    source: "./imgs/code.png"
                    fillMode: Image.PreserveAspectFit
                    width: 160
                    height: 400
                    x: 140
                    y: 60
                    opacity: 0
                }
                Image{
                    id:qrcode
                    source: "./imgs/qrcode.png"
                    fillMode: Image.PreserveAspectFit
                    width: 240
                    height: width
                    x: 100
                    y: 147
                    Text{
                        id:tipText
                        anchors.horizontalCenter: parent.horizontalCenter
                        anchors.top: parent.bottom
                        anchors.topMargin: 20
                        width: parent.width
                        height: contentHeight
                        text: showTip
                        font.family: "microsoft yahei"
                        font.pointSize: 10
                        color: "lightgray"
                        textFormat: Text.RichText
                        visible: !showAnimation.running && !hiddenAnimation.running
                        wrapMode: Text.WrapAnywhere
                        horizontalAlignment: Text.AlignHCenter

                        property string showTip: "使用 <font color='white'><b>某易云音乐APP</b></font> 扫码登录"
                        property string hiddenTip: "使用 <font color='deepskyblue'>某易云音乐APP</font> 扫码登录"
                    }
                }
                MouseArea{
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.top: scanText.bottom
                    anchors.topMargin: 30
                    anchors.bottom: otherLoginText.top
                    anchors.bottomMargin: 50
                    width: 340
                    hoverEnabled: true
                    onEntered: {
                        if(!root.showFlag){
                            showAnimation.start()
                            tipText.text=tipText.hiddenTip
                            root.showFlag=!root.showFlag
                        }
                    }
                    onExited: {
                        hiddenAnimation.start()
                        tipText.text=tipText.showTip
                        root.showFlag=!root.showFlag
                    }
                }

                ParallelAnimation{
                    id:showAnimation
                    NumberAnimation{
                        target: qrcode
                        property: "width"
                        from: 240
                        to: 160
                        duration: 300
                    }
                    NumberAnimation{
                        target: qrcode
                        property: "x"
                        from:100
                        to:230
                        duration: 300
                    }
                    NumberAnimation{
                        target: pic
                        property: "opacity"
                        from:0
                        to:1
                        duration: 300
                    }
                    NumberAnimation{
                        target: pic
                        property: "x"
                        from:140
                        to:50
                        duration: 300
                    }
                }
                ParallelAnimation{
                    id:hiddenAnimation
                    NumberAnimation{
                        target: qrcode
                        property: "width"
                        from: 160
                        to: 240
                        duration: 300
                    }
                    NumberAnimation{
                        target: qrcode
                        property: "x"
                        from:230
                        to:100
                        duration: 300
                    }
                    NumberAnimation{
                        target: pic
                        property: "opacity"
                        from:1
                        to:0
                        duration: 300
                    }
                    NumberAnimation{
                        target: pic
                        property: "x"
                        from:50
                        to:140
                        duration: 300
                    }
                }

                Text{
                    id:otherLoginText
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.bottom: parent.bottom
                    anchors.bottomMargin: 40
                    width: contentWidth
                    height: contentHeight
                    text: "其他方式登录 >"
                    font.family: "microsoft yahei"
                    font.pointSize: 13
                    color: "#ddd"
                    layer.effect: ColorOverlay{
                        source: otherLoginText
                        color: "white"
                    }
                    MouseArea{
                        anchors.fill: parent
                        hoverEnabled: true
                        onEntered: {
                            otherLoginText.layer.enabled=true
                            cursorShape=Qt.PointingHandCursor
                        }
                        onExited: {
                            otherLoginText.layer.enabled=false
                            cursorShape=Qt.ArrowCursor
                        }
                        onClicked: {
                            popStack.currentIndex=1
                        }
                    }
                }
            }
            //其他登录页
            Item{
                Image{
                    id:qrcodelefttop
                    source: "./imgs/qrcode.png"
                    fillMode: Image.PreserveAspectFit
                    width: 80
                    height: width
                    x: 8
                    y: 8
                    Canvas{
                        id:canvas
                        anchors.fill: parent
                        onPaint: {
                            var ctx=canvas.getContext("2d")
                            ctx.beginPath()
                            ctx.moveTo(80,0)
                            ctx.lineTo(0,80)
                            ctx.lineTo(80,80)
                            ctx.lineTo(80,0)
                            ctx.fillStyle="#1b1b23"
                            ctx.fill()
                        }
                    }
                    MouseArea{
                        anchors.fill: parent
                        hoverEnabled: true
                        onEntered: {
                            cursorShape=Qt.PointingHandCursor
                        }
                        onExited: {
                            cursorShape=Qt.ArrowCursor
                        }
                        onClicked: {
                            popStack.currentIndex=0
                            showFlag=true
                            showAnimation.start()
                        }
                    }
                }
                Row{
                    id:titleRow
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.top: parent.top
                    anchors.topMargin: 80
                    spacing: 10
                    Rectangle{
                        anchors.verticalCenter: parent.verticalCenter
                        color: "white"
                        width: 30
                        height: width
                        radius: width/2
                        Image{
                            id:logoImg
                            anchors.centerIn: parent
                            width: 40
                            height: width
                            source: "./imgs/wangyiyun-copy.png"
                        }
                    }
                    Text{
                        anchors.verticalCenter: parent.verticalCenter
                        font.pointSize: 16
                        font.family: "microsoft yahei"
                        font.bold: true
                        text: "某易云音乐"
                        color: "white"
                    }
                }
                Column{
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.top: titleRow.bottom
                    anchors.topMargin: 40
                    spacing: 20
                    TextField{
                        id:phoneNumberField
                        width: 340
                        height: 40
                        font.pixelSize: height/2
                        anchors.horizontalCenter: parent.horizontalCenter
                        font.family: "microsoft yahei"
                        color: Basic.fieldTextColor
                        placeholderText: "请输入手机号"
                        placeholderTextColor: Basic.placeholderTextColor
                        verticalAlignment: Text.AlignVCenter
                        leftPadding: 80
                        selectByMouse:true
                        selectionColor: "deepskyblue"
                        selectedTextColor: "white"
                        background: Rectangle{
                            anchors.fill: parent
                            radius: height/2
                            color: Basic.fieldBgColor
                            border.width: 1
                            border.color: phoneNumberField.focus ? Basic.fieldBgColor:Basic.fieldBgBoardColor
                            Image{
                                id:clearPhoneNumberImg
                                anchors.verticalCenter: parent.verticalCenter
                                anchors.right: parent.right
                                anchors.rightMargin: 10
                                source: "./imgs/clearBox.png"
                                width: 20
                                height: width
                                visible: phoneNumberField.text!=""
                                MouseArea{
                                    anchors.fill: parent
                                    hoverEnabled: true
                                    layer.effect: ColorOverlay{
                                        source: clearPhoneNumberImg
                                        color: "white"
                                    }
                                    onEntered: {
                                        clearPhoneNumberImg.layer.enabled=true
                                        cursorShape=Qt.PointingHandCursor
                                    }
                                    onExited: {
                                        clearPhoneNumberImg.layer.enabled=false
                                        cursorShape=Qt.ArrowCursor
                                    }
                                    onClicked: {
                                        phoneNumberField.text=""
                                    }
                                }
                            }
                        }
                        Item{
                            id:countryNumerItem
                            anchors.top: parent.top
                            anchors.left: parent.left
                            anchors.bottom: parent.bottom
                            width: phoneNumberField.leftPadding
                            Row{
                                anchors.centerIn: parent
                                spacing: 10
                                Text{
                                    id:countryNumberText
                                    anchors.verticalCenter: parent.verticalCenter
                                    color: "white"
                                    text: "+86"
                                    font.pixelSize: 20
                                    font.family: "microsoft yahei"
                                    MouseArea{
                                        anchors.fill: parent
                                        hoverEnabled: true
                                        onEntered: {
                                            cursorShape=Qt.PointingHandCursor
                                        }
                                        onExited: {
                                            cursorShape=Qt.ArrowCursor
                                        }
                                        onClicked: {
                                            countryNumberPop.open()
                                        }
                                    }
                                }
                                Text{
                                    anchors.verticalCenter: parent.verticalCenter
                                    color: "white"
                                    text: "|"
                                    font.pixelSize: 20
                                    font.family: "microsoft yahei"
                                }
                            }
                            Popup{
                                id:countryNumberPop
                                width: phoneNumberField.width
                                height: 280
                                y:phoneNumberField.height+5
                                background: Rectangle{
                                    anchors.fill: parent
                                    radius: 10
                                    color: "#2d2d37"
                                    clip: true
                                    ListModel{
                                        id:phoneNumberModel
                                        ListElement{country:"中国";number:"+86"}
                                        ListElement{country:"美国";number:"+1"}
                                        ListElement{country:"埃及";number:"+20"}
                                        ListElement{country:"希腊";number:"+30"}
                                        ListElement{country:"荷兰";number:"+31"}
                                        ListElement{country:"法国";number:"+33"}
                                        ListElement{country:"西班牙";number:"+34"}
                                        ListElement{country:"瑞士";number:"+41"}
                                        ListElement{country:"英国";number:"+44"}
                                        ListElement{country:"挪威";number:"+47"}
                                        ListElement{country:"秘鲁";number:"+51"}
                                        ListElement{country:"墨西哥";number:"+52"}
                                        ListElement{country:"古巴";number:"+53"}
                                    }
                                    ListView{
                                        id:phoneNumberList
                                        anchors.fill: parent
                                        clip: true
                                        spacing: 5
                                        model:phoneNumberModel
                                        ScrollBar.vertical: ScrollBar{
                                            anchors.right: parent.right
                                            width: 12
                                            contentItem: Rectangle{
                                                visible: parent.active
                                                implicitWidth: 12
                                                radius: width/2
                                                color: "#42424b"
                                            }
                                        }
                                        delegate: Item{
                                            width: phoneNumberList.width
                                            height: 40
                                            Rectangle{
                                                id:phoneNumberBgRect
                                                anchors.fill: parent
                                                radius: 10
                                                color: "white"
                                                opacity: 0.2
                                                visible: false
                                            }
                                            Text {
                                                id: phoneNumberCountryText
                                                text: country
                                                font.family: "microsoft yahei"
                                                font.pointSize: 10
                                                color: "#ddd"
                                                anchors.verticalCenter: parent.verticalCenter
                                                horizontalAlignment: Text.AlignHCenter
                                                height: contentHeight
                                                width: height*2
                                                anchors.left: parent.left
                                                anchors.leftMargin: 15
                                            }
                                            Text{
                                                anchors.verticalCenter: parent.verticalCenter
                                                text: number
                                                font.family: "microsoft yahei"
                                                font.pointSize: 10
                                                color: "#ddd"
                                                anchors.right: parent.right
                                                anchors.rightMargin: 15
                                            }
                                            MouseArea{
                                                anchors.fill: parent
                                                hoverEnabled: true
                                                onEntered: {
                                                    phoneNumberBgRect.visible=true
                                                    cursorShape=Qt.PointingHandCursor
                                                }
                                                onExited: {
                                                    phoneNumberBgRect.visible=false
                                                    cursorShape=Qt.ArrowCursor
                                                }
                                                onClicked: {
                                                    countryNumberText.text=number
                                                    countryNumberPop.close()
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                    TextField{
                        id:passwordField
                        width: 340
                        height: 40
                        font.pixelSize: height/2
                        anchors.horizontalCenter: parent.horizontalCenter
                        font.family: "microsoft yahei"
                        color: Basic.fieldTextColor
                        placeholderText: "请输入密码"
                        placeholderTextColor: Basic.placeholderTextColor
                        verticalAlignment: Text.AlignVCenter
                        selectByMouse:true
                        selectionColor: "deepskyblue"
                        selectedTextColor: "white"
                        echoMode:seePwdImg.see ? TextInput.Normal:TextInput.Password
                        background: Rectangle{
                            anchors.fill: parent
                            radius: height/2
                            color: Basic.fieldBgColor
                            border.width: 1
                            border.color: passwordField.focus ? Basic.fieldBgColor:Basic.fieldBgBoardColor

                            Row{
                                anchors.right: parent.right
                                anchors.verticalCenter: parent.verticalCenter
                                anchors.rightMargin: 10
                                spacing: 8
                                Image{
                                    id:clearPwdImg
                                    anchors.verticalCenter: parent.verticalCenter
                                    source: "./imgs/clearBox.png"
                                    width: 20
                                    height: width
                                    visible: passwordField.text!=""
                                    MouseArea{
                                        anchors.fill: parent
                                        hoverEnabled: true
                                        layer.effect: ColorOverlay{
                                            source: clearPwdImg
                                            color: "white"
                                        }
                                        onEntered: {
                                            clearPwdImg.layer.enabled=true
                                            cursorShape=Qt.PointingHandCursor
                                        }
                                        onExited: {
                                            clearPwdImg.layer.enabled=false
                                            cursorShape=Qt.ArrowCursor
                                        }
                                        onClicked: {
                                            passwordField.text=""
                                        }
                                    }
                                }
                                Image{
                                    id:seePwdImg
                                    anchors.verticalCenter: parent.verticalCenter
                                    source: see ? "./imgs/eye-fill.png":"./imgs/eye-close-fill.png"
                                    width: 24
                                    height: width
                                    property bool see: false
                                    MouseArea{
                                        anchors.fill: parent
                                        hoverEnabled: true
                                        layer.effect: ColorOverlay{
                                            source: seePwdImg
                                            color: "white"
                                        }
                                        onEntered: {
                                            seePwdImg.layer.enabled=true
                                            cursorShape=Qt.PointingHandCursor
                                        }
                                        onExited: {
                                            seePwdImg.layer.enabled=false
                                            cursorShape=Qt.ArrowCursor
                                        }
                                        onClicked: {
                                            seePwdImg.see=!seePwdImg.see
                                        }
                                    }
                                }
                            }
                        }
                    }
                    Item{
                        id:loginItems
                        height: 30
                        anchors.left: passwordField.left
                        anchors.right: passwordField.right
                        MyCheckBox{
                            id:checkBox
                            anchors.left: parent.left
                            anchors.verticalCenter: parent.verticalCenter
                        }
                        Text{
                            id:checkCodeText
                            anchors.right: parent.right
                            anchors.verticalCenter: parent.verticalCenter
                            text: "验证码登录"
                            font.pixelSize: 16
                            font.family: "microsoft yahei"
                            color: "gray"
                            height: contentHeight
                            width: contentWidth
                            layer.effect: ColorOverlay{
                                source: checkCodeText
                                color: "white"
                            }
                            MouseArea{
                                anchors.fill: parent
                                hoverEnabled: true
                                onEntered: {
                                    checkCodeText.layer.enabled=true
                                    cursorShape=Qt.PointingHandCursor
                                }
                                onExited: {
                                    checkCodeText.layer.enabled=false
                                    cursorShape=Qt.ArrowCursor
                                }
                                onClicked: {
                                    passwordField.visible=!passwordField.visible
                                    lineText.visible=passwordField.visible
                                    forgetPwdText.visible=passwordField.visible
                                    if(passwordField.visible){
                                        checkCodeText.text="验证码登录"
                                    }else{
                                        checkCodeText.text="密码登录"
                                    }
                                }
                            }
                        }
                        Text{
                            id:lineText
                            anchors.right: checkCodeText.left
                            anchors.verticalCenter: parent.verticalCenter
                            text: " | "
                            font.pixelSize: 18
                            font.family: "microsoft yahei"
                            color: "gray"
                            height: contentHeight
                            width: contentWidth
                        }
                        Text{
                            id:forgetPwdText
                            anchors.right: lineText.left
                            anchors.verticalCenter: parent.verticalCenter
                            text: "忘记密码"
                            font.pixelSize: 16
                            font.family: "microsoft yahei"
                            color: "gray"
                            height: contentHeight
                            width: contentWidth
                            layer.effect: ColorOverlay{
                                source: forgetPwdText
                                color: "white"
                            }
                            MouseArea{
                                anchors.fill: parent
                                hoverEnabled: true
                                onEntered: {
                                    forgetPwdText.layer.enabled=true
                                    cursorShape=Qt.PointingHandCursor
                                }
                                onExited: {
                                    forgetPwdText.layer.enabled=false
                                    cursorShape=Qt.ArrowCursor
                                }
                                onClicked: {

                                }
                            }
                        }
                    }
                    Rectangle{
                        id:loginBtn
                        height: 50
                        width: phoneNumberField.width
                        anchors.horizontalCenter: parent.horizontalCenter
                        radius: height/2
                        gradient: Gradient{
                            orientation: Gradient.Horizontal
                            GradientStop{color:"#e93b63";position: 0}
                            GradientStop{color:"#e84f50";position: 1}
                        }
                        Text{
                            text:"登录"
                            font.family: "microsoft yahei"
                            font.pixelSize: 20
                            anchors.centerIn: parent
                            width: contentWidth
                            height: contentHeight
                            color: "white"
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
                            onClicked: {}
                        }
                    }
                }
                Item{
                    anchors.bottom: allowItem.top
                    anchors.horizontalCenter: parent.horizontalCenter
                    height: 40
                    anchors.bottomMargin: 30
                    width: height*4+20*3
                    RowLayout{
                        anchors.fill: parent
                        spacing: 20
                        Repeater{
                            model:[
                                "qrc:/imgs/wx.png",
                                "qrc:/imgs/qq.png",
                                "qrc:/imgs/wb.png",
                                "qrc:/imgs/wy.png"
                            ]
                            Image{
                                id:img
                                Layout.fillHeight: true
                                Layout.preferredWidth: height
                                source: modelData
                                mipmap: true
                                layer.effect: ColorOverlay{
                                    source: img
                                    color: {
                                        switch(index){
                                        case 0:return "limegreen";
                                        case 1:return "deepskyblue";
                                        case 2:return "red";
                                        case 3:return "tomato";
                                        }
                                    }
                                }
                                MouseArea{
                                    anchors.fill: parent
                                    hoverEnabled: true
                                    onEntered: {
                                        img.layer.enabled=true
                                        cursorShape=Qt.PointingHandCursor
                                    }
                                    onExited: {
                                        img.layer.enabled=false
                                        cursorShape=Qt.ArrowCursor
                                    }
                                }
                            }
                        }
                    }
                }
                Item{
                    id:allowItem
                    anchors.bottom: parent.bottom
                    anchors.bottomMargin: 50
                    anchors.left: parent.left
                    anchors.leftMargin: 50
                    anchors.right: parent.right
                    MyCheckBox{
                        id:allowBox
                        name: "同意"
                        anchors.verticalCenter: parent.verticalCenter
                        anchors.left: parent.left
                        isRadius: true
                        width: 60
                    }
                    Row{
                        anchors.verticalCenter: parent.verticalCenter
                        anchors.left: allowBox.right
                        Text{
                            id:txt1
                            text: "《服务条款》"
                            font.family: "microsoft yahei"
                            font.pixelSize: 14
                            anchors.verticalCenter: parent.verticalCenter
                            width: contentWidth
                            height: contentHeight
                            color: "#3978DD"
                            layer.effect: ColorOverlay{
                                source: txt1
                                color: "#76A9FC"
                            }
                            MouseArea{
                                anchors.fill: parent
                                hoverEnabled: true
                                onEntered: {
                                    txt1.layer.enabled=true
                                    cursorShape=Qt.PointingHandCursor
                                }
                                onExited: {
                                    txt1.layer.enabled=false
                                    cursorShape=Qt.ArrowCursor
                                }
                            }
                        }
                        Text{
                            id:txt2
                            text: "《隐私政策》"
                            font.family: "microsoft yahei"
                            font.pixelSize: 14
                            width: contentWidth
                            height: contentHeight
                            anchors.verticalCenter: parent.verticalCenter
                            color: "#3978DD"
                            layer.effect: ColorOverlay{
                                source: txt2
                                color: "#76A9FC"
                            }
                            MouseArea{
                                anchors.fill: parent
                                hoverEnabled: true
                                onEntered: {
                                    txt2.layer.enabled=true
                                    cursorShape=Qt.PointingHandCursor
                                }
                                onExited: {
                                    txt2.layer.enabled=false
                                    cursorShape=Qt.ArrowCursor
                                }
                            }
                        }
                        Text{
                            id:txt3
                            text: "《儿童隐私政策》"
                            font.family: "microsoft yahei"
                            font.pixelSize: 14
                            width: contentWidth
                            height: contentHeight
                            anchors.verticalCenter: parent.verticalCenter
                            color: "#3978DD"
                            layer.effect: ColorOverlay{
                                source: txt3
                                color: "#76A9FC"
                            }
                            MouseArea{
                                anchors.fill: parent
                                hoverEnabled: true
                                onEntered: {
                                    txt3.layer.enabled=true
                                    cursorShape=Qt.PointingHandCursor
                                }
                                onExited: {
                                    txt3.layer.enabled=false
                                    cursorShape=Qt.ArrowCursor
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
