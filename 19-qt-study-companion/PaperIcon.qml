import QtQuick

Canvas {
    id: icon
    property string name: ""
    property color color: Theme.ink
    implicitWidth: Theme.iconSize
    implicitHeight: Theme.iconSize
    Accessible.ignored: true
    onNameChanged: requestPaint()
    onColorChanged: requestPaint()
    onPaint: {
        const pen = getContext("2d")
        pen.reset()
        pen.scale(width / 16, height / 16)
        pen.strokeStyle = color
        pen.lineWidth = 1.5
        pen.lineCap = "round"
        pen.lineJoin = "round"
        function line(points) {
            pen.moveTo(points[0], points[1])
            for (let index = 2; index < points.length; index += 2)
                pen.lineTo(points[index], points[index + 1])
        }
        pen.beginPath()
        switch (name) {
        case "add": line([8, 3, 8, 13]); line([3, 8, 13, 8]); break
        case "remove": line([4, 4, 12, 12]); line([12, 4, 4, 12]); break
        case "menu": line([3, 4, 13, 4]); line([3, 8, 13, 8]); line([3, 12, 13, 12]); break
        case "file": line([4, 2, 9, 2, 12, 5, 12, 14, 4, 14, 4, 2]); line([9, 2, 9, 5, 12, 5]); break
        case "folder": line([2, 4, 6, 4, 8, 6, 14, 6, 14, 12, 2, 12, 2, 4]); break
        case "down": line([4, 6, 8, 10, 12, 6]); break
        case "right": line([6, 4, 10, 8, 6, 12]); break
        case "done": line([3, 8, 6.5, 11.5, 13, 4.5]); break
        case "pending": line([8, 2, 14, 8, 8, 14, 2, 8, 8, 2]); break
        case "error":
            pen.arc(8, 8, 6, 0, 2 * Math.PI)
            line([8, 5, 8, 8]); line([8, 11, 8.01, 11]); break
        case "busy":
            pen.arc(8, 8, 6, 0, 2 * Math.PI)
            line([8, 4.5, 8, 8, 10.5, 9.5]); break
        case "quiet": line([3, 6, 6, 6, 9, 3, 9, 13, 6, 10, 3, 10, 3, 6]); line([11, 6, 14, 10]); line([14, 6, 11, 10]); break
        case "canceled": line([4, 8, 12, 8]); break
        default: pen.arc(8, 8, 2.5, 0, 2 * Math.PI); break
        }
        pen.stroke()
    }
}
