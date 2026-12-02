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
module org_allbinary_game_ag_ai_scroller_RandomPatrolAI;

import jall;
static import javax_microedition_lcdui_Canvas;
static import org_allbinary_game_input_GameInput;
static import org_allbinary_game_rand_MyRandomFactory;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_game_ag_ai_scroller_BasePatrolAI;

class RandomPatrolAI : org_allbinary_game_ag_ai_scroller_BasePatrolAI.BasePatrolAI
{
    alias Canvas = javax_microedition_lcdui_Canvas.Canvas;
    alias GameInput = org_allbinary_game_input_GameInput.GameInput;
    alias MyRandomFactory = org_allbinary_game_rand_MyRandomFactory.MyRandomFactory;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias BasePatrolAI = org_allbinary_game_ag_ai_scroller_BasePatrolAI.BasePatrolAI;
    private bool changedDirection = true;
    static if (__traits(hasMember, org_allbinary_game_ag_ai_scroller_BasePatrolAI.BasePatrolAI, "processAI") && __traits(getOverloads, org_allbinary_game_ag_ai_scroller_BasePatrolAI.BasePatrolAI, "processAI").length > 0) alias processAI = org_allbinary_game_ag_ai_scroller_BasePatrolAI.BasePatrolAI.processAI;
    static if (__traits(hasMember, org_allbinary_game_ag_ai_scroller_BasePatrolAI.BasePatrolAI, "nextDirection") && __traits(getOverloads, org_allbinary_game_ag_ai_scroller_BasePatrolAI.BasePatrolAI, "nextDirection").length > 0) alias nextDirection = org_allbinary_game_ag_ai_scroller_BasePatrolAI.BasePatrolAI.nextDirection;
    

    this(ABHashtable hashtable, AllBinaryLayer ownerLayerInterface, GameInput gameInput)
    {
        super(hashtable, ownerLayerInterface, gameInput);
        this.updateRandomDistance();
    }
    

    private void updateRandomDistance()
    {
        this.currentDistance = MyRandomFactory.getInstance().getAbsoluteNextInt(this.maxDistance.intValue());
    }
    

    override void processAI(AllBinaryLayerManager allBinaryLayerManager)
    {
        super.update();
        super.processKeyAI(this.keyDirection);
        if (this.changedDirection) {
            super.processKeyAI(Canvas.KEY_NUM1);
            this.updateRandomDistance();
            this.changedDirection = false;
        }
    }
    

    override void nextDirection()
    {
        super.nextDirection();
        this.changedDirection = true;
    }
}

