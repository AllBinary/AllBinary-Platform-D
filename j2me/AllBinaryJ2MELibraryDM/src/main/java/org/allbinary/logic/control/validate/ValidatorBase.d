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
module org_allbinary_logic_control_validate_ValidatorBase;

import jall;
static import org_allbinary_logic_StdUtil;
static import org_allbinary_logic_java_bool_BooleanFactory;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListUtil;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_logic_control_validate_ValidatorBaseInterface;

class ValidatorBase : JObjectBase, org_allbinary_logic_control_validate_ValidatorBaseInterface.ValidatorBaseInterface
{
    alias StdUtil = org_allbinary_logic_StdUtil.StdUtil;
    alias BooleanFactory = org_allbinary_logic_java_bool_BooleanFactory.BooleanFactory;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListUtil = org_allbinary_util_BasicArrayListUtil.BasicArrayListUtil;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias ValidatorBaseInterface = org_allbinary_logic_control_validate_ValidatorBaseInterface.ValidatorBaseInterface;
    private static __gshared ValidatorBase jcell_instance;
    private static ref ValidatorBase instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new ValidatorBase();
}
    

    static ValidatorBase getInstance()
    {
        return ValidatorBase.instance;
    }
    

    this()
    {
    }
    

    Boolean isValid()
    {
        return BooleanFactory.getInstance().TRUE;
    }
    

    string validationInfo()
    {
        return StringUtil.getInstance().EMPTY_STRING;
    }
    

    ABHashtable toHashtable()
    {
        return StdUtil.getInstance().NULL_TABLE;
    }
    

    BasicArrayList toList()
    {
        return BasicArrayListUtil.getInstance().getImmutableInstance();
    }
}

