#include "camerahandler.h"
#include <QCameraInfo>
#include <QDateTime>
#include <QDir>
#include <QStandardPaths>

CameraHandler::CameraHandler(QObject *parent) : QObject(parent)
{
    QList<QCameraInfo> cameras = QCameraInfo::availableCameras();
    if (cameras.isEmpty()) return;

    m_camera = new QCamera(cameras.first(), this);
    m_imageCapture = new QCameraImageCapture(m_camera, this);
    m_imageCapture->setCaptureDestination(QCameraImageCapture::CaptureToFile);

    connect(m_imageCapture, &QCameraImageCapture::imageSaved,
            this, [=](int, const QString &path) {
        emit imageCaptured(path);
    });
}

CameraHandler::~CameraHandler() {
    stopCamera();
    delete m_imageCapture;
    delete m_camera;
}

QCamera* CameraHandler::camera() const {
    return m_camera;
}

void CameraHandler::startCamera() {
    if (m_camera) m_camera->start();
}

void CameraHandler::stopCamera() {
    if (m_camera) m_camera->stop();
}

void CameraHandler::captureImage() {
    if (!m_imageCapture || !m_imageCapture->isReadyForCapture()) return;

    QString path = QStandardPaths::writableLocation(QStandardPaths::PicturesLocation)
                 + "/photo_" + QDateTime::currentDateTime().toString("yyyyMMdd_hhmmss") + ".jpg";

    m_imageCapture->capture(path);
}
