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
module org_allbinary_game_ag_ai_StopAtEdgeAI;

import jall;
static import org_allbinary_game_ai_BasicAI;
static import org_allbinary_game_input_GameInput;
static import org_allbinary_game_physics_velocity_BasicVelocityProperties;
static import org_allbinary_game_physics_velocity_VelocityInterfaceCompositeInterface;
static import org_allbinary_graphics_displayable_DisplayInfoSingleton;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_layer_AllBinaryLayerManager;

class StopAtEdgeAI : org_allbinary_game_ai_BasicAI.BasicAI
{
    alias BasicAI = org_allbinary_game_ai_BasicAI.BasicAI;
    alias GameInput = org_allbinary_game_input_GameInput.GameInput;
    alias BasicVelocityProperties = org_allbinary_game_physics_velocity_BasicVelocityProperties.BasicVelocityProperties;
    alias VelocityInterfaceCompositeInterface = org_allbinary_game_physics_velocity_VelocityInterfaceCompositeInterface.VelocityInterfaceCompositeInterface;
    alias DisplayInfoSingleton = org_allbinary_graphics_displayable_DisplayInfoSingleton.DisplayInfoSingleton;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    static if (__traits(hasMember, org_allbinary_game_ai_BasicAI.BasicAI, "processAI") && __traits(getOverloads, org_allbinary_game_ai_BasicAI.BasicAI, "processAI").length > 0) alias processAI = org_allbinary_game_ai_BasicAI.BasicAI.processAI;
    

    this(AllBinaryLayer ownerLayerInterface, GameInput gameInput)
    {
        super(ownerLayerInterface, gameInput);
    }
    

    override void processAI(AllBinaryLayerManager allBinaryLayerManager)
    {
        AllBinaryLayer ownerLayerInterface = this.getOwnerLayerInterface();
        VelocityInterfaceCompositeInterface velocityInterfaceCompositeInterface = (jcast!(VelocityInterfaceCompositeInterface)(ownerLayerInterface));
        BasicVelocityProperties velocityProperties = velocityInterfaceCompositeInterface.getVelocityProperties();
        int x = ownerLayerInterface.getXP();
        int y = ownerLayerInterface.getYP();
        int x2 = ownerLayerInterface.getX2();
        int y2 = ownerLayerInterface.getY2();
        int width = ownerLayerInterface.getWidth();
        int height = ownerLayerInterface.getHeight();
        DisplayInfoSingleton displayInfo = DisplayInfoSingleton.getInstance();
        if (x2 + velocityProperties.getVelocityXBasicDecimalP().getScaled() > displayInfo.getLastWidth()) {
            ownerLayerInterface.setPosition(displayInfo.getLastWidth() - width, y, ownerLayerInterface.getZP());
            velocityProperties.getVelocityYBasicDecimalP().setint(0);
        }
        if (y2 + velocityProperties.getVelocityYBasicDecimalP().getScaled() > displayInfo.getLastHeight()) {
            ownerLayerInterface.setPosition(x, displayInfo.getLastHeight() - height, ownerLayerInterface.getZP());
            velocityProperties.getVelocityXBasicDecimalP().setint(0);
        }
        if (x + velocityProperties.getVelocityXBasicDecimalP().getScaled() < 0) {
            ownerLayerInterface.setPosition(0, y, ownerLayerInterface.getZP());
            velocityProperties.getVelocityYBasicDecimalP().setint(0);
        }
        if (y + velocityProperties.getVelocityYBasicDecimalP().getScaled() < 0) {
            ownerLayerInterface.setPosition(x, 0, ownerLayerInterface.getZP());
            velocityProperties.getVelocityXBasicDecimalP().setint(0);
        }
    }
}

