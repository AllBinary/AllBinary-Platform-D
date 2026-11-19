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
module org_allbinary_game_init_GameInitializationInterface;

import jall;
static import javax_microedition_lcdui_CommandListener;
static import org_allbinary_logic_system_security_licensing_AbeClientInformationInterface;

interface GameInitializationInterface : JObject
{
    alias CommandListener = javax_microedition_lcdui_CommandListener.CommandListener;
    alias AbeClientInformationInterface = org_allbinary_logic_system_security_licensing_AbeClientInformationInterface.AbeClientInformationInterface;
    void init_(AbeClientInformationInterface abeClientInformation, CommandListener commandListener, int level);
}

