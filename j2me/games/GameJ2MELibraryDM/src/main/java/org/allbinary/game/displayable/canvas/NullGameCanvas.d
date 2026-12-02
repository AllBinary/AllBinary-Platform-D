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
module org_allbinary_game_displayable_canvas_NullGameCanvas;

import jall;
static import javax_microedition_lcdui_CommandListener;
static import javax_microedition_lcdui_Graphics;
static import javax_microedition_lcdui_NullCommandListener;
static import org_allbinary_game_init_BasicBuildGameInitializerFactory;
static import org_allbinary_game_layer_AllBinaryGameLayerManager;
static import org_allbinary_game_score_NoHighScoresFactory;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_game_displayable_canvas_AllBinaryGameCanvas;

class NullGameCanvas : org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas
{
    alias CommandListener = javax_microedition_lcdui_CommandListener.CommandListener;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias NullCommandListener = javax_microedition_lcdui_NullCommandListener.NullCommandListener;
    alias BasicBuildGameInitializerFactory = org_allbinary_game_init_BasicBuildGameInitializerFactory.BasicBuildGameInitializerFactory;
    alias AllBinaryGameLayerManager = org_allbinary_game_layer_AllBinaryGameLayerManager.AllBinaryGameLayerManager;
    alias NoHighScoresFactory = org_allbinary_game_score_NoHighScoresFactory.NoHighScoresFactory;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias AllBinaryGameCanvas = org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas;
    private bool runningNull = true;
    private static __gshared JObject jcell_instance;
    private static ref JObject instance() { jclinit(); return jcell_instance; }
    enum string NO_GAME = "No Background Game";
    enum int TYPE = 1;
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = NullUtil.getInstance().NULL_OBJECT;
}
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas, "isGameOver") && __traits(getOverloads, org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas, "isGameOver").length > 0) alias isGameOver = org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas.isGameOver;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas, "setRunning") && __traits(getOverloads, org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas, "setRunning").length > 0) alias setRunning = org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas.setRunning;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas, "isRunning") && __traits(getOverloads, org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas, "isRunning").length > 0) alias isRunning = org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas.isRunning;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas, "pause") && __traits(getOverloads, org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas, "pause").length > 0) alias pause = org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas.pause;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas, "unPause") && __traits(getOverloads, org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas, "unPause").length > 0) alias unPause = org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas.unPause;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas, "initCommands") && __traits(getOverloads, org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas, "initCommands").length > 0) alias initCommands = org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas.initCommands;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas, "buildGameInit") && __traits(getOverloads, org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas, "buildGameInit").length > 0) alias buildGameInit = org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas.buildGameInit;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas, "draw") && __traits(getOverloads, org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas, "draw").length > 0) alias draw = org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas.draw;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas, "run") && __traits(getOverloads, org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas, "run").length > 0) alias run = org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas.run;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas, "getType") && __traits(getOverloads, org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas, "getType").length > 0) alias getType = org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas.getType;
    

    static NullGameCanvas createNull()
    {
        try {
            return new NullGameCanvas(AllBinaryGameLayerManager.getNullInstance());
        } catch (JException e) {
            LogUtil.getInstance().put(CommonStrings.getInstance().EXCEPTION, jbox("NullGameCanvas"), CommonStrings.getInstance().GET_INSTANCE, e);
            throw jthrowable(new JRuntimeException());
        }
        return null;
    }
    

    static NullGameCanvas getInstance()
    {
        if (NullGameCanvas.instance is NullUtil.getInstance().NULL_OBJECT) {
            NullGameCanvas.instance = NullGameCanvas.createNull();
        }
        return jcast!(NullGameCanvas)(NullGameCanvas.instance);
    }
    

    static NullGameCanvas createCanvas(AllBinaryGameLayerManager gameLayerManager)
    {
        NullGameCanvas nullGameCanvas = new NullGameCanvas(gameLayerManager);
        nullGameCanvas.setInitialized(true);
        nullGameCanvas.setTitle(NullGameCanvas.NO_GAME);
        return nullGameCanvas;
    }
    

    this(AllBinaryGameLayerManager gameLayerManager)
    {
        super(NullCommandListener.NULL_COMMAND_LISTENER, gameLayerManager, NoHighScoresFactory.getInstance(), BasicBuildGameInitializerFactory.NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY, false);
        super.setWait(1200);
    }
    

    override bool isGameOver()
    {
        return false;
    }
    

    override void setRunning(bool running)
    {
        this.runningNull = running;
    }
    

    override bool isRunning()
    {
        return this.runningNull;
    }
    

    override void pause()
    {
        this.setPaused(true);
    }
    

    override void unPause()
    {
        this.setPaused(false);
    }
    

    override void initCommands(CommandListener cmdListener)
    {
        this.removeAllCommands();
        this.setCommandListener(cmdListener);
    }
    

    override void buildGameInit(bool isProgress)
    {
    }
    

    override void draw(Graphics graphics)
    {
    }
    

    override void run()
    {
        try {
            this.logUtil.putF(this.commonStrings.START_RUNNABLE, this, this.commonStrings.RUN);
            this.logUtil.putF(this.commonStrings.END_RUNNABLE, this, this.commonStrings.RUN);
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.RUN, e);
        }
    }
    

    override int getType()
    {
        return NullGameCanvas.TYPE;
    }
}

