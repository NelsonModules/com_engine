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
asserts.isequal(nargin('@COM/fieldnames'), 1);
asserts.isequal(nargout('@COM/fieldnames'), 1);
%=============================================================================
pTextToSpeech = actxserver('Sapi.SpVoice');
m = fieldnames(pTextToSpeech);
asserts.istrue(iscell(m));
asserts.istrue(iscellstr(m));
asserts.isfalse(isempty(m));
delete(pTextToSpeech);
clear pTextToSpeech
%=============================================================================
