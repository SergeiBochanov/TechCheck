#pragma once

#include <QObject>
#include <QCamera>
#include <QCameraImageCapture>

class CameraHandler : public QObject {
    Q_OBJECT
    Q_PROPERTY(QCamera* camera READ camera CONSTANT)

public:
    explicit CameraHandler(QObject *parent = nullptr);
    ~CameraHandler();

    QCamera* camera() const;

    Q_INVOKABLE void startCamera();
    Q_INVOKABLE void stopCamera();
    Q_INVOKABLE void captureImage();

signals:
    void imageCaptured(const QString &path);

private:
    QCamera *m_camera = nullptr;
    QCameraImageCapture *m_imageCapture = nullptr;
};
