/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
module org_allbinary_game_layer_capital_event_CapitalEventHandlerFactory;

import jall;
static import org_allbinary_game_identification_Group;
static import org_allbinary_game_layer_capital_event_CapitalEventHandler;

class CapitalEventHandlerFactory : JObjectBase
{
    alias Group = org_allbinary_game_identification_Group.Group;
    alias CapitalEventHandler = org_allbinary_game_layer_capital_event_CapitalEventHandler.CapitalEventHandler;
    private static __gshared CapitalEventHandler[] jcell_capitalEventHandlerArray;
    private static ref CapitalEventHandler[] capitalEventHandlerArray() { jclinit(); return jcell_capitalEventHandlerArray; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_capitalEventHandlerArray = new CapitalEventHandler[](10);
        {
        for (int index = cast(int) CapitalEventHandlerFactory.capitalEventHandlerArray.length - 1; index >= 0; index--) {
            CapitalEventHandlerFactory.capitalEventHandlerArray[index] = new CapitalEventHandler();
        }
        }
}
    
    

    static CapitalEventHandler getInstance(Group groupInterface)
    {
        int groupId = cast(int) (groupInterface.getGroupId());
        return CapitalEventHandlerFactory.capitalEventHandlerArray[groupId];
    }
    

    static void removeAll()
    {
        for (int index = cast(int) CapitalEventHandlerFactory.capitalEventHandlerArray.length - 1; index >= 0; index--) {
            CapitalEventHandlerFactory.capitalEventHandlerArray[index].removeAllListeners();
        }
    }
}

