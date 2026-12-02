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
module org_allbinary_game_ag_ai_KeyPressesAI;

import jall;
static import org_allbinary_game_input_GameInput;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_util_HashtableUtil;
static import org_allbinary_game_ai_BasicAI;
static import org_allbinary_util_ABHashtable;

class KeyPressesAI : org_allbinary_game_ai_BasicAI.BasicAI
{
    alias GameInput = org_allbinary_game_input_GameInput.GameInput;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias HashtableUtil = org_allbinary_util_HashtableUtil.HashtableUtil;
    alias BasicAI = org_allbinary_game_ai_BasicAI.BasicAI;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    private bool on = true;
    Integer[] keys;
    static if (__traits(hasMember, org_allbinary_game_ai_BasicAI.BasicAI, "processAI") && __traits(getOverloads, org_allbinary_game_ai_BasicAI.BasicAI, "processAI").length > 0) alias processAI = org_allbinary_game_ai_BasicAI.BasicAI.processAI;
    

    this(ABHashtable hashtable, AllBinaryLayer ownerLayerInterface, GameInput gameInput)
    {
        super(ownerLayerInterface, gameInput);
        this.keys = new Integer[](hashtable.size());
        JObject[] objectArray = HashtableUtil.getInstance().getKeysAsArray(hashtable);
        int size = cast(int) objectArray.length;
        for (int index = 0; index < size; index++) {
            this.keys[index] = jcast!(Integer)(hashtable.get(objectArray[index]));
        }
    }
    

    override void processAI(AllBinaryLayerManager allBinaryLayerManager)
    {
        if (this.on) {
            for (int index = 0; index < cast(int) this.keys.length; index++) {
                super.processKeyAI(this.keys[index].intValue());
            }
        }
    }
    

    void toggle()
    {
        if (this.isOn()) {
            this.setOn(false);
        } else {
            this.setOn(true);
        }
    }
    

    void disable()
    {
        this.setOn(false);
    }
    

    void enable()
    {
        this.setOn(true);
    }
    

    private void setOn(bool on)
    {
        this.on = on;
    }
    

    bool isOn()
    {
        return this.on;
    }
}

