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
module org_allbinary_game_ag_ai_scroller_TimedFireAI;

import jall;
static import javax_microedition_lcdui_Canvas;
static import org_allbinary_game_ai_BasicAI;
static import org_allbinary_game_input_GameInput;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_logic_math_SmallIntegerSingletonFactory;
static import org_allbinary_time_GameTickTimeDelayHelperFactory;
static import org_allbinary_time_TimeDelayHelper;
static import org_allbinary_game_ag_ai_scroller_TimeFiredInterface;

class TimedFireAI : org_allbinary_game_ai_BasicAI.BasicAI
{
    alias Canvas = javax_microedition_lcdui_Canvas.Canvas;
    alias BasicAI = org_allbinary_game_ai_BasicAI.BasicAI;
    alias GameInput = org_allbinary_game_input_GameInput.GameInput;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias SmallIntegerSingletonFactory = org_allbinary_logic_math_SmallIntegerSingletonFactory.SmallIntegerSingletonFactory;
    alias GameTickTimeDelayHelperFactory = org_allbinary_time_GameTickTimeDelayHelperFactory.GameTickTimeDelayHelperFactory;
    alias TimeDelayHelper = org_allbinary_time_TimeDelayHelper.TimeDelayHelper;
    alias TimeFiredInterface = org_allbinary_game_ag_ai_scroller_TimeFiredInterface.TimeFiredInterface;
    TimeDelayHelper maxFireDelayTimeHelper;
    private int delay;
    private static __gshared Integer jcell_TIME;
    static ref Integer TIME() { jclinit(); return jcell_TIME; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_TIME = SmallIntegerSingletonFactory.getInstance().getAt(1);
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_TimedFireAI()
{
    this.maxFireDelayTimeHelper = new TimeDelayHelper(0);
}
    static if (__traits(hasMember, org_allbinary_game_ai_BasicAI.BasicAI, "processAI") && __traits(getOverloads, org_allbinary_game_ai_BasicAI.BasicAI, "processAI").length > 0) alias processAI = org_allbinary_game_ai_BasicAI.BasicAI.processAI;
    

    this(int delay, AllBinaryLayer ownerLayerInterface, GameInput gameInput)
    {
        super(ownerLayerInterface, gameInput);
        this.jfields_TimedFireAI();
        this.delay = delay;
    }
    

    override void processAI(AllBinaryLayerManager allBinaryLayerManager)
    {
        TimeFiredInterface timeFiredInterface = jcast!(TimeFiredInterface)(this.getOwnerLayerInterface());
        if (this.maxFireDelayTimeHelper.isTime(GameTickTimeDelayHelperFactory.getInstance().startTime) && timeFiredInterface.getLastFireTime() + this.maxFireDelayTimeHelper.delay < this.maxFireDelayTimeHelper.getStartTime()) {
            super.processKeyAI(Canvas.KEY_NUM1);
            this.maxFireDelayTimeHelper.delay = this.delay;
        }
    }
}

