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
% write a xml file
xmlDoc = actxserver('Microsoft.XMLDOM');
asserts.isequal(class(xmlDoc), 'COM.MSXML2DOMDocument');
%=============================================================================
% create root element
oRoot = invoke(xmlDoc, 'createElement', 'Root');
asserts.isequal(class(oRoot), 'COM.MSXML2IXMLDOMElement');
r = invoke(xmlDoc, 'appendChild', oRoot);
asserts.isequal(class(r), 'COM.MSXML2IXMLDOMElement');
%=============================================================================
% add element
oElement = invoke(xmlDoc, 'selectSingleNode', 'Root');
asserts.isequal(class(oElement), 'COM.MSXML2IXMLDOMElement');
%=============================================================================
% create a child
oElement = invoke(xmlDoc, 'createElement' , 'element');
asserts.isequal(class(oElement), 'COM.MSXML2IXMLDOMElement');
%=============================================================================
pdocumentElement = xmlDoc.documentElement;
asserts.isequal(class(pdocumentElement), 'COM.MSXML2IXMLDOMElement');
%=============================================================================
% add child to root element
r = invoke(pdocumentElement, 'appendChild', oElement);
asserts.isequal(class(r), 'COM.MSXML2IXMLDOMElement');
%=============================================================================
oName = invoke(xmlDoc,'createElement','name');
asserts.isequal(class(oName), 'COM.MSXML2IXMLDOMElement');
%=============================================================================
oName.Text = 'CORNET';
r = invoke(oElement, 'appendChild', oName);
asserts.isequal(class(r), 'COM.MSXML2IXMLDOMElement');
%=============================================================================
oFirstname = invoke(xmlDoc,'createElement','firstname');
asserts.isequal(class(oFirstname), 'COM.MSXML2IXMLDOMElement');
%=============================================================================
set(oFirstname,'Text', 'Allan');
r = invoke(oElement, 'appendChild', oFirstname);
asserts.isequal(class(r), 'COM.MSXML2IXMLDOMElement');
%=============================================================================
delete(COM_used());
%=============================================================================
