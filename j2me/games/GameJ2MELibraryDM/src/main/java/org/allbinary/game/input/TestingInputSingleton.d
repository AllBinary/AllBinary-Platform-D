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
module org_allbinary_game_input_TestingInputSingleton;

import jall;
static import javax_microedition_lcdui_Canvas;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_game_input_event_GameKeyEvent;
static import org_allbinary_game_layer_AllBinaryGameLayer;
static import org_allbinary_graphics_RectangleFactory;
static import org_allbinary_graphics_paint_NullPaintable;
static import org_allbinary_graphics_paint_PaintableInterface;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_view_ViewPosition;
static import org_allbinary_game_input_GameInputInterface;
static import org_allbinary_game_input_GameInputProcessor;
static import org_allbinary_game_input_InputFactory;
static import org_allbinary_game_input_GameInputProcessorUtil;
static import org_allbinary_game_input_TestInputInterface;

class TestingInputSingleton : org_allbinary_game_layer_AllBinaryGameLayer.AllBinaryGameLayer, org_allbinary_game_input_GameInputInterface.GameInputInterface
{
    alias Canvas = javax_microedition_lcdui_Canvas.Canvas;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias GameKeyEvent = org_allbinary_game_input_event_GameKeyEvent.GameKeyEvent;
    alias AllBinaryGameLayer = org_allbinary_game_layer_AllBinaryGameLayer.AllBinaryGameLayer;
    alias RectangleFactory = org_allbinary_graphics_RectangleFactory.RectangleFactory;
    alias NullPaintable = org_allbinary_graphics_paint_NullPaintable.NullPaintable;
    alias PaintableInterface = org_allbinary_graphics_paint_PaintableInterface.PaintableInterface;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias ViewPosition = org_allbinary_view_ViewPosition.ViewPosition;
    alias GameInputInterface = org_allbinary_game_input_GameInputInterface.GameInputInterface;
    alias GameInputProcessor = org_allbinary_game_input_GameInputProcessor.GameInputProcessor;
    alias InputFactory = org_allbinary_game_input_InputFactory.InputFactory;
    alias GameInputProcessorUtil = org_allbinary_game_input_GameInputProcessorUtil.GameInputProcessorUtil;
    alias TestInputInterface = org_allbinary_game_input_TestInputInterface.TestInputInterface;
    GameInputProcessor[] inputProcessorArray;
    private PaintableInterface testInputPaintable;
    private static __gshared TestingInputSingleton jcell_instance;
    private static ref TestingInputSingleton instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new TestingInputSingleton();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_TestingInputSingleton()
{
    this.inputProcessorArray = new GameInputProcessor[](InputFactory.getInstance().MAX);
    this.testInputPaintable = NullPaintable.getInstance();
}
    static if (__traits(hasMember, org_allbinary_game_layer_AllBinaryGameLayer.AllBinaryGameLayer, "processInput") && __traits(getOverloads, org_allbinary_game_layer_AllBinaryGameLayer.AllBinaryGameLayer, "processInput").length > 0) alias processInput = org_allbinary_game_layer_AllBinaryGameLayer.AllBinaryGameLayer.processInput;
    static if (__traits(hasMember, org_allbinary_game_layer_AllBinaryGameLayer.AllBinaryGameLayer, "paint") && __traits(getOverloads, org_allbinary_game_layer_AllBinaryGameLayer.AllBinaryGameLayer, "paint").length > 0) alias paint = org_allbinary_game_layer_AllBinaryGameLayer.AllBinaryGameLayer.paint;
    static if (__traits(hasMember, org_allbinary_game_layer_AllBinaryGameLayer.AllBinaryGameLayer, "implmentsGameInputInterface") && __traits(getOverloads, org_allbinary_game_layer_AllBinaryGameLayer.AllBinaryGameLayer, "implmentsGameInputInterface").length > 0) alias implmentsGameInputInterface = org_allbinary_game_layer_AllBinaryGameLayer.AllBinaryGameLayer.implmentsGameInputInterface;
    

    static TestingInputSingleton getInstance()
    {
        return TestingInputSingleton.instance;
    }
    

    this()
    {
        super(StringUtil.getInstance().EMPTY_STRING, RectangleFactory.SINGLETON, ViewPosition.getInstanceD());
        this.jfields_TestingInputSingleton();
        GameInputProcessorUtil.init_(this.inputProcessorArray);
    }
    

    void initInputProcessors()
    {
    }
    

    void initInputProcessorsForTestInput(TestInputInterface aTestInputInterface)
    {
        TestInputInterface testInputInterface = aTestInputInterface;
        this.testInputPaintable = testInputInterface;
        this.inputProcessorArray[Canvas.UP] = new class GameInputProcessor
        {

            override void processEvent(AllBinaryLayerManager allbinaryLayerManager, GameKeyEvent gameKeyEvent)
            {
                testInputInterface.up();
            }
        };
        this.inputProcessorArray[Canvas.DOWN] = new class GameInputProcessor
        {

            override void processEvent(AllBinaryLayerManager allbinaryLayerManager, GameKeyEvent gameKeyEvent)
            {
                testInputInterface.down();
            }
        };
        this.inputProcessorArray[Canvas.LEFT] = new class GameInputProcessor
        {

            override void processEvent(AllBinaryLayerManager allbinaryLayerManager, GameKeyEvent gameKeyEvent)
            {
                testInputInterface.left();
            }
        };
        this.inputProcessorArray[Canvas.RIGHT] = new class GameInputProcessor
        {

            override void processEvent(AllBinaryLayerManager allbinaryLayerManager, GameKeyEvent gameKeyEvent)
            {
                testInputInterface.right();
            }
        };
        this.inputProcessorArray[Canvas.KEY_NUM7] = new class GameInputProcessor
        {

            override void processEvent(AllBinaryLayerManager allbinaryLayerManager, GameKeyEvent gameKeyEvent)
            {
                testInputInterface.strafeLeft();
            }
        };
        this.inputProcessorArray[Canvas.KEY_NUM9] = new class GameInputProcessor
        {

            override void processEvent(AllBinaryLayerManager allbinaryLayerManager, GameKeyEvent gameKeyEvent)
            {
                testInputInterface.strafeRight();
            }
        };
        GameInputProcessorUtil.init_(this.inputProcessorArray);
    }
    

    void processInputList(AllBinaryLayerManager allbinaryLayerManager, BasicArrayList list)
    {
        int key = 0;
        GameKeyEvent gameKeyEvent;
        int size = list.size();
        for (int index = 0; index < size; index++) {
            gameKeyEvent = (jcast!(GameKeyEvent)(list.objectArray[index]));
            key = gameKeyEvent.getKey();
            this.inputProcessorArray[key].processEvent(allbinaryLayerManager, GameKeyEvent.NONE);
        }
    }
    

    override void processInput(AllBinaryLayerManager allbinaryLayerManager)
    {
        this.processInputList(allbinaryLayerManager, this.getGameKeyEventList());
        this.getGameKeyEventList().clear();
    }
    

    override void paint(Graphics graphics)
    {
        this.testInputPaintable.paint(graphics);
    }
    

    override bool implmentsGameInputInterface()
    {
        return true;
    }
}

