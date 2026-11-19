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
module org_allbinary_game_combat_destroy_event_DestroyEventFactory;

import jall;
static import org_allbinary_game_displayable_canvas_AllBinaryGameCanvas;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_logic_util_event_AllBinaryEventObjectFactoryInterface;
static import org_allbinary_game_combat_destroy_event_DestroyedEvent;

class DestroyEventFactory : JObjectBase, org_allbinary_logic_util_event_AllBinaryEventObjectFactoryInterface.AllBinaryEventObjectFactoryInterface
{
    alias AllBinaryGameCanvas = org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias AllBinaryEventObjectFactoryInterface = org_allbinary_logic_util_event_AllBinaryEventObjectFactoryInterface.AllBinaryEventObjectFactoryInterface;
    alias DestroyedEvent = org_allbinary_game_combat_destroy_event_DestroyedEvent.DestroyedEvent;
    private AllBinaryGameCanvas combatGameCanvas;
    

    this(AllBinaryGameCanvas combatGameCanvas)
    {
        this.combatGameCanvas = combatGameCanvas;
    }
    

    AllBinaryEventObject getInstance()
    {
        return new DestroyedEvent(this.combatGameCanvas);
    }
}

