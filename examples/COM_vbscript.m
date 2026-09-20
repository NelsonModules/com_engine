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
try
  vbScript = actxserver('MSScriptControl.ScriptControl');
catch exception
  error(['This example requires the script-control automation component: ', exception.message]);
end
set(vbScript, 'Language', 'VBScript');
invoke(vbScript,'Eval','MsgBox(""Hello world"")');
r = invoke(vbScript,'Eval','68 + 1')
class(r)
delete(vbScript);
%=============================================================================
