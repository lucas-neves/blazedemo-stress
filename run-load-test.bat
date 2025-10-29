@echo off
setlocal

set JMETER_HOME=%JMETER_HOME%
set TEST_PLAN=blazedemo-stress-test.jmx
set PROPS_FILE=load-test.properties
set REPORT_DIR=reports\load-test-%date:~-4,4%%date:~-7,2%%date:~-10,2%-%time:~0,2%%time:~3,2%%time:~6,2%
set REPORT_DIR=%REPORT_DIR: =0%

echo ==================================
echo Teste de Carga - BlazeDemo
echo ==================================
echo.

if not defined JMETER_HOME (
    echo ERRO: JMETER_HOME nao configurado
    echo Configure a variavel de ambiente JMETER_HOME
    exit /b 1
)

if not exist "%JMETER_HOME%\bin\jmeter.bat" (
    echo ERRO: JMeter nao encontrado em %JMETER_HOME%
    exit /b 1
)

echo Iniciando teste de carga...
echo Propriedades: %PROPS_FILE%
echo Relatorio: %REPORT_DIR%
echo.

mkdir "%REPORT_DIR%" 2>nul

"%JMETER_HOME%\bin\jmeter.bat" -n -t "%TEST_PLAN%" -q "%PROPS_FILE%" -l "%REPORT_DIR%\results.jtl" -e -o "%REPORT_DIR%\html"

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ==================================
    echo Teste concluido com sucesso!
    echo Relatorio HTML: %REPORT_DIR%\html\index.html
    echo ==================================
) else (
    echo.
    echo ==================================
    echo Erro na execucao do teste
    echo ==================================
    exit /b 1
)

endlocal
