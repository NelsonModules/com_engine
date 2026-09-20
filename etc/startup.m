% SPDX-License-Identifier: LGPL-3.0-or-later
if ispc()
  addgateway(modulepath('com_engine', 'builtin'), 'com_engine');
  addpath([modulepath('com_engine'), '/functions'], '-frozen');
else
  removemodule('com_engine');
end
