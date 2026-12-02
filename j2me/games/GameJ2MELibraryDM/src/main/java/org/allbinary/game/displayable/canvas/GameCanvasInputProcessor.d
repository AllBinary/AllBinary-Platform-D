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
module org_allbinary_game_displayable_canvas_GameCanvasInputProcessor;

import jall;
static import javax_microedition_lcdui_Canvas;
static import org_allbinary_game_input_GameKey;
static import org_allbinary_game_input_GameKeyEventSourceInterface;
static import org_allbinary_game_input_GameKeyFactory;
static import org_allbinary_game_input_InputProcessor;
static import org_allbinary_game_input_PlatformInputMappingFactory;
static import org_allbinary_game_input_event_DownGameKeyEventHandler;
static import org_allbinary_game_input_event_DownKeyEventHandler;
static import org_allbinary_game_input_event_GameKeyEvent;
static import org_allbinary_game_input_event_GameKeyEventFactory;
static import org_allbinary_game_input_event_UpGameKeyEventHandler;
static import org_allbinary_game_input_mapping_InputToGameKeyMapping;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_math_SmallIntegerSingletonFactory;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_game_displayable_canvas_AllBinaryGameCanvas;

class GameCanvasInputProcessor : org_allbinary_game_input_InputProcessor.InputProcessor
{
    alias Canvas = javax_microedition_lcdui_Canvas.Canvas;
    alias GameKey = org_allbinary_game_input_GameKey.GameKey;
    alias GameKeyEventSourceInterface = org_allbinary_game_input_GameKeyEventSourceInterface.GameKeyEventSourceInterface;
    alias GameKeyFactory = org_allbinary_game_input_GameKeyFactory.GameKeyFactory;
    alias InputProcessor = org_allbinary_game_input_InputProcessor.InputProcessor;
    alias PlatformInputMappingFactory = org_allbinary_game_input_PlatformInputMappingFactory.PlatformInputMappingFactory;
    alias DownGameKeyEventHandler = org_allbinary_game_input_event_DownGameKeyEventHandler.DownGameKeyEventHandler;
    alias DownKeyEventHandler = org_allbinary_game_input_event_DownKeyEventHandler.DownKeyEventHandler;
    alias GameKeyEvent = org_allbinary_game_input_event_GameKeyEvent.GameKeyEvent;
    alias GameKeyEventFactory = org_allbinary_game_input_event_GameKeyEventFactory.GameKeyEventFactory;
    alias UpGameKeyEventHandler = org_allbinary_game_input_event_UpGameKeyEventHandler.UpGameKeyEventHandler;
    alias InputToGameKeyMapping = org_allbinary_game_input_mapping_InputToGameKeyMapping.InputToGameKeyMapping;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias SmallIntegerSingletonFactory = org_allbinary_logic_math_SmallIntegerSingletonFactory.SmallIntegerSingletonFactory;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias AllBinaryGameCanvas = org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas;
    LogUtil logUtil;
    private AllBinaryGameCanvas allBinaryGameCanvas;
    private DownGameKeyEventHandler downGameKeyEventHandler;
    private UpGameKeyEventHandler upGameKeyEventHandler;
    private DownKeyEventHandler downKeyEventHandler;
    private SmallIntegerSingletonFactory smallIntegerSingletonFactory;
    private InputToGameKeyMapping inputToGameKeyMapping;
    private GameKey NONE;
    private GameKeyEventFactory gameKeyEventFactory;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GameCanvasInputProcessor()
{
    this.logUtil = LogUtil.getInstance();
    this.downGameKeyEventHandler = DownGameKeyEventHandler.getInstance();
    this.upGameKeyEventHandler = UpGameKeyEventHandler.getInstance();
    this.downKeyEventHandler = DownKeyEventHandler.getInstance();
    this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
    this.inputToGameKeyMapping = PlatformInputMappingFactory.getInstance().getPersistentInputMappingInstance().getInputMapping();
    this.NONE = GameKeyFactory.getInstance().NONE;
    this.gameKeyEventFactory = GameKeyEventFactory.getInstance();
}
    static if (__traits(hasMember, org_allbinary_game_input_InputProcessor.InputProcessor, "keyPressedByDevice") && __traits(getOverloads, org_allbinary_game_input_InputProcessor.InputProcessor, "keyPressedByDevice").length > 0) alias keyPressedByDevice = org_allbinary_game_input_InputProcessor.InputProcessor.keyPressedByDevice;
    static if (__traits(hasMember, org_allbinary_game_input_InputProcessor.InputProcessor, "keyReleasedByDevice") && __traits(getOverloads, org_allbinary_game_input_InputProcessor.InputProcessor, "keyReleasedByDevice").length > 0) alias keyReleasedByDevice = org_allbinary_game_input_InputProcessor.InputProcessor.keyReleasedByDevice;
    

    this(AllBinaryGameCanvas allBinaryGameCanvas)
    {
        this.jfields_GameCanvasInputProcessor();
        this.allBinaryGameCanvas = allBinaryGameCanvas;
        this.inputToGameKeyMapping.init_(this.allBinaryGameCanvas);
    }
    

    override void keyPressedByDevice(int keyCode, int deviceId)
    {
        try {
            GameKey gameKey = this.inputToGameKeyMapping.getInstanceForCanvas(this.allBinaryGameCanvas, keyCode);
            if (gameKey !is this.NONE) {
                GameKeyEvent gameKeyEvent = this.gameKeyEventFactory.getInstanceForInput(this.allBinaryGameCanvas, gameKey);
                this.downGameKeyEventHandler.fireEvent(gameKeyEvent);
                this.downGameKeyEventHandler.getInstanceForDevice(deviceId).fireEvent(gameKeyEvent);
            } else {
                this.logUtil.putF(jstr(new StringMaker().append(this.gameInputStrings.NO_KEY).appendint(keyCode)), this, this.gameInputStrings.ADD_KEY_EVENT);
            }
            Integer keyCodeAsInteger = this.smallIntegerSingletonFactory.getAtNoThrow(keyCode);
            this.downKeyEventHandler.fireEventI(keyCodeAsInteger);
            this.downKeyEventHandler.getInstanceForDevice(deviceId).fireEventI(keyCodeAsInteger);
        } catch (JException e) {
            this.logUtil.put("Key Event Error", this, this.gameInputStrings.ADD_KEY_EVENT, e);
        }
    }
    

    override void keyReleasedByDevice(Canvas canvas, int keyCode, int deviceId)
    {
        this.removeGameKeyEvent(canvas, keyCode, deviceId, false);
    }
    

    private void removeGameKeyEvent(Canvas canvas, int keyCode, int deviceId, bool repeated)
    {
        try {
            GameKey gameKey = this.inputToGameKeyMapping.getInstanceForCanvas(canvas, keyCode);
            if (gameKey !is this.NONE) {
                GameKeyEventSourceInterface gameKeyEventSourceInterface = jcast!(GameKeyEventSourceInterface)(canvas);
                GameKeyEvent gameKeyEvent = this.gameKeyEventFactory.getInstanceForInput(gameKeyEventSourceInterface, gameKey);
                this.upGameKeyEventHandler.fireEvent(gameKeyEvent);
                this.upGameKeyEventHandler.getInstanceForDevice(deviceId).fireEvent(gameKeyEvent);
            } else {
                this.logUtil.putF(jstr(new StringMaker().append(this.gameInputStrings.NO_KEY).appendint(keyCode)), this, this.gameInputStrings.REMOVE_KEY_EVENT);
            }
        } catch (JException e) {
            this.logUtil.put("Key Event Error", this, this.gameInputStrings.REMOVE_KEY_EVENT, e);
        }
    }
}

