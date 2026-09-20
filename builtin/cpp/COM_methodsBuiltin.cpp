//=============================================================================
// Copyright (c) 2016-present Allan CORNET (Nelson)
//=============================================================================
// This file is part of the com_engine module for Nelson.
//=============================================================================
// LICENCE_BLOCK_BEGIN
// SPDX-License-Identifier: LGPL-3.0-or-later
// LICENCE_BLOCK_END
//=============================================================================
#include "COM_methodsBuiltin.hpp"
#include "InputOutputArgumentsCheckers.hpp"
#include "methodsComHandleObject.hpp"
#include "ErrorID.hpp"
//=============================================================================
using namespace Nelson;
//=============================================================================
ArrayOfVector
Nelson::ComEngineGateway::COM_methodsBuiltin(int nLhs, const ArrayOfVector& argIn)
{
    nargincheck(argIn, 1, 1);
    nargoutcheck(nLhs, 0, 1);
    ArrayOfVector retval(nLhs);
    ArrayOf param1 = argIn[0];
    if (!param1.isHandle()) {
        Error(
            L"Nelson:invalidType", L"Wrong type for argument #%d: %s expected.", ((1)), L"handle");
    }
    wstringVector methods;
    methodsComHandleObject(param1, methods);
    retval << ArrayOf::cellArrayFromArrayOfCharacterColumnVectors(methods);
    return retval;
}
//=============================================================================
