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
module org_allbinary_game_displayable_canvas_FormInputProcessor;

import jall;
static import javax_microedition_lcdui_Canvas;
static import org_allbinary_game_input_GameKey;
static import org_allbinary_game_input_GameKeyEventSourceInterface;
static import org_allbinary_game_input_GameKeyFactory;
static import org_allbinary_game_input_Input;
static import org_allbinary_game_input_InputFactory;
static import org_allbinary_game_input_InputProcessor;
static import org_allbinary_game_input_PlatformKeyFactory;
static import org_allbinary_game_input_event_DownKeyEventHandler;
static import org_allbinary_game_input_event_GameKeyEvent;
static import org_allbinary_game_input_event_GameKeyEventFactory;
static import org_allbinary_game_input_event_UpGameKeyEventHandler;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_communication_log_PreLogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_game_displayable_canvas_AllBinaryGameCanvas;

class FormInputProcessor : org_allbinary_game_input_InputProcessor.InputProcessor
{
    alias Canvas = javax_microedition_lcdui_Canvas.Canvas;
    alias GameKey = org_allbinary_game_input_GameKey.GameKey;
    alias GameKeyEventSourceInterface = org_allbinary_game_input_GameKeyEventSourceInterface.GameKeyEventSourceInterface;
    alias GameKeyFactory = org_allbinary_game_input_GameKeyFactory.GameKeyFactory;
    alias Input = org_allbinary_game_input_Input.Input;
    alias InputFactory = org_allbinary_game_input_InputFactory.InputFactory;
    alias InputProcessor = org_allbinary_game_input_InputProcessor.InputProcessor;
    alias PlatformKeyFactory = org_allbinary_game_input_PlatformKeyFactory.PlatformKeyFactory;
    alias DownKeyEventHandler = org_allbinary_game_input_event_DownKeyEventHandler.DownKeyEventHandler;
    alias GameKeyEvent = org_allbinary_game_input_event_GameKeyEvent.GameKeyEvent;
    alias GameKeyEventFactory = org_allbinary_game_input_event_GameKeyEventFactory.GameKeyEventFactory;
    alias UpGameKeyEventHandler = org_allbinary_game_input_event_UpGameKeyEventHandler.UpGameKeyEventHandler;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias PreLogUtil = org_allbinary_logic_communication_log_PreLogUtil.PreLogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias AllBinaryGameCanvas = org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas;
    LogUtil logUtil;
    CommonStrings commonStrings;
    private GameKeyEventFactory gameKeyEventFactory;
    private DownKeyEventHandler downKeyEventHandler;
    private UpGameKeyEventHandler upGameKeyEventHandler;
    private InputFactory inputFactory;
    private PlatformKeyFactory platformKeyFactory;
    private AllBinaryGameCanvas allBinaryGameCanvas;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_FormInputProcessor()
{
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.gameKeyEventFactory = GameKeyEventFactory.getInstance();
    this.downKeyEventHandler = DownKeyEventHandler.getInstance();
    this.upGameKeyEventHandler = UpGameKeyEventHandler.getInstance();
    this.inputFactory = InputFactory.getInstance();
    this.platformKeyFactory = PlatformKeyFactory.getInstance();
}
    static if (__traits(hasMember, org_allbinary_game_input_InputProcessor.InputProcessor, "keyPressedByDevice") && __traits(getOverloads, org_allbinary_game_input_InputProcessor.InputProcessor, "keyPressedByDevice").length > 0) alias keyPressedByDevice = org_allbinary_game_input_InputProcessor.InputProcessor.keyPressedByDevice;
    static if (__traits(hasMember, org_allbinary_game_input_InputProcessor.InputProcessor, "keyReleasedByDevice") && __traits(getOverloads, org_allbinary_game_input_InputProcessor.InputProcessor, "keyReleasedByDevice").length > 0) alias keyReleasedByDevice = org_allbinary_game_input_InputProcessor.InputProcessor.keyReleasedByDevice;
    

    this(AllBinaryGameCanvas allBinaryGameCanvas)
    {
        this.jfields_FormInputProcessor();
        this.allBinaryGameCanvas = allBinaryGameCanvas;
    }
    

    override void keyPressedByDevice(int keyCode, int deviceId)
    {
        try {
            PreLogUtil.put(jstr(new StringMaker().append(this.inputFactory.KEY_CODE_LABEL).appendint(keyCode).append(CommonSeps.getInstance().SPACE).append(this.inputFactory.DEVICE_ID_LABEL).appendint(deviceId)), this, this.gameInputStrings.KEY_PRESSED);
            Input input = this.inputFactory.getInstanceById(keyCode);
            GameKeyEvent gameKeyEvent = this.gameKeyEventFactory.getInstanceForInput(this.allBinaryGameCanvas, input);
            this.downKeyEventHandler.fireEventForGameKeyEvent(gameKeyEvent);
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.gameInputStrings.ADD_KEY_EVENT, e);
        }
    }
    

    override void keyReleasedByDevice(Canvas canvas, int keyCode, int deviceId)
    {
        try {
            Input input = this.inputFactory.getInstanceById(keyCode);
            if (this.platformKeyFactory.isEnter(input)) {
                PreLogUtil.put(jstr(new StringMaker().append(this.inputFactory.KEY_CODE_LABEL).appendint(keyCode).append(CommonSeps.getInstance().SPACE).append(this.inputFactory.DEVICE_ID_LABEL).appendint(deviceId)), this, this.gameInputStrings.KEY_RELEASED);
                GameKey gameKey = GameKeyFactory.getInstance().KEY_NUM0;
                GameKeyEventSourceInterface gameKeyEventSourceInterface = jcast!(GameKeyEventSourceInterface)(canvas);
                GameKeyEvent gameKeyEvent = this.gameKeyEventFactory.getInstanceForInput(gameKeyEventSourceInterface, gameKey);
                this.upGameKeyEventHandler.fireEvent(gameKeyEvent);
                this.upGameKeyEventHandler.getInstanceForDevice(deviceId).fireEvent(gameKeyEvent);
            }
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.gameInputStrings.ADD_KEY_EVENT, e);
        }
    }
}

