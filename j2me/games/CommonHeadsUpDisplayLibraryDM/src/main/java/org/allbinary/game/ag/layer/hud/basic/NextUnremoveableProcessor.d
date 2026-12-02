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
module org_allbinary_game_ag_layer_hud_basic_NextUnremoveableProcessor;

import jall;
static import org_allbinary_canvas_Processor;
static import org_allbinary_game_ag_layer_hud_basic_PlayerGameNotificationHud;

class NextUnremoveableProcessor : org_allbinary_canvas_Processor.Processor
{
    alias Processor = org_allbinary_canvas_Processor.Processor;
    alias PlayerGameNotificationHud = org_allbinary_game_ag_layer_hud_basic_PlayerGameNotificationHud.PlayerGameNotificationHud;
    private PlayerGameNotificationHud updateMeasurementProcessor;
    static if (__traits(hasMember, org_allbinary_canvas_Processor.Processor, "process") && __traits(getOverloads, org_allbinary_canvas_Processor.Processor, "process").length > 0) alias process = org_allbinary_canvas_Processor.Processor.process;
    

    this(PlayerGameNotificationHud updateMeasurementProcessor)
    {
        this.updateMeasurementProcessor = updateMeasurementProcessor;
    }
    

    override void process()
    {
        this.updateMeasurementProcessor.setNextUnremoveableProcess();
    }
}

