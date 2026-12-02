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
module org_allbinary_input_motion_button_BasicTouchButtonsBuilder;

import jall;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_util_BasicArrayListUtil;
static import org_allbinary_input_motion_button_BaseTouchInput;

class BasicTouchButtonsBuilder : org_allbinary_input_motion_button_BaseTouchInput.BaseTouchInput
{
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias BasicArrayListUtil = org_allbinary_util_BasicArrayListUtil.BasicArrayListUtil;
    alias BaseTouchInput = org_allbinary_input_motion_button_BaseTouchInput.BaseTouchInput;
    LogUtil logUtil;
    private static __gshared BasicTouchButtonsBuilder jcell_SINGLETON;
    private static ref BasicTouchButtonsBuilder SINGLETON() { jclinit(); return jcell_SINGLETON; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_SINGLETON = new BasicTouchButtonsBuilder();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_BasicTouchButtonsBuilder()
{
    this.logUtil = LogUtil.getInstance();
}

this()
{
    this.jfields_BasicTouchButtonsBuilder();
}
    static if (__traits(hasMember, org_allbinary_input_motion_button_BaseTouchInput.BaseTouchInput, "getList") && __traits(getOverloads, org_allbinary_input_motion_button_BaseTouchInput.BaseTouchInput, "getList").length > 0) alias getList = org_allbinary_input_motion_button_BaseTouchInput.BaseTouchInput.getList;
    

    static BaseTouchInput getInstance()
    {
        return BasicTouchButtonsBuilder.SINGLETON;
    }
    

    override BasicArrayList getList()
    {
        try {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.GET_LIST);
            BasicArrayList list = new BasicArrayListD();
            return list;
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.GET_LIST, e);
            return BasicArrayListUtil.getInstance().getImmutableInstance();
        }
        return null;
    }
}

