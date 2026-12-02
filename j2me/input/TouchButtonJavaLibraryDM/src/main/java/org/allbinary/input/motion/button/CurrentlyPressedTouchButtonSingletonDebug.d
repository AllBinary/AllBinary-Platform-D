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
module org_allbinary_input_motion_button_CurrentlyPressedTouchButtonSingletonDebug;

import jall;
static import org_allbinary_graphics_GPoint;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_input_motion_button_CurrentlyPressedTouchButtonSingleton;
static import org_allbinary_input_motion_button_TouchButtonInput;

class CurrentlyPressedTouchButtonSingletonDebug : org_allbinary_input_motion_button_CurrentlyPressedTouchButtonSingleton.CurrentlyPressedTouchButtonSingleton
{
    alias GPoint = org_allbinary_graphics_GPoint.GPoint;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias CurrentlyPressedTouchButtonSingleton = org_allbinary_input_motion_button_CurrentlyPressedTouchButtonSingleton.CurrentlyPressedTouchButtonSingleton;
    alias TouchButtonInput = org_allbinary_input_motion_button_TouchButtonInput.TouchButtonInput;
    private string string_;
    private string listString;
    private string appendText;
    private string PRESSED_AND_FIRED = "pressed & fired";
    private string PRESSED_AND_NOT_FIRED = "pressed in button but not fired";
    private string ASSOCIATED_RELEASED_AND_FIRED = "assoc. rel & fired";
    private string RELEASED_AND_FIRED = "rel & fired 1";
    private string RELEASED_AND_FIRED_2 = "rel & fired 2";
    private string RELEASED_AND_NOT_FIRED = "rel & not fired";
    private static __gshared CurrentlyPressedTouchButtonSingletonDebug jcell_instanceC;
    private static ref CurrentlyPressedTouchButtonSingletonDebug instanceC() { jclinit(); return jcell_instanceC; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instanceC = new CurrentlyPressedTouchButtonSingletonDebug();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_CurrentlyPressedTouchButtonSingletonDebug()
{
    this.string_ = StringUtil.getInstance().EMPTY_STRING;
    this.listString = StringUtil.getInstance().EMPTY_STRING;
    this.appendText = StringUtil.getInstance().EMPTY_STRING;
}

this()
{
    this.jfields_CurrentlyPressedTouchButtonSingletonDebug();
}
    static if (__traits(hasMember, org_allbinary_input_motion_button_CurrentlyPressedTouchButtonSingleton.CurrentlyPressedTouchButtonSingleton, "getInstance") && __traits(getOverloads, org_allbinary_input_motion_button_CurrentlyPressedTouchButtonSingleton.CurrentlyPressedTouchButtonSingleton, "getInstance").length > 0) alias getInstance = org_allbinary_input_motion_button_CurrentlyPressedTouchButtonSingleton.CurrentlyPressedTouchButtonSingleton.getInstance;
    static if (__traits(hasMember, org_allbinary_input_motion_button_CurrentlyPressedTouchButtonSingleton.CurrentlyPressedTouchButtonSingleton, "removeAt") && __traits(getOverloads, org_allbinary_input_motion_button_CurrentlyPressedTouchButtonSingleton.CurrentlyPressedTouchButtonSingleton, "removeAt").length > 0) alias removeAt = org_allbinary_input_motion_button_CurrentlyPressedTouchButtonSingleton.CurrentlyPressedTouchButtonSingleton.removeAt;
    static if (__traits(hasMember, org_allbinary_input_motion_button_CurrentlyPressedTouchButtonSingleton.CurrentlyPressedTouchButtonSingleton, "remove") && __traits(getOverloads, org_allbinary_input_motion_button_CurrentlyPressedTouchButtonSingleton.CurrentlyPressedTouchButtonSingleton, "remove").length > 0) alias remove = org_allbinary_input_motion_button_CurrentlyPressedTouchButtonSingleton.CurrentlyPressedTouchButtonSingleton.remove;
    static if (__traits(hasMember, org_allbinary_input_motion_button_CurrentlyPressedTouchButtonSingleton.CurrentlyPressedTouchButtonSingleton, "add") && __traits(getOverloads, org_allbinary_input_motion_button_CurrentlyPressedTouchButtonSingleton.CurrentlyPressedTouchButtonSingleton, "add").length > 0) alias add = org_allbinary_input_motion_button_CurrentlyPressedTouchButtonSingleton.CurrentlyPressedTouchButtonSingleton.add;
    

    static CurrentlyPressedTouchButtonSingleton getInstance()
    {
        return CurrentlyPressedTouchButtonSingletonDebug.instanceC;
    }
    

    private void appendTouchButtonInput(string append, TouchButtonInput touchButtonInput)
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append(jstr(touchButtonInput));
        stringBuffer.append(CommonSeps.getInstance().SPACE);
        stringBuffer.append(append);
        this.appendText = jstr(stringBuffer);
        this.string_ = jstr(new StringMaker().append(this.listString).append(this.appendText));
    }
    

    private void append(string append)
    {
        this.appendText = jstr(new StringMaker().append(this.appendText).append(append));
        this.string_ = jstr(new StringMaker().append(this.listString).append(this.appendText));
    }
    

    void clearLog(int x, int y)
    {
        this.appendText = jstr(new StringMaker().append(GPoint.toStringStatic(x, y, 0)).append(CommonSeps.getInstance().SPACE));
        this.string_ = jstr(new StringMaker().append(this.listString).append(this.appendText));
    }
    

    void releaseAndNotFired()
    {
        this.append(this.RELEASED_AND_NOT_FIRED);
    }
    

    void releaseAndFired(TouchButtonInput touchButtonInput)
    {
        this.appendTouchButtonInput(this.RELEASED_AND_FIRED, touchButtonInput);
    }
    

    void releaseAndFired2(TouchButtonInput touchButtonInput)
    {
        this.appendTouchButtonInput(this.RELEASED_AND_FIRED_2, touchButtonInput);
    }
    

    void releaseAndFiredAssociated(TouchButtonInput touchButtonInput)
    {
        this.appendTouchButtonInput(this.ASSOCIATED_RELEASED_AND_FIRED, touchButtonInput);
    }
    

    void pressedAndFired(TouchButtonInput touchButtonInput)
    {
        this.appendTouchButtonInput(this.PRESSED_AND_FIRED, touchButtonInput);
    }
    

    void pressedAndNotFired(TouchButtonInput touchButtonInput)
    {
        this.appendTouchButtonInput(this.PRESSED_AND_NOT_FIRED, touchButtonInput);
    }
    

    override TouchButtonInput removeAt(int index)
    {
        TouchButtonInput touchButtonInput = super.removeAt(index);
        this.listString = jstr(this.list);
        this.string_ = jstr(new StringMaker().append(this.listString).append(this.appendText));
        return touchButtonInput;
    }
    

    override bool remove(TouchButtonInput touchButtonInput)
    {
        bool isRemoved = super.remove(touchButtonInput);
        this.listString = jstr(this.list);
        this.string_ = jstr(new StringMaker().append(this.listString).append(this.appendText));
        return isRemoved;
    }
    

    override void add(TouchButtonInput touchButtonInput)
    {
        super.add(touchButtonInput);
        this.listString = jstr(this.list);
        this.string_ = jstr(new StringMaker().append(this.listString).append(this.appendText));
    }
    

    override string toString()
    {
        return this.string_;
    }
}

