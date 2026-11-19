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
module org_allbinary_game_ag_layer_hud_basic_notification_GameNotification;

import jall;
static import org_allbinary_game_layer_hud_event_GameNotificationEvent;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_java_bool_BooleanFactory;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;

class GameNotification : JObjectBase
{
    alias GameNotificationEvent = org_allbinary_game_layer_hud_event_GameNotificationEvent.GameNotificationEvent;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias BooleanFactory = org_allbinary_logic_java_bool_BooleanFactory.BooleanFactory;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    BasicArrayList stringList;
    BasicArrayList timeList;
    BasicArrayList colorList;
    private static __gshared GameNotificationEvent jcell_NULL_GAME_NOTIFICATION_EVENT;
    static ref GameNotificationEvent NULL_GAME_NOTIFICATION_EVENT() { jclinit(); return jcell_NULL_GAME_NOTIFICATION_EVENT; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_GAME_NOTIFICATION_EVENT = new GameNotificationEvent(NullUtil.getInstance().NULL_OBJECT, StringUtil.getInstance().EMPTY_STRING, new Integer(0), BasicColorFactory.getInstance().RED, BooleanFactory.getInstance().FALSE);
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GameNotification()
{
    this.stringList = new BasicArrayListD();
    this.timeList = new BasicArrayListD();
    this.colorList = new BasicArrayListD();
}

this()
{
    this.jfields_GameNotification();
}
    

    void add(string string_, Integer seconds, BasicColor basicColor)
    {
        if (!this.stringList.contains(jbox(string_))) {
            this.stringList.add(jbox(string_));
            this.timeList.add(seconds);
            this.colorList.add(basicColor);
        }
    }
    

    void clear()
    {
        this.stringList.clear();
        this.timeList.clear();
        this.colorList.clear();
    }
    

    int getSize()
    {
        return this.stringList.size();
    }
}

