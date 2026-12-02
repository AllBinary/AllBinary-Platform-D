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
module org_allbinary_game_ag_ai_MultiKeyPressesAI;

import jall;
static import org_allbinary_game_input_GameInput;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_time_GameTickTimeDelayHelper;
static import org_allbinary_time_GameTickTimeDelayHelperFactory;
static import org_allbinary_time_TimeDelayHelper;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_game_ag_ai_KeyPressesAI;

class MultiKeyPressesAI : org_allbinary_game_ag_ai_KeyPressesAI.KeyPressesAI
{
    alias GameInput = org_allbinary_game_input_GameInput.GameInput;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias GameTickTimeDelayHelper = org_allbinary_time_GameTickTimeDelayHelper.GameTickTimeDelayHelper;
    alias GameTickTimeDelayHelperFactory = org_allbinary_time_GameTickTimeDelayHelperFactory.GameTickTimeDelayHelperFactory;
    alias TimeDelayHelper = org_allbinary_time_TimeDelayHelper.TimeDelayHelper;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias KeyPressesAI = org_allbinary_game_ag_ai_KeyPressesAI.KeyPressesAI;
    private TimeDelayHelper toggleTimeHelper;
    private GameTickTimeDelayHelper gameTickTimeDelayHelper;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_MultiKeyPressesAI()
{
    this.toggleTimeHelper = new TimeDelayHelper(600);
    this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();
}
    static if (__traits(hasMember, org_allbinary_game_ag_ai_KeyPressesAI.KeyPressesAI, "processAI") && __traits(getOverloads, org_allbinary_game_ag_ai_KeyPressesAI.KeyPressesAI, "processAI").length > 0) alias processAI = org_allbinary_game_ag_ai_KeyPressesAI.KeyPressesAI.processAI;
    static if (__traits(hasMember, org_allbinary_game_ag_ai_KeyPressesAI.KeyPressesAI, "toggle") && __traits(getOverloads, org_allbinary_game_ag_ai_KeyPressesAI.KeyPressesAI, "toggle").length > 0) alias toggle = org_allbinary_game_ag_ai_KeyPressesAI.KeyPressesAI.toggle;
    static if (__traits(hasMember, org_allbinary_game_ag_ai_KeyPressesAI.KeyPressesAI, "disable") && __traits(getOverloads, org_allbinary_game_ag_ai_KeyPressesAI.KeyPressesAI, "disable").length > 0) alias disable = org_allbinary_game_ag_ai_KeyPressesAI.KeyPressesAI.disable;
    static if (__traits(hasMember, org_allbinary_game_ag_ai_KeyPressesAI.KeyPressesAI, "enable") && __traits(getOverloads, org_allbinary_game_ag_ai_KeyPressesAI.KeyPressesAI, "enable").length > 0) alias enable = org_allbinary_game_ag_ai_KeyPressesAI.KeyPressesAI.enable;
    

    this(ABHashtable hashtable, AllBinaryLayer ownerLayerInterface, GameInput gameInput)
    {
        super(hashtable, ownerLayerInterface, gameInput);
        this.jfields_MultiKeyPressesAI();
        this.update();
    }
    

    override void processAI(AllBinaryLayerManager allBinaryLayerManager)
    {
    }
    

    private void update()
    {
        GameInput gameInput = this.getGameInput();
        Integer[] keys = this.keys;
        int size = cast(int) keys.length;
        if (this.isOn()) {
            for (int index = 0; index < size; index++) {
                int key = keys[index].intValue();
                if (key != -1) {
                    gameInput.add(this.gameKeyEventFactory.getInstanceForKey(this, key));
                }
            }
        } else {
            for (int index = 0; index < size; index++) {
                int key = keys[index].intValue();
                if (key != -1) {
                    gameInput.addForRemoval(this.gameKeyEventFactory.getInstanceForKey(this, key));
                }
            }
        }
    }
    

    override void toggle()
    {
        if (this.toggleTimeHelper.isTime(this.gameTickTimeDelayHelper.startTime)) {
            super.toggle();
            this.update();
        }
    }
    

    override void disable()
    {
        if (this.toggleTimeHelper.isTime(this.gameTickTimeDelayHelper.startTime)) {
            super.disable();
            this.update();
        }
    }
    

    override void enable()
    {
        if (this.toggleTimeHelper.isTime(this.gameTickTimeDelayHelper.startTime)) {
            super.enable();
            this.update();
        }
    }
}

