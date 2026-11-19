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
module org_allbinary_game_ag_layer_hud_basic_notification_NoGameNotificationHudSingleton;

import jall;
static import org_allbinary_game_graphics_hud_BasicHudFactory;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_game_ag_layer_hud_basic_notification_GameNotificationHud;
static import org_allbinary_game_ag_layer_hud_basic_notification_NoGameGameNotificationHud;

class NoGameNotificationHudSingleton : JObjectBase
{
    alias BasicHudFactory = org_allbinary_game_graphics_hud_BasicHudFactory.BasicHudFactory;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias GameNotificationHud = org_allbinary_game_ag_layer_hud_basic_notification_GameNotificationHud.GameNotificationHud;
    alias NoGameGameNotificationHud = org_allbinary_game_ag_layer_hud_basic_notification_NoGameGameNotificationHud.NoGameGameNotificationHud;
    LogUtil logUtil;
    private GameNotificationHud gameNotificationHud;
    private static __gshared NoGameNotificationHudSingleton jcell_instance;
    private static ref NoGameNotificationHudSingleton instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new NoGameNotificationHudSingleton();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_NoGameNotificationHudSingleton()
{
    this.logUtil = LogUtil.getInstance();
    this.gameNotificationHud = GameNotificationHud.NULL_GAME_NOTIFICATION;
}
    

    static NoGameNotificationHudSingleton getInstance()
    {
        return NoGameNotificationHudSingleton.instance;
    }
    

    this()
    {
        this.jfields_NoGameNotificationHudSingleton();
        try {
            BasicHudFactory basicHudFactory = BasicHudFactory.getInstance();
            this.gameNotificationHud = new NoGameGameNotificationHud();
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e);
        }
    }
    

    GameNotificationHud getGameNotificationHud()
    {
        return this.gameNotificationHud;
    }
}

