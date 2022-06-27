#include "EpistmoolServer/Server.hpp"

#include <QCoreApplication>

using namespace Epistmool::Server;

int main(int argc, char* argv[])
{
	QCoreApplication app(argc, argv);
	Server server;
	return app.exec();
}
