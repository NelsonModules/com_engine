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
asserts.isequal(nargin('COM_xlsread'), -1);
asserts.isequal(nargout('COM_xlsread'), 3);
%=============================================================================
[numeric_data, text_data, raw_data] = COM_xlsread([nelsonroot(), '/modules/com_engine/tests/format_excel97.xls']);
%=============================================================================
numeric_data_ref = [1, 2, 3, NaN, NaN, NaN;
0.5, 0.6, 0.9, NaN, NaN, NaN;
NaN, NaN, NaN, NaN, NaN, NaN;
NaN, NaN, NaN, NaN, NaN, 97];
asserts.isequal(numeric_data, numeric_data_ref);
%=============================================================================
text_data_ref = {'', '', '', '', '', '';
'', '', '', '', '', '';
'', '', '', '', '', '';
'Nel', 'son', 'can', 'read', 'excel', ''};
asserts.isequal(text_data, text_data_ref);
%=============================================================================
raw_data_ref = {[1.000000], [2.000000], [3.000000], [  NaN], [  NaN], [  NaN];
[0.500000], [0.600000], [0.900000], [  NaN], [  NaN], [  NaN];
[  NaN], [  NaN], [  NaN], [  NaN], [  NaN], [  NaN];
[  NaN], [  NaN], [  NaN], [  NaN], [  NaN], [97.000000]};
asserts.isequal(raw_data, raw_data_ref);
%=============================================================================
[numeric_data, text_data, raw_data] = COM_xlsread([nelsonroot(), '/modules/com_engine/tests/format_excel97.xls'], 1);
asserts.isequal(numeric_data, numeric_data_ref);
asserts.isequal(text_data, text_data_ref);
asserts.isequal(raw_data, raw_data_ref);
%=============================================================================
[numeric_data_1, text_data_1, raw_data_1] = COM_xlsread([nelsonroot(), '/modules/com_engine/tests/format_excel97.xls'], 1);
[numeric_data_2, text_data_2, raw_data_2] = COM_xlsread([nelsonroot(), '/modules/com_engine/tests/format_excel97.xls'], 'Feuil1');
asserts.isequal(numeric_data_1, numeric_data_2);
asserts.isequal(text_data_1, text_data_2);
asserts.isequal(raw_data_1, raw_data_2);
%=============================================================================
[numeric_data, text_data] = COM_xlsread([nelsonroot(), '/modules/com_engine/tests/format_excel97.xls'], 2);
numeric_data_ref = [1,  NaN,  NaN,  NaN,  NaN;
NaN,    2,  NaN,  NaN,  NaN;
NaN,  NaN,    3,  NaN,  NaN;
NaN,  NaN,  NaN,    4,  NaN;
NaN,  NaN,  NaN,  NaN,    5;
NaN,  NaN,  NaN,  NaN,  NaN;
NaN,  NaN,  NaN,  NaN,  NaN;
NaN,  NaN,  NaN,  NaN,  NaN;
NaN,  NaN,   10,   20,  NaN;
NaN,  NaN,   30,   40,  NaN];
asserts.isequal(numeric_data, numeric_data_ref);
asserts.isequal(text_data, {});
%=============================================================================
[numeric_data, text_data] = COM_xlsread([nelsonroot(), '/modules/com_engine/tests/format_excel97.xls'], 2, 'A1:B2');
numeric_data_ref = [1,  NaN;
NaN,    2];
asserts.isequal(numeric_data, numeric_data_ref);
asserts.isequal(text_data, {});
%=============================================================================
