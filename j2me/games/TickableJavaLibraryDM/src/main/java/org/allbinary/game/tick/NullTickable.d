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
module org_allbinary_game_tick_NullTickable;

import jall;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_game_tick_TickableInterface;

class NullTickable : JObjectBase, org_allbinary_game_tick_TickableInterface.TickableInterface
{
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias TickableInterface = org_allbinary_game_tick_TickableInterface.TickableInterface;
    private string NAME = "NulLTickable";
    private static __gshared NullTickable jcell_SINGLETON;
    private static ref NullTickable SINGLETON() { jclinit(); return jcell_SINGLETON; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_SINGLETON = new NullTickable();
}
    

    static NullTickable getInstance()
    {
        return NullTickable.SINGLETON;
    }
    

    void processTick(AllBinaryLayerManager allBinaryLayerManager)
    {
    }
    

    string getName()
    {
        return this.NAME;
    }
}

