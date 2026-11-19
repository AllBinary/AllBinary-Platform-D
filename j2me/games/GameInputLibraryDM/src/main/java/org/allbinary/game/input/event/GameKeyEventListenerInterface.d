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
module org_allbinary_game_input_event_GameKeyEventListenerInterface;

import jall;
static import org_allbinary_game_input_event_DownGameKeyEventListenerInterface;
static import org_allbinary_game_input_event_UpGameKeyEventListenerInterface;
static import org_allbinary_game_input_event_PressGameKeyEventListenerInterface;

interface GameKeyEventListenerInterface : JObject, org_allbinary_game_input_event_DownGameKeyEventListenerInterface.DownGameKeyEventListenerInterface, org_allbinary_game_input_event_UpGameKeyEventListenerInterface.UpGameKeyEventListenerInterface, org_allbinary_game_input_event_PressGameKeyEventListenerInterface.PressGameKeyEventListenerInterface
{
    alias DownGameKeyEventListenerInterface = org_allbinary_game_input_event_DownGameKeyEventListenerInterface.DownGameKeyEventListenerInterface;
    alias UpGameKeyEventListenerInterface = org_allbinary_game_input_event_UpGameKeyEventListenerInterface.UpGameKeyEventListenerInterface;
    alias PressGameKeyEventListenerInterface = org_allbinary_game_input_event_PressGameKeyEventListenerInterface.PressGameKeyEventListenerInterface;
}

