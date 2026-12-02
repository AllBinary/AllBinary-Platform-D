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
module org_allbinary_game_ag_layer_hud_basic_notification_GameNotificationHud;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_game_graphics_hud_BasicHud;
static import org_allbinary_game_graphics_hud_BasicHudFactory;
static import org_allbinary_game_layer_hud_event_GameNotificationEvent;
static import org_allbinary_game_layer_hud_event_GameNotificationListenerInterface;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_logic_communication_log_ForcedLogUtil;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_logic_util_event_EventStrings;
static import org_allbinary_game_ag_layer_hud_basic_notification_GameNotification;

class GameNotificationHud : org_allbinary_game_graphics_hud_BasicHud.BasicHud, org_allbinary_game_layer_hud_event_GameNotificationListenerInterface.GameNotificationListenerInterface
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias BasicHud = org_allbinary_game_graphics_hud_BasicHud.BasicHud;
    alias BasicHudFactory = org_allbinary_game_graphics_hud_BasicHudFactory.BasicHudFactory;
    alias GameNotificationEvent = org_allbinary_game_layer_hud_event_GameNotificationEvent.GameNotificationEvent;
    alias GameNotificationListenerInterface = org_allbinary_game_layer_hud_event_GameNotificationListenerInterface.GameNotificationListenerInterface;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias ForcedLogUtil = org_allbinary_logic_communication_log_ForcedLogUtil.ForcedLogUtil;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias EventStrings = org_allbinary_logic_util_event_EventStrings.EventStrings;
    alias GameNotification = org_allbinary_game_ag_layer_hud_basic_notification_GameNotification.GameNotification;
    private string METHOD_NAME = "onGameNotificationEvent";
    private GameNotificationEvent lastGameNotificationEvent;
    private static __gshared GameNotificationHud jcell_NULL_GAME_NOTIFICATION;
    static ref GameNotificationHud NULL_GAME_NOTIFICATION() { jclinit(); return jcell_NULL_GAME_NOTIFICATION; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_GAME_NOTIFICATION = new GameNotificationHud(BasicHudFactory.getInstance().TOPCENTER, BasicHudFactory.getInstance().HORIZONTAL, 0, BasicColorFactory.getInstance().RED);
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GameNotificationHud()
{
    this.lastGameNotificationEvent = GameNotification.NULL_GAME_NOTIFICATION_EVENT;
}
    static if (__traits(hasMember, org_allbinary_game_graphics_hud_BasicHud.BasicHud, "onEvent") && __traits(getOverloads, org_allbinary_game_graphics_hud_BasicHud.BasicHud, "onEvent").length > 0) alias onEvent = org_allbinary_game_graphics_hud_BasicHud.BasicHud.onEvent;
    

    this(int location, int direction, int bufferZone, BasicColor basicColor)
    {
        super(location, direction, bufferZone, basicColor);
        this.jfields_GameNotificationHud();
    }
    

    override void onEvent(AllBinaryEventObject eventObject)
    {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
    }
    

    void onGameNotificationEvent(GameNotificationEvent gameNotificationEvent)
    {
        if (this.lastGameNotificationEvent !is gameNotificationEvent) {
            this.lastGameNotificationEvent = gameNotificationEvent;
            this.logUtil.putF(gameNotificationEvent.getString(), this, this.METHOD_NAME);
        }
        this.add(gameNotificationEvent.getString(), gameNotificationEvent.getSeconds(), gameNotificationEvent.getBasicColorP(), gameNotificationEvent.getPermanent());
    }
    

    void add(string string_, Integer seconds, BasicColor basicColor, Boolean permanent)
    {
    }
    

    void processTick()
    {
    }
    

    void paint(Graphics graphics)
    {
    }
    

    void clear()
    {
    }
}

