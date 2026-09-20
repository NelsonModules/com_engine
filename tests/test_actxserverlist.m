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
asserts.isequal(nargin('actxserverlist'), 0);
asserts.isequal(nargout('actxserverlist'), 1);
%=============================================================================
r = actxserverlist()
asserts.isequal(size(r, 2), 3);
asserts.istrue(iscellstr(r));
%=============================================================================

