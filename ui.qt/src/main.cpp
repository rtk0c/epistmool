#include <QApplication>
#include <QLocale>
#include <QQmlApplicationEngine>
#include <QTranslator>

int main(int argc, char *argv[])
{
	QApplication app(argc, argv);

	QTranslator translator;
	QStringList uiLanguages = QLocale::system().uiLanguages();
	for (const QString& locale : uiLanguages) {
		const QString baseName = "EpistmoolUI_" + QLocale(locale).name();
		if (translator.load(":/i18n/" + baseName)) {
            app.installTranslator(&translator);
            break;
		}
	}

	QQmlApplicationEngine engine;
	QUrl url(u"qrc:/EpistmoolUI/qml/MainWindow.qml"_qs);
	QObject::connect(
		&engine,
		&QQmlApplicationEngine::objectCreated,
		&app,
		[url](QObject* obj, const QUrl& objUrl) {
            if (!obj && url == objUrl) {
                QCoreApplication::exit(-1);
            }
		},
		Qt::QueuedConnection);
	engine.load(url);

    return app.exec();
}
