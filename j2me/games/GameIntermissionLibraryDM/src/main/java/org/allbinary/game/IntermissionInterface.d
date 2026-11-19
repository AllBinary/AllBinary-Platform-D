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
module org_allbinary_game_IntermissionInterface;

import jall;
static import org_allbinary_time_TimeDelayHelper;
static import org_allbinary_game_IntermissionEnableListenerInterface;

interface IntermissionInterface : JObject
{
    alias TimeDelayHelper = org_allbinary_time_TimeDelayHelper.TimeDelayHelper;
    alias IntermissionEnableListenerInterface = org_allbinary_game_IntermissionEnableListenerInterface.IntermissionEnableListenerInterface;
    TimeDelayHelper getTimeDelayHelper();
    bool isEnabled();
    void setEnabled(bool value);
    void setListener(IntermissionEnableListenerInterface enableListener);
}

