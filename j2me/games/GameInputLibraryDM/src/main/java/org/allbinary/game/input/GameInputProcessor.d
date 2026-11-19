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
module org_allbinary_game_input_GameInputProcessor;

import jall;
static import org_allbinary_game_input_event_GameKeyEvent;
static import org_allbinary_layer_AllBinaryLayerManager;

class GameInputProcessor : JObjectBase
{
    alias GameKeyEvent = org_allbinary_game_input_event_GameKeyEvent.GameKeyEvent;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    private static __gshared GameInputProcessor jcell_instance;
    private static ref GameInputProcessor instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GameInputProcessor();
}
    

    static GameInputProcessor getInstance()
    {
        return GameInputProcessor.instance;
    }
    

    this()
    {
    }
    

    void processEvent(AllBinaryLayerManager allbinaryLayerManager, GameKeyEvent gameKeyEvent)
    {
    }
    

    void processReleasedEvent(AllBinaryLayerManager allbinaryLayerManager, GameKeyEvent gameKeyEvent)
    {
    }
    

    void processAnalog(AllBinaryLayerManager allbinaryLayerManager, GameKeyEvent gameKeyEvent, int analogValue)
    {
    }
    

    void process(AllBinaryLayerManager allbinaryLayerManager, Integer keyAsInteger)
    {
    }
    

    void processReleased(AllBinaryLayerManager allbinaryLayerManager, Integer keyAsInteger)
    {
    }
}

