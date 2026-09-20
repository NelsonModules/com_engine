//=============================================================================
// Copyright (c) 2016-present Allan CORNET (Nelson)
//=============================================================================
// This file is part of the com_engine module for Nelson.
//=============================================================================
// LICENCE_BLOCK_BEGIN
// SPDX-License-Identifier: LGPL-3.0-or-later
// LICENCE_BLOCK_END
//=============================================================================
#include <Windows.h>
#include "DeleteComHandleObject.hpp"
#include "ComHandleObject.hpp"
#include "HandleManager.hpp"
#include "i18n.hpp"
#include "ErrorID.hpp"
//=============================================================================
namespace Nelson {
//=============================================================================
bool
DeleteComHandleObject(const ArrayOf& A)
{
    auto comDeleter = [](ComHandleObject* comhandleobj) {
        VARIANT* pVariant = static_cast<VARIANT*>(comhandleobj->pointer());
        if (pVariant) {
            VariantClear(pVariant);
            delete pVariant;
            comhandleobj->setPointer(nullptr);
        }
        delete comhandleobj;
    };

    return DeleteHandleObjects<ComHandleObject>(A, NLS_HANDLE_COM_CATEGORY_STR,
        Nelson::resolveMessageTemplate(L"Nelson:COM:invalidHandle", L"COM handle expected."),
        Nelson::resolveMessageTemplate(
            L"Nelson:COM:validHandleExpected", L"COM valid handle expected."),
        comDeleter);
}
//=============================================================================
} // namespace Nelson
//=============================================================================
