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
module org_allbinary_logic_system_security_licensing_LockedFeatureNotificationUtil;

import jall;
static import org_allbinary_game_layer_hud_event_GameNotificationEvent;
static import org_allbinary_game_layer_hud_event_GameNotificationEventHandler;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_logic_java_bool_BooleanFactory;
static import org_allbinary_logic_math_SmallIntegerSingletonFactory;
static import org_allbinary_media_audio_ErrorSound;
static import org_allbinary_media_audio_PrimaryPlayerQueueFactory;
static import org_allbinary_logic_system_security_licensing_LicenseStrings;

class LockedFeatureNotificationUtil : JObjectBase
{
    alias GameNotificationEvent = org_allbinary_game_layer_hud_event_GameNotificationEvent.GameNotificationEvent;
    alias GameNotificationEventHandler = org_allbinary_game_layer_hud_event_GameNotificationEventHandler.GameNotificationEventHandler;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias BooleanFactory = org_allbinary_logic_java_bool_BooleanFactory.BooleanFactory;
    alias SmallIntegerSingletonFactory = org_allbinary_logic_math_SmallIntegerSingletonFactory.SmallIntegerSingletonFactory;
    alias ErrorSound = org_allbinary_media_audio_ErrorSound.ErrorSound;
    alias PrimaryPlayerQueueFactory = org_allbinary_media_audio_PrimaryPlayerQueueFactory.PrimaryPlayerQueueFactory;
    alias LicenseStrings = org_allbinary_logic_system_security_licensing_LicenseStrings.LicenseStrings;
    private GameNotificationEvent gameNotificationEvent;
    private static __gshared LockedFeatureNotificationUtil jcell_instance;
    private static ref LockedFeatureNotificationUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new LockedFeatureNotificationUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_LockedFeatureNotificationUtil()
{
    this.gameNotificationEvent = new GameNotificationEvent(this, LicenseStrings.getInstance().LOCKED, SmallIntegerSingletonFactory.getInstance().getAt(3), BasicColorFactory.getInstance().RED, BooleanFactory.getInstance().FALSE);
}

this()
{
    this.jfields_LockedFeatureNotificationUtil();
}
    

    static LockedFeatureNotificationUtil getInstance()
    {
        return LockedFeatureNotificationUtil.instance;
    }
    

    void fire()
    {
        PrimaryPlayerQueueFactory.getInstance().add(ErrorSound.getInstance());
        GameNotificationEventHandler.getInstance().fireEvent(this.gameNotificationEvent);
    }
    

    void fireWithColor(BasicColor basicColor)
    {
        PrimaryPlayerQueueFactory.getInstance().add(ErrorSound.getInstance());
        this.gameNotificationEvent.setBasicColorP(basicColor);
        GameNotificationEventHandler.getInstance().fireEvent(this.gameNotificationEvent);
    }
}

