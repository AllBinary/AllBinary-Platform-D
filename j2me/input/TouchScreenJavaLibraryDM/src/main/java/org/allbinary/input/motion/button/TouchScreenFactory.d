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
module org_allbinary_input_motion_button_TouchScreenFactory;

import jall;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_input_motion_button_TouchScreenTypesFactory;
static import org_allbinary_input_motion_button_TouchScreenType;

class TouchScreenFactory : JObjectBase
{
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias TouchScreenTypesFactory = org_allbinary_input_motion_button_TouchScreenTypesFactory.TouchScreenTypesFactory;
    alias TouchScreenType = org_allbinary_input_motion_button_TouchScreenType.TouchScreenType;
    LogUtil logUtil;
    private bool touch;
    private bool multiTouch;
    private bool multiTouchDistinct;
    private TouchScreenType touchScreenType;
    private static __gshared TouchScreenFactory jcell_SINGLETON;
    private static ref TouchScreenFactory SINGLETON() { jclinit(); return jcell_SINGLETON; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_SINGLETON = new TouchScreenFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_TouchScreenFactory()
{
    this.logUtil = LogUtil.getInstance();
    this.touchScreenType = TouchScreenTypesFactory.getInstance().NOTOUCH;
}
    

    this()
    {
        this.jfields_TouchScreenFactory();
        try {
            this.setTouch(true);
            this.setMultiTouch(false);
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, TouchScreenFactory.SINGLETON, commonStrings.GET_INSTANCE, e);
        }
    }
    

    static TouchScreenFactory getInstance()
    {
        return TouchScreenFactory.SINGLETON;
    }
    

    void setMultiTouch(bool multiTouch)
    {
        this.multiTouch = multiTouch;
    }
    

    bool isMultiTouch()
    {
        return this.multiTouch;
    }
    

    void setTouch(bool touch)
    {
        this.touch = touch;
    }
    

    bool isTouch()
    {
        return this.touch;
    }
    

    void setMultiTouchDistinct(bool multiTouchDistinct)
    {
        this.multiTouchDistinct = multiTouchDistinct;
    }
    

    bool isMultiTouchDistinct()
    {
        return this.multiTouchDistinct;
    }
    

    void setTouchScreenType(TouchScreenType touchScreenType)
    {
        this.touchScreenType = touchScreenType;
    }
    

    TouchScreenType getTouchScreenType()
    {
        return this.touchScreenType;
    }
    

    override string toString()
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append("TouchScreen: ");
        stringBuffer.appendboolean(this.isTouch());
        stringBuffer.append(" MultiTouch: ");
        stringBuffer.appendboolean(this.isMultiTouch());
        stringBuffer.append(" Distinct MultiTouch: ");
        stringBuffer.appendboolean(this.isMultiTouchDistinct());
        stringBuffer.append(" TouchScreenType: ");
        stringBuffer.append(StringUtil.getInstance().toString(this.getTouchScreenType()));
        return jstr(stringBuffer);
    }
}

