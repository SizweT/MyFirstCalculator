#ifndef CALCULATORBACKEND_H
#define CALCULATORBACKEND_H

#include <QObject>
#include <QString>
#include <QtQml/qqmlregistration.h>

class CalculatorBackend : public QObject
{
    Q_OBJECT
    QML_ELEMENT

    Q_PROPERTY(QString currentInput
                   READ currentInput
                       NOTIFY currentInputChanged)

    Q_PROPERTY(int buttonClicks
                   READ buttonClicks
                       NOTIFY buttonClicksChanged)

    Q_PROPERTY(QString lastNumber
                   READ lastNumber
                       NOTIFY lastNumberChanged)

public:
    explicit CalculatorBackend(QObject *parent = nullptr);

    QString currentInput() const;
    int buttonClicks() const;
    QString lastNumber() const;

    Q_INVOKABLE void appendNumber(const QString &number);
    Q_INVOKABLE void clearDisplay();
    Q_INVOKABLE void resetButtonClicks();

signals:
    void currentInputChanged();
    void buttonClicksChanged();
    void lastNumberChanged();

private:
    QString m_currentInput = "0";
    int m_buttonClicks = 0;
    QString m_lastNumber = "None";
};

#endif // CALCULATORBACKEND_H
