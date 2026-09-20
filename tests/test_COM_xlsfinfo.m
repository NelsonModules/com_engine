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
asserts.isequal(nargin('COM_xlsfinfo'), 1);
asserts.isequal(nargout('COM_xlsfinfo'), -1);
%=============================================================================
[s, sheets, format] = COM_xlsfinfo([modulepath('com_engine', 'tests'), '/test_COM_xlsread.m']);
asserts.isequal(s, 'Microsoft Excel Spreadsheet');
asserts.isequal(sheets, {'test_COM_xlsread'});
asserts.isequal(format, 'xlCurrentPlatformText');
%=============================================================================
[s, sheets, format] = COM_xlsfinfo([modulepath('com_engine', 'tests'), '/format_excel97.xls']);
asserts.isequal(s, 'Microsoft Excel Spreadsheet');
asserts.isequal(sheets, {'Feuil1', 'Feuil2'});
asserts.isequal(format, 'xlExcel8');
%=============================================================================
[s, sheets, format] = COM_xlsfinfo([modulepath('com_engine', 'tests'), '/sample_xslx.xlsx']);
asserts.isequal(s, 'Microsoft Excel Spreadsheet');
asserts.isequal(sheets, {'Smile You Can Read Me !'});
asserts.isequal(format, 'xlOpenXMLWorkbook');
%=============================================================================
