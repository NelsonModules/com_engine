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
asserts.isequal(nargin('actxserver'), -2);
asserts.isequal(nargout('actxserver'), 1);
%=============================================================================
pTextToSpeech = actxserver('Sapi.SpVoice');
delete(pTextToSpeech);
%=============================================================================
asserts.checkerror('actxserver(''3Sapi3.SpVoice'')', _('Error CLSIDFromProgID.'));
%=============================================================================
