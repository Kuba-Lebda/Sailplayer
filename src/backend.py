# -*- coding: utf-8 -*-
import os


class Backend:

  def __init__(self):
    self.data_directory = os.path.expanduser("~/.local/share/app.qml/kuba")
    self.config_directory = os.path.expanduser("~/.config/app.qml/kuba")
    os.makedirs(self.data_directory, exist_ok=True)
    os.makedirs(self.config_directory, exist_ok=True)

  def hello(self):
    return "Hello from Python. Data goes in %s, settings in %s." % (self.data_directory, self.config_directory)


backend_object = Backend()
