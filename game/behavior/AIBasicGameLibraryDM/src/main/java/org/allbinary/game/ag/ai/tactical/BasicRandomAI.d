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
module org_allbinary_game_ag_ai_tactical_BasicRandomAI;

import jall;
static import javax_microedition_lcdui_Canvas;
static import org_allbinary_game_ai_BasicAI;
static import org_allbinary_game_ag_ai_InputProbability;
static import org_allbinary_game_input_GameInput;
static import org_allbinary_game_rand_MyRandomFactory;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_logic_util_visitor_Visitor;
static import org_allbinary_time_GameTickTimeDelayHelperFactory;

class BasicRandomAI : org_allbinary_game_ai_BasicAI.BasicAI
{
    alias Canvas = javax_microedition_lcdui_Canvas.Canvas;
    alias BasicAI = org_allbinary_game_ai_BasicAI.BasicAI;
    alias InputProbability = org_allbinary_game_ag_ai_InputProbability.InputProbability;
    alias GameInput = org_allbinary_game_input_GameInput.GameInput;
    alias MyRandomFactory = org_allbinary_game_rand_MyRandomFactory.MyRandomFactory;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias Visitor = org_allbinary_logic_util_visitor_Visitor.Visitor;
    alias GameTickTimeDelayHelperFactory = org_allbinary_time_GameTickTimeDelayHelperFactory.GameTickTimeDelayHelperFactory;
    private int i_random = 0;
    private InputProbability inputProbability;
    private Visitor visitor;
    private int[] keyArray;
    private MyRandomFactory myRandomFactory;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_BasicRandomAI()
{
    this.keyArray = jtyped(cast(int[])[Canvas.UP, Canvas.DOWN, Canvas.LEFT, Canvas.RIGHT, Canvas.KEY_NUM1, Canvas.KEY_NUM7, Canvas.KEY_NUM9]);
    this.myRandomFactory = MyRandomFactory.getInstance();
}
    static if (__traits(hasMember, org_allbinary_game_ai_BasicAI.BasicAI, "processAI") && __traits(getOverloads, org_allbinary_game_ai_BasicAI.BasicAI, "processAI").length > 0) alias processAI = org_allbinary_game_ai_BasicAI.BasicAI.processAI;
    

    this(AllBinaryLayer ownerLayerInterface, GameInput gameInput, InputProbability inputProbability, Visitor visitor)
    {
        super(ownerLayerInterface, gameInput);
        this.jfields_BasicRandomAI();
        this.inputProbability = inputProbability;
        this.visitor = visitor;
    }
    

    override void processAI(AllBinaryLayerManager allBinaryLayerManager)
    {
        if (this.inputProbability.getTimeDelayHelper().isTime(GameTickTimeDelayHelperFactory.getInstance().startTime)) {
            this.i_random = this.myRandomFactory.getAbsoluteNextInt(this.inputProbability.getMax());
            bool repeat = false;
            Integer[] repeatLikelyhoodIntegerArray = this.inputProbability.getRepeatLikelyhoodIntegerArray();
            if (this.getLastKey() != -1 && repeatLikelyhoodIntegerArray[this.getLastKey()].intValue() >= this.i_random) {
                repeat = true;
            }
            if (!repeat) {
                Integer[][] likelyhoodIntegerArray = this.inputProbability.getLikelyhoodIntegerArray();
                this.i_random = this.myRandomFactory.getAbsoluteNextInt(this.inputProbability.getMax());
                int size = cast(int) this.keyArray.length;
                Integer[] likelyhoodIntegerKeyArray;
                for (int index = 0; index < size; index++) {
                    int key = this.keyArray[index];
                    likelyhoodIntegerKeyArray = likelyhoodIntegerArray[key];
                    if (cast(int) likelyhoodIntegerArray.length >= key && likelyhoodIntegerKeyArray[0] !is null) {
                        if (this.i_random >= likelyhoodIntegerKeyArray[0].intValue() && this.i_random < likelyhoodIntegerKeyArray[1].intValue()) {
                            this.setLastKey(key);
                            break;
                        }
                    }
                }
            }
            this.visitor.visit(this);
        }
    }
}

