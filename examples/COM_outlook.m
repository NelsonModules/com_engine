%=============================================================================
% Copyright (c) 2016-present Allan CORNET (Nelson)
%=============================================================================
% This file is part of the com_engine module for Nelson.
%=============================================================================
% LICENCE_BLOCK_BEGIN
% SPDX-License-Identifier: LGPL-3.0-or-later
% LICENCE_BLOCK_END
%=============================================================================
pOutlook = actxserver('Outlook.Application')
pItem = get(pOutlook, 'CreateItem', 0)
set(pItem, 'Subject','[TEST COM INTERFACE] hello')
set(pItem, 'To', 'recipient@example.invalid')
set(pItem, 'Body','Test to send email with COM interface [OK]')
invoke(pItem, 'Display')
disp('The message is displayed for review and is not sent automatically.')
delete(pItem)
delete(pOutlook)
clear pOutlook pItem
%=============================================================================
