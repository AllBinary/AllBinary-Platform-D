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
module org_allbinary_game_score_displayable_HighScoresCanvas;

import jall;
static import javax_microedition_lcdui_Command;
static import javax_microedition_lcdui_CommandListener;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_game_GameInfo;
static import org_allbinary_game_commands_GameCommandsFactory;
static import org_allbinary_game_displayable_canvas_GameCommandCanvas;
static import org_allbinary_game_layer_AllBinaryGameLayerManager;
static import org_allbinary_game_paint_ColorFillBasePaintable;
static import org_allbinary_game_paint_ColorFillPaintableFactory;
static import org_allbinary_game_score_HighScoreCommandsFactory;
static import org_allbinary_game_score_HighScores;
static import org_allbinary_game_score_HighScoresCanvasInputProcessor;
static import org_allbinary_game_score_HighScoresCanvasInputProcessorFactoryInterface;
static import org_allbinary_game_score_HighScoresFactoryInterface;
static import org_allbinary_game_score_HighScoresHelperBase;
static import org_allbinary_game_score_HighScoresPaintable;
static import org_allbinary_game_score_HighScoresResultsListener;
static import org_allbinary_game_score_NoHighScoresFactory;
static import org_allbinary_game_score_NullHighScoresSingletonFactory;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_graphics_paint_NullPaintable;
static import org_allbinary_graphics_paint_Paintable;
static import org_allbinary_graphics_paint_SimpleTextPaintable;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_thread_SecondaryThreadPool;
static import org_allbinary_game_score_displayable_HighScoreRunnable;

class HighScoresCanvas : org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas, org_allbinary_game_score_HighScoresResultsListener.HighScoresResultsListener
{
    alias Command = javax_microedition_lcdui_Command.Command;
    alias CommandListener = javax_microedition_lcdui_CommandListener.CommandListener;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias GameInfo = org_allbinary_game_GameInfo.GameInfo;
    alias GameCommandsFactory = org_allbinary_game_commands_GameCommandsFactory.GameCommandsFactory;
    alias GameCommandCanvas = org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas;
    alias AllBinaryGameLayerManager = org_allbinary_game_layer_AllBinaryGameLayerManager.AllBinaryGameLayerManager;
    alias ColorFillBasePaintable = org_allbinary_game_paint_ColorFillBasePaintable.ColorFillBasePaintable;
    alias ColorFillPaintableFactory = org_allbinary_game_paint_ColorFillPaintableFactory.ColorFillPaintableFactory;
    alias HighScoreCommandsFactory = org_allbinary_game_score_HighScoreCommandsFactory.HighScoreCommandsFactory;
    alias HighScores = org_allbinary_game_score_HighScores.HighScores;
    alias HighScoresCanvasInputProcessor = org_allbinary_game_score_HighScoresCanvasInputProcessor.HighScoresCanvasInputProcessor;
    alias HighScoresCanvasInputProcessorFactoryInterface = org_allbinary_game_score_HighScoresCanvasInputProcessorFactoryInterface.HighScoresCanvasInputProcessorFactoryInterface;
    alias HighScoresFactoryInterface = org_allbinary_game_score_HighScoresFactoryInterface.HighScoresFactoryInterface;
    alias HighScoresHelperBase = org_allbinary_game_score_HighScoresHelperBase.HighScoresHelperBase;
    alias HighScoresPaintable = org_allbinary_game_score_HighScoresPaintable.HighScoresPaintable;
    alias HighScoresResultsListener = org_allbinary_game_score_HighScoresResultsListener.HighScoresResultsListener;
    alias NoHighScoresFactory = org_allbinary_game_score_NoHighScoresFactory.NoHighScoresFactory;
    alias NullHighScoresSingletonFactory = org_allbinary_game_score_NullHighScoresSingletonFactory.NullHighScoresSingletonFactory;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias NullPaintable = org_allbinary_graphics_paint_NullPaintable.NullPaintable;
    alias Paintable = org_allbinary_graphics_paint_Paintable.Paintable;
    alias SimpleTextPaintable = org_allbinary_graphics_paint_SimpleTextPaintable.SimpleTextPaintable;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias SecondaryThreadPool = org_allbinary_thread_SecondaryThreadPool.SecondaryThreadPool;
    alias HighScoreRunnable = org_allbinary_game_score_displayable_HighScoreRunnable.HighScoreRunnable;
    private Paintable paintable;
    private HighScoreCommandsFactory highScoreCommandsFactory;
    private SimpleTextPaintable waitPaintable;
    private HighScoresPaintable highScoresPaintable;
    private HighScoresFactoryInterface highScoresFactoryInterface;
    ColorFillBasePaintable colorFillPaintable;
    private HighScoresHelperBase highScoresHelper;
    private GameInfo gameInfo;
    private HighScoresCanvasInputProcessor highScoresCanvasInputProcessor;
    private Command currentCommand;
    bool hasPainted = false;
    enum string NAME = "HighScoresCanvas";

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_HighScoresCanvas()
{
    this.paintable = NullPaintable.getInstance();
    this.highScoreCommandsFactory = HighScoreCommandsFactory.getInstance();
    this.waitPaintable = new SimpleTextPaintable(this.commonStrings.PLEASE_WAIT_FOR_SERVER, BasicColorFactory.getInstance().WHITE);
    this.highScoresHelper = new HighScoresHelperBase();
    this.currentCommand = this.highScoreCommandsFactory.HIGH_SCORE_COMMANDS[0];
}
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas, "initCommands") && __traits(getOverloads, org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas, "initCommands").length > 0) alias initCommands = org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas.initCommands;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas, "open") && __traits(getOverloads, org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas, "open").length > 0) alias open = org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas.open;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas, "close") && __traits(getOverloads, org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas, "close").length > 0) alias close = org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas.close;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas, "paint") && __traits(getOverloads, org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas, "paint").length > 0) alias paint = org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas.paint;
    

    this(CommandListener commandListener, AllBinaryGameLayerManager allBinaryGameLayerManager, GameInfo gameInfo, HighScoresPaintable paintable, HighScoresFactoryInterface highScoresFactoryInterface, HighScoresCanvasInputProcessorFactoryInterface highScoresCanvasInputProcessorFactoryInterface)
    {
        super(commandListener, HighScoresCanvas.NAME, allBinaryGameLayerManager.getBackgroundBasicColor(), allBinaryGameLayerManager.getForegroundBasicColor());
        this.jfields_HighScoresCanvas();
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.highScoresPaintable = paintable;
        this.highScoresFactoryInterface = highScoresFactoryInterface;
        this.highScoresCanvasInputProcessor = highScoresCanvasInputProcessorFactoryInterface.getInstance(this);
        this.gameInfo = gameInfo;
        this.waitPaintable.setBasicColorP(allBinaryGameLayerManager.getForegroundBasicColor());
        this.getHighScoresPaintable().setBasicColorP(allBinaryGameLayerManager.getForegroundBasicColor());
        this.colorFillPaintable = ColorFillPaintableFactory.getInstance_jstatic().getInstance(allBinaryGameLayerManager.getBackgroundBasicColor(), false);
        if (cast(int) this.highScoresHelper.getHighScoresArray().length == cast(int) NoHighScoresFactory.getInstance().NO_HIGH_SCORES.length) {
            this.setPaintable(this.waitPaintable);
        } else {
            this.logUtil.putF("Show HighScores that are already loaded", this, this.commonStrings.CONSTRUCTOR);
            this.updateCommand(this.currentCommand);
            this.setPaintable(this.getHighScoresPaintable());
        }
        SecondaryThreadPool.getInstance().runTask(new HighScoreRunnable(this));
    }
    

    override void initCommands(CommandListener cmdListener)
    {
        this.removeAllCommands();
        this.addCommand(GameCommandsFactory.getInstance().CLOSE_AND_SHOW_GAME_CANVAS);
        this.setCommandListener(cmdListener);
    }
    

    override void open()
    {
        super.open();
        this.highScoresCanvasInputProcessor.open();
    }
    

    override void close()
    {
        super.close();
        this.highScoresCanvasInputProcessor.close();
    }
    

    override void paint(Graphics graphics)
    {
        this.colorFillPaintable.paint(graphics);
        this.paintable.paint(graphics);
        if (this.waitPaintable !is this.paintable) {
            this.highScoresCanvasInputProcessor.paint(graphics);
        }
        super.paint(graphics);
        this.hasPainted = true;
    }
    

    void executeUpdate()
    {
        try {
            this.highScoresFactoryInterface.fetchHighScores(this.getGameInfo(), this);
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.UPDATE, e);
        }
    }
    

    private HighScoresPaintable getHighScoresPaintable()
    {
        return this.highScoresPaintable;
    }
    

    void setHighScoresArray(HighScores[] highScoresArray)
    {
        try {
            if (highScoresArray !is null) {
                this.logUtil.putF(jstr(new StringMaker().append(this.commonStrings.START).appendint(cast(int) highScoresArray.length)), this, "setHighScoresArray");
            } else {
                this.logUtil.putF(this.commonStrings.START, this, "setHighScoresArray");
            }
            this.highScoresHelper.setHighScoresArray(highScoresArray);
            this.updateCommand(this.currentCommand);
            this.setPaintable(this.getHighScoresPaintable());
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.UPDATE, e);
        }
    }
    

    void updateCommand(Command command)
    {
        this.logUtil.putF(jstr(new StringMaker().append(this.commonStrings.START).append(this.stringUtil.toString(command))), this, this.commonStrings.UPDATE);
        GameCommandsFactory gameCommandsFactory = GameCommandsFactory.getInstance();
        if (this.highScoreCommandsFactory.isHighScoreCommand(command)) {
            int index = this.highScoreCommandsFactory.getIndex(command);
            int nextIndex = index + 1;
            HighScores[] highScoresArray = this.highScoresHelper.getHighScoresArray();
            if (nextIndex >= cast(int) highScoresArray.length) {
                nextIndex = 0;
            }
            if (cast(int) highScoresArray.length > 0) {
                this.getHighScoresPaintable().setHighScores(highScoresArray[index]);
            } else {
                this.getHighScoresPaintable().setHighScores(NullHighScoresSingletonFactory.getInstance());
            }
            if (index != nextIndex) {
                this.removeAllCommands();
                this.addCommand(gameCommandsFactory.CLOSE_AND_SHOW_GAME_CANVAS);
                this.addCommand(this.highScoreCommandsFactory.HIGH_SCORE_COMMANDS[nextIndex]);
            }
        }
        this.currentCommand = command;
        this.close();
        super.initMenu();
        this.open();
        this.repaintBehavior.onChangeRepaint(this);
    }
    

    GameInfo getGameInfo()
    {
        return this.gameInfo;
    }
    

    private void setPaintable(Paintable paintable)
    {
        this.paintable = paintable;
        this.repaintBehavior.onChangeRepaint(this);
    }
}

