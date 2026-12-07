#include "CalculatorBackend.h"

CalculatorBackend::CalculatorBackend(QObject *parent)
    : QObject(parent)
{
}

QString CalculatorBackend::currentInput() const
{
    return m_currentInput;
}

int CalculatorBackend::buttonClicks() const
{
    return m_buttonClicks;
}

QString CalculatorBackend::lastNumber() const
{
    return m_lastNumber;
}

void CalculatorBackend::appendNumber(const QString &number)
{
    m_lastNumber = number;
    emit lastNumberChanged();

    if (m_currentInput == "0") {
        m_currentInput = number;
    } else {
        m_currentInput += number;
    }

    emit currentInputChanged();

    m_buttonClicks++;
    emit buttonClicksChanged();
}

void CalculatorBackend::clearDisplay()
{
    m_currentInput = "0";
    m_buttonClicks = 0;
    m_lastNumber = "None";

    emit currentInputChanged();
    emit buttonClicksChanged();
    emit lastNumberChanged();
}

void CalculatorBackend::resetButtonClicks()
{
    m_buttonClicks = 0;
    emit buttonClicksChanged();
}
