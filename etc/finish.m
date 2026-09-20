% SPDX-License-Identifier: LGPL-3.0-or-later
if ispc()
  rmpath([modulepath('com_engine'), '/functions']);
  removegateway(modulepath('com_engine', 'builtin'));
end
