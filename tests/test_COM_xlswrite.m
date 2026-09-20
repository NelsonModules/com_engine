%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the com_engine module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
% <--EXCEL REQUIRED-->
%=============================================================================
asserts.isequal(nargin('COM_xlswrite'), -3);
asserts.isequal(nargout('COM_xlswrite'), -1);
%=============================================================================
xlsFile1 = [tempname(), '.xlsx'];
xlsFile2 = [tempname(), '.xlsx'];
%=============================================================================
r = COM_xlswrite(xlsFile1, eye(3, 3));
asserts.istrue(r);
%=============================================================================
res = COM_xlsread(xlsFile1);
asserts.isequal(res, eye(3, 3));
%=============================================================================
data = {'Time', 'Temp'; 12 98; 13 99; 14 97};
s = COM_xlswrite(xlsFile2, data, 'Temperatures');
asserts.istrue(s);
[r, s, d] = COM_xlsfinfo(xlsFile2);
asserts.isequal(s{1}, 'Temperatures');
%=============================================================================
rmfile(xlsFile1);
rmfile(xlsFile2);
%=============================================================================
