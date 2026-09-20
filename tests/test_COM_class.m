%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the com_engine module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% <--WINDOWS ONLY-->
%=============================================================================
asserts.isequal(nargin('@COM/class'), 1);
asserts.isequal(nargout('@COM/class'), 1);
%=============================================================================
pTextToSpeech = actxserver('Sapi.SpVoice');
c1 = class(pTextToSpeech);
asserts.isequal(c1, 'COM.SpeechLibSpVoice');
%=============================================================================
x = actxserver('Microsoft.XMLDOM');
%=============================================================================
R = [x, pTextToSpeech];
asserts.isequal(class(R), 'handle');
%=============================================================================
R = [x, x];
asserts.isequal(class(R), 'COM.MSXML2DOMDocument');
%=============================================================================
delete(x);
delete(pTextToSpeech);
%=============================================================================
