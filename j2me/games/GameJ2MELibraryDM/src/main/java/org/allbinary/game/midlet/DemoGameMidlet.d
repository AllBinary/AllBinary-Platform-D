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
module org_allbinary_game_midlet_DemoGameMidlet;

import jall;
static import org_allbinary_game_displayable_canvas_GameCanvasRunnableInterface;
static import org_allbinary_game_layer_AllBinaryGameLayerManager;
static import org_allbinary_graphics_canvas_transition_progress_ProgressCanvas;
static import org_allbinary_graphics_canvas_transition_progress_ProgressCanvasFactory;
static import org_allbinary_logic_StdUtil;
static import org_allbinary_logic_system_security_licensing_ClientInformationFactory;
static import org_allbinary_thread_PrimaryThreadPool;
static import org_allbinary_game_displayable_canvas_NullGameCanvasRunnable;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_game_midlet_GameMidlet;
static import org_allbinary_game_midlet_DemoRunnable;
static import org_allbinary_game_midlet_CreateGameRunnable;

class DemoGameMidlet : org_allbinary_game_midlet_GameMidlet.GameMidlet
{
    alias GameCanvasRunnableInterface = org_allbinary_game_displayable_canvas_GameCanvasRunnableInterface.GameCanvasRunnableInterface;
    alias AllBinaryGameLayerManager = org_allbinary_game_layer_AllBinaryGameLayerManager.AllBinaryGameLayerManager;
    alias ProgressCanvas = org_allbinary_graphics_canvas_transition_progress_ProgressCanvas.ProgressCanvas;
    alias ProgressCanvasFactory = org_allbinary_graphics_canvas_transition_progress_ProgressCanvasFactory.ProgressCanvasFactory;
    alias StdUtil = org_allbinary_logic_StdUtil.StdUtil;
    alias ClientInformationFactory = org_allbinary_logic_system_security_licensing_ClientInformationFactory.ClientInformationFactory;
    alias PrimaryThreadPool = org_allbinary_thread_PrimaryThreadPool.PrimaryThreadPool;
    alias NullGameCanvasRunnable = org_allbinary_game_displayable_canvas_NullGameCanvasRunnable.NullGameCanvasRunnable;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias GameMidlet = org_allbinary_game_midlet_GameMidlet.GameMidlet;
    alias DemoRunnable = org_allbinary_game_midlet_DemoRunnable.DemoRunnable;
    alias CreateGameRunnable = org_allbinary_game_midlet_CreateGameRunnable.CreateGameRunnable;
    static if (__traits(hasMember, org_allbinary_game_midlet_GameMidlet.GameMidlet, "setDemo") && __traits(getOverloads, org_allbinary_game_midlet_GameMidlet.GameMidlet, "setDemo").length > 0) alias setDemo = org_allbinary_game_midlet_GameMidlet.GameMidlet.setDemo;
    static if (__traits(hasMember, org_allbinary_game_midlet_GameMidlet.GameMidlet, "createGame") && __traits(getOverloads, org_allbinary_game_midlet_GameMidlet.GameMidlet, "createGame").length > 0) alias createGame = org_allbinary_game_midlet_GameMidlet.GameMidlet.createGame;
    

    this(ClientInformationFactory clientInformationFactory)
    {
        super(clientInformationFactory);
    }
    

    bool isContinue()
    {
        ABHashtable hashtable = this.getStartStateHashtable();
        if (hashtable !is null && hashtable.size() > 0) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    int getHighestLevel()
    {
        return 1;
    }
    

    GameCanvasRunnableInterface createDemoGameCanvasRunnableInterface()
    {
        this.logUtil.putF(this.commonStrings.NOT_IMPLEMENTED, this, this.commonStrings.CREATE);
        return NullGameCanvasRunnable.NULL_GAME_CANVAS_RUNNABLE;
    }
    

    GameCanvasRunnableInterface createGameCanvasRunnable(AllBinaryGameLayerManager allBinaryGameLayerManager)
    {
        throw jthrowable(new JException(this.commonStrings.NOT_IMPLEMENTED));
    }
    

    GameCanvasRunnableInterface createGameCanvasRunnableInterface()
    {
        return this.createGameCanvasRunnable(this.createGameLayerManager());
    }
    

    void demoSetup()
    {
    }
    

    void postDemoSetup()
    {
    }
    

    override void setDemo()
    {
        this.logUtil.putF(this.commonStrings.START, this, "setDemo");
        ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
        progressCanvas.start();
        PrimaryThreadPool.getInstance().runTask(new DemoRunnable(this));
    }
    

    override void createGame()
    {
        string CREATE_GAME = "createGame";
        this.logUtil.putF(this.commonStrings.START, this, CREATE_GAME);
        ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
        progressCanvas.start();
        ABHashtable hashtable = this.getStartStateHashtable();
        this.setStartStateHashtable(StdUtil.getInstance().NULL_TABLE);
        PrimaryThreadPool.getInstance().runTask(new CreateGameRunnable(this, hashtable));
        this.logUtil.putF(this.commonStrings.END, this, CREATE_GAME);
    }
    

    bool isReady()
    {
        return true;
    }
}

