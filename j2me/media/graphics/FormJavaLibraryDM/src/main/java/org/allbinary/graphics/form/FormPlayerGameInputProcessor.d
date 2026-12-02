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
module org_allbinary_graphics_form_FormPlayerGameInputProcessor;

import jall;
static import org_allbinary_canvas_Processor;
static import org_allbinary_game_input_PlayerGameInputCompositeInterface;

class FormPlayerGameInputProcessor : org_allbinary_canvas_Processor.Processor
{
    alias Processor = org_allbinary_canvas_Processor.Processor;
    alias PlayerGameInputCompositeInterface = org_allbinary_game_input_PlayerGameInputCompositeInterface.PlayerGameInputCompositeInterface;
    private PlayerGameInputCompositeInterface playerGameInputCompositeInterface;
    static if (__traits(hasMember, org_allbinary_canvas_Processor.Processor, "process") && __traits(getOverloads, org_allbinary_canvas_Processor.Processor, "process").length > 0) alias process = org_allbinary_canvas_Processor.Processor.process;
    

    this(PlayerGameInputCompositeInterface playerGameInputCompositeInterface)
    {
        this.playerGameInputCompositeInterface = playerGameInputCompositeInterface;
    }
    

    override void process()
    {
        this.playerGameInputCompositeInterface.getPlayerGameInput().update();
    }
}

