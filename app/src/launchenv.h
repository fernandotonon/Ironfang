// Ironfang: The Broken Crown - MIT License
#pragma once

#include <QObject>
#include <QtGlobal>
#include <QtQml/qqmlregistration.h>

/// Reads process environment variables for the language service.
/// QtMesh Games sets QTMESH_LANG on a native launch. The web shell copies the
/// launcher's qtmesh_lang query parameter into the same variable before startup.
class LaunchEnv : public QObject
{
    Q_OBJECT
    QML_ELEMENT
    QML_SINGLETON

public:
    explicit LaunchEnv(QObject *parent = nullptr) : QObject(parent) {}

    Q_INVOKABLE QString get(const QString &name) const
    {
        return qEnvironmentVariable(name.toUtf8().constData());
    }
};
