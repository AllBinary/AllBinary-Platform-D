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
module org_allbinary_android_input_motion_SingleAnalogControllerVisitor;

import jall;
static import org_allbinary_game_input_analog_AnalogLocationInput;
static import org_allbinary_game_input_analog_AnalogLocationInputFactory;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_android_input_motion_AnalogControllerVisitor;
static import org_allbinary_android_input_motion_AnalogLocationInputProcessor;

class SingleAnalogControllerVisitor : org_allbinary_android_input_motion_AnalogControllerVisitor.AnalogControllerVisitor
{
    alias AnalogLocationInput = org_allbinary_game_input_analog_AnalogLocationInput.AnalogLocationInput;
    alias AnalogLocationInputFactory = org_allbinary_game_input_analog_AnalogLocationInputFactory.AnalogLocationInputFactory;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias AnalogControllerVisitor = org_allbinary_android_input_motion_AnalogControllerVisitor.AnalogControllerVisitor;
    alias AnalogLocationInputProcessor = org_allbinary_android_input_motion_AnalogLocationInputProcessor.AnalogLocationInputProcessor;
    private int playerInputId;
    static if (__traits(hasMember, org_allbinary_android_input_motion_AnalogControllerVisitor.AnalogControllerVisitor, "process") && __traits(getOverloads, org_allbinary_android_input_motion_AnalogControllerVisitor.AnalogControllerVisitor, "process").length > 0) alias process = org_allbinary_android_input_motion_AnalogControllerVisitor.AnalogControllerVisitor.process;
    

    this(int playerInputId)
    {
        this.playerInputId = playerInputId;
    }
    

    override void process(AllBinaryLayerManager allbinaryLayerManager, AnalogLocationInputProcessor analogLocationInputProcessor)
    {
        AnalogLocationInput analogLocationInput = AnalogLocationInputFactory.getInstance().getInstanceForPlayer(this.playerInputId);
        analogLocationInputProcessor.process(allbinaryLayerManager, analogLocationInput);
    }
}

