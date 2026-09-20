%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the com_engine module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
if ~ispc()
  error('This example requires Windows COM support.');
end
xmlFileName = [modulepath('com_engine'),  '/examples/TheSimpsons.xml'];
try
  xmlDoc = actxserver('Microsoft.XMLDOM');
catch exception
  error(['This example requires the system XML DOM automation component: ', exception.message]);
end

% load xml file in memory
set(xmlDoc, 'async', false);
invoke(xmlDoc, 'load', xmlFileName);

% plain text
get(xmlDoc,'text')

% Get Name of Characters
oElement = get(xmlDoc,'documentElement');
x = invoke(oElement, 'getElementsByTagName' ,'name');
Lx = get(x,'length');
for i = 0:double(Lx) - 1
  pItem = get(x, 'item', i);
  disp(get(pItem,'text'));
end
delete(oElement);

% Get Firstname of Characters
oElement = get(xmlDoc,'documentElement');
x = invoke(oElement, 'getElementsByTagName', 'firstname');
Lx = get(x,'length');
for i = 0:double(Lx) - 1
  pItem = get(x, 'item', i);
  disp(get(pItem, 'text'));
end
delete(oElement);
delete(xmlDoc);
%=============================================================================
