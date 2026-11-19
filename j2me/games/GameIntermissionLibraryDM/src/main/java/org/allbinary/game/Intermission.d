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
module org_allbinary_game_Intermission;

import jall;
static import org_allbinary_time_TimeDelayHelper;
static import org_allbinary_game_IntermissionInterface;
static import org_allbinary_game_NullIntermissionEnableListener;
static import org_allbinary_game_IntermissionEnableListenerInterface;

class Intermission : JObjectBase, org_allbinary_game_IntermissionInterface.IntermissionInterface
{
    alias TimeDelayHelper = org_allbinary_time_TimeDelayHelper.TimeDelayHelper;
    alias IntermissionInterface = org_allbinary_game_IntermissionInterface.IntermissionInterface;
    alias NullIntermissionEnableListener = org_allbinary_game_NullIntermissionEnableListener.NullIntermissionEnableListener;
    alias IntermissionEnableListenerInterface = org_allbinary_game_IntermissionEnableListenerInterface.IntermissionEnableListenerInterface;
    private bool enabled;
    private TimeDelayHelper timeElapsedHelper;
    private IntermissionEnableListenerInterface intermissionEnableListener;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_Intermission()
{
    this.timeElapsedHelper = new TimeDelayHelper(0);
    this.intermissionEnableListener = NullIntermissionEnableListener.getInstance();
}
    

    this()
    {
        this.jfields_Intermission();
    }
    

    void setListener(IntermissionEnableListenerInterface enableListener)
    {
        this.intermissionEnableListener = enableListener;
    }
    

    TimeDelayHelper getTimeDelayHelper()
    {
        return this.timeElapsedHelper;
    }
    

    void setEnabled(bool enabled)
    {
        this.enabled = enabled;
        if (this.isEnabled()) {
            this.getTimeDelayHelper().setStartTimeTNT();
        }
        this.intermissionEnableListener.notifyIntermission(enabled);
    }
    

    bool isEnabled()
    {
        return this.enabled;
    }
}

