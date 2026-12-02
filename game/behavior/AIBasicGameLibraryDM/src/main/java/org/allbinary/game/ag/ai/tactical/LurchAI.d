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
module org_allbinary_game_ag_ai_tactical_LurchAI;

import jall;
static import javax_microedition_lcdui_Canvas;
static import org_allbinary_game_ai_BasicAI;
static import org_allbinary_game_input_GameInput;
static import org_allbinary_graphics_displayable_DisplayInfoSingleton;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_layer_AllBinaryLayerManager;

class LurchAI : org_allbinary_game_ai_BasicAI.BasicAI
{
    alias Canvas = javax_microedition_lcdui_Canvas.Canvas;
    alias BasicAI = org_allbinary_game_ai_BasicAI.BasicAI;
    alias GameInput = org_allbinary_game_input_GameInput.GameInput;
    alias DisplayInfoSingleton = org_allbinary_graphics_displayable_DisplayInfoSingleton.DisplayInfoSingleton;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    int currentRelativeAngle = 0;
    private int currentSpeed;
    static if (__traits(hasMember, org_allbinary_game_ai_BasicAI.BasicAI, "processAI") && __traits(getOverloads, org_allbinary_game_ai_BasicAI.BasicAI, "processAI").length > 0) alias processAI = org_allbinary_game_ai_BasicAI.BasicAI.processAI;
    

    this(AllBinaryLayer ownerLayerInterface, GameInput gameInput)
    {
        super(ownerLayerInterface, gameInput);
    }
    

    override void processAI(AllBinaryLayerManager allBinaryLayerManager)
    {
        if (this.currentSpeed == -1) {
            this.currentSpeed = 5;
        } else {
            this.currentSpeed = -1;
        }
        AllBinaryLayer ownerLayerInterface = this.getOwnerLayerInterface();
        int x = ownerLayerInterface.getXP();
        if (ownerLayerInterface.getXP() - this.currentSpeed <= 0) {
            this.reverse();
            this.drop();
        }
        if (ownerLayerInterface.getX2() + this.currentSpeed > DisplayInfoSingleton.getInstance().getLastWidth()) {
            this.reverse();
            this.accelerate();
            this.drop();
        }
        if (this.currentRelativeAngle == 0) {
            x += this.currentSpeed;
        } else if (this.currentRelativeAngle == 180) {
            x -= this.currentSpeed;
        }
        ownerLayerInterface.setPosition(x, ownerLayerInterface.getYP(), ownerLayerInterface.getZP());
        if (this.currentRelativeAngle == 0) {
            super.processKeyAI(Canvas.KEY_NUM0);
        } else if (this.currentRelativeAngle == 180) {
            super.processKeyAI(Canvas.KEY_POUND);
        }
    }
    

    void reverse()
    {
        if (this.currentRelativeAngle == 180) {
            this.currentRelativeAngle = 0;
        } else if (this.currentRelativeAngle == 0) {
            this.currentRelativeAngle = 180;
        }
    }
    

    private void accelerate()
    {
        if (this.currentSpeed < 20) {
            this.currentSpeed++;
        }
    }
    

    private void drop()
    {
        AllBinaryLayer ownerLayerInterface = this.getOwnerLayerInterface();
        int y = ownerLayerInterface.getYP();
        if (ownerLayerInterface.getY2() + ownerLayerInterface.getHeight() > DisplayInfoSingleton.getInstance().getLastHeight()) {
            y = 0;
        } else {
            y += ownerLayerInterface.getHeight() + 1;
        }
        ownerLayerInterface.setPosition(ownerLayerInterface.getXP(), y, ownerLayerInterface.getZP());
    }
}

