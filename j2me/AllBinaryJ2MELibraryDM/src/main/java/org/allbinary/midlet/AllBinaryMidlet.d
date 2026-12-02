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
module org_allbinary_midlet_AllBinaryMidlet;

import jall;
static import javax_microedition_lcdui_Command;
static import javax_microedition_lcdui_CommandListener;
static import javax_microedition_lcdui_Display;
static import javax_microedition_lcdui_Displayable;
static import javax_microedition_lcdui_NullCanvas;
static import javax_microedition_midlet_MIDlet;
static import javax_microedition_midlet_MIDletStateChangeException;
static import org_allbinary_logic_StdUtil;
static import org_allbinary_logic_communication_log_ForcedLogUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_communication_log_PreLogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_logic_util_event_EventStrings;
static import org_allbinary_string_CommonLabels;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_system_Memory;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_util_ABHashtable;

class AllBinaryMidlet : javax_microedition_midlet_MIDlet.MIDlet, javax_microedition_lcdui_CommandListener.CommandListener
{
    alias Command = javax_microedition_lcdui_Command.Command;
    alias CommandListener = javax_microedition_lcdui_CommandListener.CommandListener;
    alias Display = javax_microedition_lcdui_Display.Display;
    alias Displayable = javax_microedition_lcdui_Displayable.Displayable;
    alias NullCanvas = javax_microedition_lcdui_NullCanvas.NullCanvas;
    alias MIDlet = javax_microedition_midlet_MIDlet.MIDlet;
    alias MIDletStateChangeException = javax_microedition_midlet_MIDletStateChangeException.MIDletStateChangeException;
    alias StdUtil = org_allbinary_logic_StdUtil.StdUtil;
    alias ForcedLogUtil = org_allbinary_logic_communication_log_ForcedLogUtil.ForcedLogUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias PreLogUtil = org_allbinary_logic_communication_log_PreLogUtil.PreLogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias EventStrings = org_allbinary_logic_util_event_EventStrings.EventStrings;
    alias CommonLabels = org_allbinary_string_CommonLabels.CommonLabels;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias Memory = org_allbinary_system_Memory.Memory;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    LogUtil logUtil;
    CommonStrings commonStrings;
    private string SET_DISPLAY = "setDisplay";
    private string SETTING_ = "Setting: ";
    private string _DISPLAY_ = " Display: ";
    private string SETTING_NO_TITLE = "Setting: No Title, Display: ";
    private ABHashtable hashtable;
    private bool midletDestroyed;
    private static __gshared JObject jcell_NULL_ALLBINARY_MIDLET;
    private static ref JObject NULL_ALLBINARY_MIDLET() { jclinit(); return jcell_NULL_ALLBINARY_MIDLET; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_ALLBINARY_MIDLET = NullUtil.getInstance().NULL_OBJECT;
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_AllBinaryMidlet()
{
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.hashtable = StdUtil.getInstance().createHashtable();
}
    static if (__traits(hasMember, javax_microedition_midlet_MIDlet.MIDlet, "startApp") && __traits(getOverloads, javax_microedition_midlet_MIDlet.MIDlet, "startApp").length > 0) alias startApp = javax_microedition_midlet_MIDlet.MIDlet.startApp;
    static if (__traits(hasMember, javax_microedition_midlet_MIDlet.MIDlet, "pauseApp") && __traits(getOverloads, javax_microedition_midlet_MIDlet.MIDlet, "pauseApp").length > 0) alias pauseApp = javax_microedition_midlet_MIDlet.MIDlet.pauseApp;
    static if (__traits(hasMember, javax_microedition_midlet_MIDlet.MIDlet, "destroyApp") && __traits(getOverloads, javax_microedition_midlet_MIDlet.MIDlet, "destroyApp").length > 0) alias destroyApp = javax_microedition_midlet_MIDlet.MIDlet.destroyApp;
    

    static AllBinaryMidlet getNullInstance()
    {
        if (AllBinaryMidlet.NULL_ALLBINARY_MIDLET is NullUtil.getInstance().NULL_OBJECT) {
            AllBinaryMidlet.NULL_ALLBINARY_MIDLET = new AllBinaryMidlet();
        }
        return jcast!(AllBinaryMidlet)(AllBinaryMidlet.NULL_ALLBINARY_MIDLET);
    }
    

    this()
    {
        this.jfields_AllBinaryMidlet();
        this.logUtil.putF(this.commonStrings.CONSTRUCTOR, this, "AllBinaryMidlet::AllBinaryMidlet");
    }
    

    void setDisplay(Displayable newDisplay)
    {
        string title = StringUtil.getInstance().EMPTY_STRING;
        if (newDisplay !is NullCanvas.NULL_CANVAS) {
            title = newDisplay.getTitle();
            this.logUtil.putF(jstr(new StringMaker().append(this.SETTING_).append(title).append(this._DISPLAY_).append(StringUtil.getInstance().toString(newDisplay))), this, this.SET_DISPLAY);
        }
        Display display = this.getDisplay();
        display.setCurrent(newDisplay);
    }
    

    Display getDisplay()
    {
        return Display.getDisplay(this);
    }
    

    Displayable getCurrentDisplayable()
    {
        return Display.getDisplay(this).getCurrent();
    }
    

    void setDestroyed(bool destroyed)
    {
        this.midletDestroyed = destroyed;
    }
    

    bool isDestroyed()
    {
        return this.midletDestroyed;
    }
    

    override void startApp()
    {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
    }
    

    override void pauseApp()
    {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
    }
    

    void destroyAppInRunnable(bool unconditional, bool isProgress)
    {
    }
    

    override void destroyApp(bool unconditional)
    {
        string METHOD_NAME = "AllBinaryMidlet::destroyApp";
        try {
            this.logUtil.putF(this.commonStrings.START, this, METHOD_NAME);
            PreLogUtil.put(Memory.getInfo(), this, METHOD_NAME);
            this.setDestroyed(true);
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, METHOD_NAME, e);
        }
    }
    

    void setStartStateHashtable(ABHashtable hashtable)
    {
        this.logUtil.putF(jstr(new StringMaker().append(CommonLabels.getInstance().START_LABEL).append(StringUtil.getInstance().toString(hashtable))), this, "setStartStateHashtable");
        this.hashtable = hashtable;
    }
    

    ABHashtable getStartStateHashtable()
    {
        this.logUtil.putF(jstr(new StringMaker().append(CommonLabels.getInstance().START_LABEL).append(StringUtil.getInstance().toString(this.hashtable))), this, "getStartStateHashtable");
        return this.hashtable;
    }
    

    ABHashtable getCurrentStateHashtable()
    {
        this.logUtil.putF(this.commonStrings.START, this, "getStateHashtable");
        return StdUtil.getInstance().NULL_TABLE;
    }
    

    void commandAction(Command command, Displayable displayable)
    {
    }
}

