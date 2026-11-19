/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
module org_allbinary_logic_control_validate_ValidatorBaseInterface;

import jall;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_util_BasicArrayList;

interface ValidatorBaseInterface : JObject
{
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    Boolean isValid();
    string validationInfo();
    ABHashtable toHashtable();
    BasicArrayList toList();
}

