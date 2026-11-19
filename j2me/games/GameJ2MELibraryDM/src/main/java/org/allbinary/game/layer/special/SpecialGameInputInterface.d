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
module org_allbinary_game_layer_special_SpecialGameInputInterface;

import jall;
static import org_allbinary_game_input_event_GameKeyEvent;
static import org_allbinary_graphics_paint_PaintableInterface;
static import org_allbinary_layer_AllBinaryLayerManager;

interface SpecialGameInputInterface : JObject, org_allbinary_graphics_paint_PaintableInterface.PaintableInterface
{
    alias GameKeyEvent = org_allbinary_game_input_event_GameKeyEvent.GameKeyEvent;
    alias PaintableInterface = org_allbinary_graphics_paint_PaintableInterface.PaintableInterface;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    void up();
    void down();
    void right();
    void left();
    void strafeLeft();
    void strafeRight();
    void fire(AllBinaryLayerManager layerManager, GameKeyEvent gameKeyEvent);
    void special1(AllBinaryLayerManager layerManager, GameKeyEvent gameKeyEvent);
    void special2(AllBinaryLayerManager layerManager, GameKeyEvent gameKeyEvent);
    void special3(AllBinaryLayerManager layerManager, GameKeyEvent gameKeyEvent);
    void special4(AllBinaryLayerManager layerManager, GameKeyEvent gameKeyEvent);
    void special5(AllBinaryLayerManager layerManager, GameKeyEvent gameKeyEvent);
}

