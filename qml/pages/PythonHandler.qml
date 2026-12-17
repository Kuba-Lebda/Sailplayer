import QtQuick 2.0
import io.thp.pyotherside 1.5

Python {
  id: python

  signal ready()

  Component.onCompleted: {
    addImportPath(Qt.resolvedUrl('../../src'));
    importModule('backend', function () {
      ready();
    });
  }

  onError: {
    console.log('ERROR - python:', traceback);
  }
}
