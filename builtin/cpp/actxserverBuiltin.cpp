//=============================================================================
// Copyright (c) 2016-present Allan CORNET (Nelson)
//=============================================================================
// This file is part of the com_engine module for Nelson.
//=============================================================================
// LICENCE_BLOCK_BEGIN
// SPDX-License-Identifier: LGPL-3.0-or-later
// LICENCE_BLOCK_END
//=============================================================================
#include "actxserverBuiltin.hpp"
#include "ActiveXServer.hpp"
#include "Error.hpp"
#include "ErrorID.hpp"
#include "i18n.hpp"
#include "InputOutputArgumentsCheckers.hpp"
//=============================================================================
using namespace Nelson;
//=============================================================================
ArrayOfVector
Nelson::ComEngineGateway::actxserverBuiltin(int nLhs, const ArrayOfVector& argIn)
{
    ArrayOfVector retval;
#ifdef _MSC_VER
    nargoutcheck(nLhs, 0, 1);
    nargincheck(argIn, 1, 3);
    std::wstring progid;
    std::wstring machine;
    switch (argIn.size()) {
    case 1: {
        progid = argIn[0].asWideString();
    } break;
    case 3: {
        std::wstring type = argIn[2].asWideString();
        if (!(type == L"machine")) {
            Error(L"Nelson:actxserver:invalidOption", L"'machine' value expected.");
        }
        progid = argIn[0].asWideString();
    } break;
    case 2: {
        Error(L"Nelson:wrongNumberOfInputs", L"Wrong number of input arguments.");
    } break;
    }
    ComHandleObject* comhandle = ActiveXServer(progid, machine);
    retval << ArrayOf::handle(comhandle);
#else
    Error(L"Nelson:COM:notImplementedOnPlatform", L"Not implemented on this platform.");
#endif
    return retval;
}
//=============================================================================
