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
filename = [tempname(), '.xlsx'];
%=============================================================================
T = table([1; 2], [3; 4], 'VariableNames', {'A', 'B'});
r = COM_xlswrite(filename, T, 'TableData');
asserts.istrue(r);
[numericData, textData, rawData] = COM_xlsread(filename, 'TableData', 'A1:B3');
asserts.isequal(textData, {'A', 'B'});
asserts.isequal(numericData, [1 3; 2 4]);
asserts.isequal(rawData, {'A', 'B'; 1, 3; 2, 4});
%=============================================================================
rmfile(filename);
%=============================================================================
