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
module org_allbinary_graphics_canvas_transition_progress_ProgressCanvas;

import jall;
static import javax_microedition_lcdui_CommandListener;
static import javax_microedition_lcdui_Font;
static import javax_microedition_lcdui_Graphics;
static import javax_microedition_lcdui_NullCanvas;
static import javax_microedition_lcdui_NullCommandListener;
static import org_allbinary_canvas_Processor;
static import org_allbinary_canvas_RunnableCanvas;
static import org_allbinary_game_commands_GameCommandsFactory;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_displayable_CanvasStrings;
static import org_allbinary_graphics_font_MyFontProcessor;
static import org_allbinary_graphics_font_UpdateMyFontInterface;
static import org_allbinary_graphics_font_UpdateMyFontProcessor;
static import org_allbinary_graphics_form_item_ABCustomGaugeItem;
static import org_allbinary_graphics_paint_NullPaintable;
static import org_allbinary_graphics_paint_Paintable;
static import org_allbinary_graphics_paint_PaintableInterface;
static import org_allbinary_logic_communication_log_PreLogUtil;
static import org_allbinary_logic_math_SmallIntegerSingletonFactory;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_midlet_AllBinaryMidlet;
static import org_allbinary_thread_PathFindingThreadPool;
static import org_allbinary_thread_ThreadPool;
static import org_allbinary_graphics_canvas_transition_progress_ProgressPaintable;
static import org_allbinary_graphics_canvas_transition_progress_ProgressEndListener;

class ProgressCanvas : org_allbinary_canvas_RunnableCanvas.RunnableCanvas, org_allbinary_graphics_paint_PaintableInterface.PaintableInterface, org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface
{
    alias CommandListener = javax_microedition_lcdui_CommandListener.CommandListener;
    alias Font = javax_microedition_lcdui_Font.Font;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias NullCanvas = javax_microedition_lcdui_NullCanvas.NullCanvas;
    alias NullCommandListener = javax_microedition_lcdui_NullCommandListener.NullCommandListener;
    alias Processor = org_allbinary_canvas_Processor.Processor;
    alias RunnableCanvas = org_allbinary_canvas_RunnableCanvas.RunnableCanvas;
    alias GameCommandsFactory = org_allbinary_game_commands_GameCommandsFactory.GameCommandsFactory;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias CanvasStrings = org_allbinary_graphics_displayable_CanvasStrings.CanvasStrings;
    alias MyFontProcessor = org_allbinary_graphics_font_MyFontProcessor.MyFontProcessor;
    alias UpdateMyFontInterface = org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface;
    alias UpdateMyFontProcessor = org_allbinary_graphics_font_UpdateMyFontProcessor.UpdateMyFontProcessor;
    alias ABCustomGaugeItem = org_allbinary_graphics_form_item_ABCustomGaugeItem.ABCustomGaugeItem;
    alias NullPaintable = org_allbinary_graphics_paint_NullPaintable.NullPaintable;
    alias Paintable = org_allbinary_graphics_paint_Paintable.Paintable;
    alias PaintableInterface = org_allbinary_graphics_paint_PaintableInterface.PaintableInterface;
    alias PreLogUtil = org_allbinary_logic_communication_log_PreLogUtil.PreLogUtil;
    alias SmallIntegerSingletonFactory = org_allbinary_logic_math_SmallIntegerSingletonFactory.SmallIntegerSingletonFactory;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias AllBinaryMidlet = org_allbinary_midlet_AllBinaryMidlet.AllBinaryMidlet;
    alias PathFindingThreadPool = org_allbinary_thread_PathFindingThreadPool.PathFindingThreadPool;
    alias ThreadPool = org_allbinary_thread_ThreadPool.ThreadPool;
    alias ProgressPaintable = org_allbinary_graphics_canvas_transition_progress_ProgressPaintable.ProgressPaintable;
    alias ProgressEndListener = org_allbinary_graphics_canvas_transition_progress_ProgressEndListener.ProgressEndListener;
    bool hasPainted;
    private BasicColor backgroundBasicColor;
    Paintable GAUGE_PAINTABLE;
    private float maxValue = 100.0f;
    ABCustomGaugeItem gauge;
    private string TEXT;
    private MyFontProcessor updateMyFontProcessor;
    private MyFontProcessor myFontProcessor;
    AllBinaryMidlet allbinaryMidlet;
    private float value = 0;
    private string text;
    private bool background = true;
    PaintableInterface paintable;
    bool inProgress = false;
    private Processor IN_GAME_PROCESSOR;
    Processor inGameProcessor;
    ProgressEndListener progressEndListener;
    private string backgroundLabel = "Background AI Game Loading...";
    private string START_BACKGROUND = "startBackground";
    string ADD_PORTION = "addPortion";
    string ADD_EARLY_PORTION = "addEarlyPortion";

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ProgressCanvas()
{
    this.GAUGE_PAINTABLE = new ProgressPaintable(this);
    this.TEXT = this.commonStrings.LOADING;
    this.updateMyFontProcessor = new UpdateMyFontProcessor(this);
    this.myFontProcessor = this.updateMyFontProcessor;
    this.allbinaryMidlet = AllBinaryMidlet.getNullInstance();
    this.text = this.TEXT;
    this.paintable = this.GAUGE_PAINTABLE;
    this.IN_GAME_PROCESSOR = new class Processor
    {
        ThreadPool pathFindingThreadPool = PathFindingThreadPool.getInstance();

        override void process()
        {
            this.pathFindingThreadPool.runAPriorityTask();
        }
    };
    this.inGameProcessor = Processor.getInstance();
    this.progressEndListener = ProgressEndListener.instance;
}
    static if (__traits(hasMember, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "initCommands") && __traits(getOverloads, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "initCommands").length > 0) alias initCommands = org_allbinary_canvas_RunnableCanvas.RunnableCanvas.initCommands;
    static if (__traits(hasMember, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "paint") && __traits(getOverloads, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "paint").length > 0) alias paint = org_allbinary_canvas_RunnableCanvas.RunnableCanvas.paint;
    

    this(string title, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
    {
        super(NullCommandListener.NULL_COMMAND_LISTENER, CanvasStrings.getInstance().EMPTY_CHILD_NAME_LIST, false);
        this.jfields_ProgressCanvas();
        this.backgroundBasicColor = backgroundBasicColor;
        this.gauge = new ABCustomGaugeItem(StringUtil.getInstance().EMPTY_STRING, jdoubleToInt(this.maxValue), 0, backgroundBasicColor, foregroundBasicColor);
    }
    

    void updateMeasurement(Graphics graphics)
    {
        Font font = graphics.getFont();
        this.gauge.setHeight(font.getHeight() + 2);
        this.myFontProcessor = MyFontProcessor.getInstance();
    }
    

    void init_(AllBinaryMidlet gameMidlet)
    {
        this.allbinaryMidlet = gameMidlet;
    }
    

    void update(Graphics graphics)
    {
    }
    

    override void initCommands(CommandListener cmdListener)
    {
    }
    

    final float getMaxValue()
    {
        return this.maxValue;
    }
    

    void start()
    {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.START_METHOD_NAME);
        this.setBackground(true);
        this.gauge.setHeight(30);
        this.gauge.setLabel(this.commonStrings.PLEASE_WAIT);
        this.setText(this.TEXT);
        this.setValue(0);
        this.inGameProcessor = Processor.getInstance();
        this.paintable = this.GAUGE_PAINTABLE;
        this.inProgress = true;
    }
    

    void startBackground(bool background)
    {
        this.logUtil.putF(this.commonStrings.START, this, this.START_BACKGROUND);
        this.setBackground(background);
        this.myFontProcessor = this.updateMyFontProcessor;
        this.gauge.setLabel(this.backgroundLabel);
        this.setText(this.TEXT);
        this.setValue(0);
        this.inGameProcessor = Processor.getInstance();
        this.paintable = this.GAUGE_PAINTABLE;
    }
    

    void endActual()
    {
        this.allbinaryMidlet.commandAction(GameCommandsFactory.getInstance().SHOW_GAME_CANVAS, NullCanvas.NULL_CANVAS);
        this.inProgress = false;
        this.inGame();
    }
    

    void inGame()
    {
        this.progressEndListener.onEndEvent();
        this.inGameProcessor = this.IN_GAME_PROCESSOR;
    }
    

    void end()
    {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.END_METHOD_NAME);
        this.gauge.setValue(this.getMaxValue());
        this.endActual();
        this.paintable = NullPaintable.getInstance();
    }
    

    void endFromInitialLazyLoadingComplete()
    {
        this.progressEndListener.onEndEvent();
        this.gauge.setValue(this.getMaxValue());
        this.inGameProcessor = this.IN_GAME_PROCESSOR;
    }
    

    bool isInGame()
    {
        if (this.inGameProcessor is this.IN_GAME_PROCESSOR) {
            return true;
        }
        return false;
    }
    

    void endIfPaintedSinceStart()
    {
    }
    

    void addEarlyPortion(int value, string text, int index)
    {
        this.setText(jstr(new StringMaker().append(text).append(jstr(SmallIntegerSingletonFactory.getInstance().getAt(index)))));
        this.gauge.setValue(this.gauge.getValue() + this.getMaxValue() / cast(float) (value));
    }
    

    void addPortion(int value, string text, int index)
    {
        this.setText(jstr(new StringMaker().append(text).append(jstr(SmallIntegerSingletonFactory.getInstance().getAt(index)))));
        PreLogUtil.put(this.text, this, this.ADD_PORTION);
        this.gauge.setValue(this.gauge.getValue() + this.getMaxValue() / cast(float) (value));
    }
    

    void addNormalPortion(int value, string text)
    {
        if (this.text != text) {
            PreLogUtil.put(text, this, this.ADD_PORTION);
        }
        this.setText(text);
        this.gauge.setValue(this.gauge.getValue() + this.getMaxValue() / cast(float) (value));
    }
    

    void setValue(int value)
    {
        this.value = cast(float) (value);
        this.gauge.setValue(cast(float) (value));
    }
    

    override void paint(Graphics graphics)
    {
        this.paintable.paint(graphics);
    }
    

    void paint2(Graphics graphics)
    {
        this.myFontProcessor.process(graphics);
        graphics.setColor(this.backgroundBasicColor.intValue());
        graphics.fillRect(0, 0, this.displayInfo.getLastWidth(), this.displayInfo.getLastHeight());
        this.gauge.paintXY(graphics, 0, 0);
        this.hasPainted = true;
    }
    

    void paintThreed(Graphics graphics)
    {
    }
    

    float getValue()
    {
        return this.value;
    }
    

    void setText(string text)
    {
        this.text = text;
    }
    

    string getText()
    {
        return this.text;
    }
    

    void setBackground(bool background)
    {
        this.background = background;
    }
    

    bool isBackground()
    {
        return this.background;
    }
}

