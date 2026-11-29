import QtQuick 2.0;
import calamares.slideshow 1.0;
Presentation {
    id: presentation
    Slide { Image { source: "logo.png"; anchors.centerIn: parent; width: 200; height: 200; fillMode: Image.PreserveAspectFit } }
}
