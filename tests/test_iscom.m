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
asserts.isequal(nargin('iscom'), 1);
asserts.isequal(nargout('iscom'), 1);
%=============================================================================
pTextToSpeech = actxserver('Sapi.SpVoice');
r = iscom(pTextToSpeech);
asserts.istrue(r);
%=============================================================================
delete(pTextToSpeech);
r = iscom(pTextToSpeech);
asserts.isfalse(r);
%=============================================================================
r = iscom(1);
asserts.isfalse(r);
%=============================================================================
