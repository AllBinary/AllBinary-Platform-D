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
module org_allbinary_game_displayable_canvas_GameCanvasRunnableInterface;

import jall;
static import javax_microedition_lcdui_CommandListener;
static import javax_microedition_lcdui_ItemStateListener;
static import org_allbinary_game_state_GameStateCompositeInterface;
static import org_allbinary_graphics_paint_PaintableInterface;
static import org_allbinary_thread_RunnableInterface;
static import org_allbinary_util_ABHashtable;

interface GameCanvasRunnableInterface : JObject, org_allbinary_thread_RunnableInterface.RunnableInterface, org_allbinary_graphics_paint_PaintableInterface.PaintableInterface, javax_microedition_lcdui_ItemStateListener.ItemStateListener, org_allbinary_game_state_GameStateCompositeInterface.GameStateCompositeInterface
{
    alias CommandListener = javax_microedition_lcdui_CommandListener.CommandListener;
    alias ItemStateListener = javax_microedition_lcdui_ItemStateListener.ItemStateListener;
    alias GameStateCompositeInterface = org_allbinary_game_state_GameStateCompositeInterface.GameStateCompositeInterface;
    alias PaintableInterface = org_allbinary_graphics_paint_PaintableInterface.PaintableInterface;
    alias RunnableInterface = org_allbinary_thread_RunnableInterface.RunnableInterface;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    string getTitle();
    bool isInitialized();
    bool isPaused();
    void unPause();
    void pause();
    bool isHighScoreSubmitted();
    void setHighScoreSubmitted(bool highScoreSubmitted);
    void processGameOver();
    bool isGameOver();
    void initCommands(CommandListener cmdListener);
    ABHashtable getCurrentStateHashtable();
    ABHashtable getLoadStateHashtable();
    void setLoadStateHashtable(ABHashtable hashtable);
    int getType();
}

