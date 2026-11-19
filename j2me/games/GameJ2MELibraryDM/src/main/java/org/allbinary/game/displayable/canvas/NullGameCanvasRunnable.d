/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
module org_allbinary_game_displayable_canvas_NullGameCanvasRunnable;

import jall;
static import javax_microedition_lcdui_CommandListener;
static import javax_microedition_lcdui_Graphics;
static import javax_microedition_lcdui_Item;
static import org_allbinary_game_state_GameState;
static import org_allbinary_game_state_GameStateFactory;
static import org_allbinary_logic_StdUtil;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_game_displayable_canvas_GameCanvasRunnableInterface;

class NullGameCanvasRunnable : JObjectBase, org_allbinary_game_displayable_canvas_GameCanvasRunnableInterface.GameCanvasRunnableInterface
{
    alias CommandListener = javax_microedition_lcdui_CommandListener.CommandListener;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Item = javax_microedition_lcdui_Item.Item;
    alias GameState = org_allbinary_game_state_GameState.GameState;
    alias GameStateFactory = org_allbinary_game_state_GameStateFactory.GameStateFactory;
    alias StdUtil = org_allbinary_logic_StdUtil.StdUtil;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias GameCanvasRunnableInterface = org_allbinary_game_displayable_canvas_GameCanvasRunnableInterface.GameCanvasRunnableInterface;
    GameStateFactory gameStateFactory;
    private static __gshared NullGameCanvasRunnable jcell_NULL_GAME_CANVAS_RUNNABLE;
    static ref NullGameCanvasRunnable NULL_GAME_CANVAS_RUNNABLE() { jclinit(); return jcell_NULL_GAME_CANVAS_RUNNABLE; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_GAME_CANVAS_RUNNABLE = new NullGameCanvasRunnable();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_NullGameCanvasRunnable()
{
    this.gameStateFactory = GameStateFactory.getInstance();
}

this()
{
    this.jfields_NullGameCanvasRunnable();
}
    

    string getTitle()
    {
        return StringUtil.getInstance().EMPTY_STRING;
    }
    

    bool isInitialized()
    {
        return false;
    }
    

    bool isPaused()
    {
        return false;
    }
    

    void unPause()
    {
    }
    

    void pause()
    {
    }
    

    bool isHighScoreSubmitted()
    {
        return false;
    }
    

    void setHighScoreSubmitted(bool highScoreSubmitted)
    {
    }
    

    void processGameOver()
    {
    }
    

    bool isGameOver()
    {
        return false;
    }
    

    void initCommands(CommandListener cmdListener)
    {
    }
    

    ABHashtable getCurrentStateHashtable()
    {
        return StdUtil.getInstance().NULL_TABLE;
    }
    

    ABHashtable getLoadStateHashtable()
    {
        return StdUtil.getInstance().NULL_TABLE;
    }
    

    void setLoadStateHashtable(ABHashtable hashtable)
    {
    }
    

    int getType()
    {
        return -1;
    }
    

    void setGameState(GameState gameState)
    {
    }
    

    GameState getGameState()
    {
        return this.gameStateFactory.NO_GAME_STATE;
    }
    

    void itemStateChanged(Item item)
    {
    }
    

    void paint(Graphics graphics)
    {
    }
    

    void paintThreed(Graphics graphics)
    {
    }
    

    bool isRunning()
    {
        return false;
    }
    

    void setRunning(bool isRunning)
    {
    }
    

    void setThread(Thread thread)
    {
    }
    

    void run()
    {
    }
}

