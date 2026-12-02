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
module org_allbinary_game_displayable_canvas_GameCommandCanvas;

import jall;
static import javax_microedition_lcdui_CommandListener;
static import javax_microedition_lcdui_Font;
static import javax_microedition_lcdui_Graphics;
static import javax_microedition_lcdui_NullCommandListener;
static import org_allbinary_canvas_Processor;
static import org_allbinary_game_commands_GameCommandsFactory;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_game_configuration_feature_InputFeatureFactory;
static import org_allbinary_game_displayable_RepaintBehavior;
static import org_allbinary_game_input_GameInputStrings;
static import org_allbinary_game_input_GameKey;
static import org_allbinary_game_input_GameKeyFactory;
static import org_allbinary_game_input_PlatformInputMappingFactory;
static import org_allbinary_game_input_event_DownGameKeyEventHandler;
static import org_allbinary_game_input_event_GameKeyEvent;
static import org_allbinary_game_input_event_GameKeyEventFactory;
static import org_allbinary_game_input_event_GameKeyEventHandler;
static import org_allbinary_game_input_event_UpGameKeyEventHandler;
static import org_allbinary_game_input_mapping_InputToGameKeyMapping;
static import org_allbinary_graphics_PointFactory;
static import org_allbinary_graphics_Rectangle;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_displayable_CanvasStrings;
static import org_allbinary_graphics_displayable_DisplayInfoSingleton;
static import org_allbinary_graphics_displayable_MyCanvas;
static import org_allbinary_graphics_displayable_event_DisplayChangeEvent;
static import org_allbinary_graphics_displayable_event_DisplayChangeEventHandler;
static import org_allbinary_graphics_displayable_event_DisplayChangeEventListener;
static import org_allbinary_graphics_displayable_screen_ScreenRepaintProcessorFactory;
static import org_allbinary_graphics_font_MyFontProcessor;
static import org_allbinary_graphics_font_UpdateMyFontInterface;
static import org_allbinary_graphics_font_UpdateMyFontProcessor;
static import org_allbinary_graphics_form_CommandCurrentSelectionFormFactory;
static import org_allbinary_graphics_form_FormPaintable;
static import org_allbinary_graphics_form_FormTypeFactory;
static import org_allbinary_graphics_form_PaintableForm;
static import org_allbinary_graphics_form_ScrollSelectionForm;
static import org_allbinary_graphics_form_ScrollSelectionFormNoneFactory;
static import org_allbinary_graphics_form_item_CommandTextItemArrayFactory;
static import org_allbinary_graphics_form_item_ABCustomItem;
static import org_allbinary_graphics_form_item_validation_AllCommandsVisitor;
static import org_allbinary_graphics_paint_NullPaintable;
static import org_allbinary_graphics_paint_Paintable;
static import org_allbinary_input_motion_gesture_observer_BasicMotionGesturesHandler;
static import org_allbinary_logic_communication_log_ForcedLogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_logic_util_event_EventStrings;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_game_displayable_canvas_MenuListener;
static import org_allbinary_game_displayable_canvas_NoMenuInputProcessor;
static import org_allbinary_game_displayable_canvas_BasicMenuInputProcessor;
static import org_allbinary_game_displayable_canvas_ImmediateCommandFormInputProcessor;

class GameCommandCanvas : org_allbinary_graphics_displayable_MyCanvas.MyCanvas, org_allbinary_game_displayable_canvas_MenuListener.MenuListener, org_allbinary_graphics_displayable_event_DisplayChangeEventListener.DisplayChangeEventListener, org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface
{
    alias CommandListener = javax_microedition_lcdui_CommandListener.CommandListener;
    alias Font = javax_microedition_lcdui_Font.Font;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias NullCommandListener = javax_microedition_lcdui_NullCommandListener.NullCommandListener;
    alias Processor = org_allbinary_canvas_Processor.Processor;
    alias GameCommandsFactory = org_allbinary_game_commands_GameCommandsFactory.GameCommandsFactory;
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias InputFeatureFactory = org_allbinary_game_configuration_feature_InputFeatureFactory.InputFeatureFactory;
    alias RepaintBehavior = org_allbinary_game_displayable_RepaintBehavior.RepaintBehavior;
    alias GameInputStrings = org_allbinary_game_input_GameInputStrings.GameInputStrings;
    alias GameKey = org_allbinary_game_input_GameKey.GameKey;
    alias GameKeyFactory = org_allbinary_game_input_GameKeyFactory.GameKeyFactory;
    alias PlatformInputMappingFactory = org_allbinary_game_input_PlatformInputMappingFactory.PlatformInputMappingFactory;
    alias DownGameKeyEventHandler = org_allbinary_game_input_event_DownGameKeyEventHandler.DownGameKeyEventHandler;
    alias GameKeyEvent = org_allbinary_game_input_event_GameKeyEvent.GameKeyEvent;
    alias GameKeyEventFactory = org_allbinary_game_input_event_GameKeyEventFactory.GameKeyEventFactory;
    alias GameKeyEventHandler = org_allbinary_game_input_event_GameKeyEventHandler.GameKeyEventHandler;
    alias UpGameKeyEventHandler = org_allbinary_game_input_event_UpGameKeyEventHandler.UpGameKeyEventHandler;
    alias InputToGameKeyMapping = org_allbinary_game_input_mapping_InputToGameKeyMapping.InputToGameKeyMapping;
    alias PointFactory = org_allbinary_graphics_PointFactory.PointFactory;
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias CanvasStrings = org_allbinary_graphics_displayable_CanvasStrings.CanvasStrings;
    alias DisplayInfoSingleton = org_allbinary_graphics_displayable_DisplayInfoSingleton.DisplayInfoSingleton;
    alias MyCanvas = org_allbinary_graphics_displayable_MyCanvas.MyCanvas;
    alias DisplayChangeEvent = org_allbinary_graphics_displayable_event_DisplayChangeEvent.DisplayChangeEvent;
    alias DisplayChangeEventHandler = org_allbinary_graphics_displayable_event_DisplayChangeEventHandler.DisplayChangeEventHandler;
    alias DisplayChangeEventListener = org_allbinary_graphics_displayable_event_DisplayChangeEventListener.DisplayChangeEventListener;
    alias ScreenRepaintProcessorFactory = org_allbinary_graphics_displayable_screen_ScreenRepaintProcessorFactory.ScreenRepaintProcessorFactory;
    alias MyFontProcessor = org_allbinary_graphics_font_MyFontProcessor.MyFontProcessor;
    alias UpdateMyFontInterface = org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface;
    alias UpdateMyFontProcessor = org_allbinary_graphics_font_UpdateMyFontProcessor.UpdateMyFontProcessor;
    alias CommandCurrentSelectionFormFactory = org_allbinary_graphics_form_CommandCurrentSelectionFormFactory.CommandCurrentSelectionFormFactory;
    alias FormPaintable = org_allbinary_graphics_form_FormPaintable.FormPaintable;
    alias FormTypeFactory = org_allbinary_graphics_form_FormTypeFactory.FormTypeFactory;
    alias PaintableForm = org_allbinary_graphics_form_PaintableForm.PaintableForm;
    alias ScrollSelectionForm = org_allbinary_graphics_form_ScrollSelectionForm.ScrollSelectionForm;
    alias ScrollSelectionFormNoneFactory = org_allbinary_graphics_form_ScrollSelectionFormNoneFactory.ScrollSelectionFormNoneFactory;
    alias CommandTextItemArrayFactory = org_allbinary_graphics_form_item_CommandTextItemArrayFactory.CommandTextItemArrayFactory;
    alias ABCustomItem = org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem;
    alias AllCommandsVisitor = org_allbinary_graphics_form_item_validation_AllCommandsVisitor.AllCommandsVisitor;
    alias NullPaintable = org_allbinary_graphics_paint_NullPaintable.NullPaintable;
    alias Paintable = org_allbinary_graphics_paint_Paintable.Paintable;
    alias BasicMotionGesturesHandler = org_allbinary_input_motion_gesture_observer_BasicMotionGesturesHandler.BasicMotionGesturesHandler;
    alias ForcedLogUtil = org_allbinary_logic_communication_log_ForcedLogUtil.ForcedLogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias EventStrings = org_allbinary_logic_util_event_EventStrings.EventStrings;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias MenuListener = org_allbinary_game_displayable_canvas_MenuListener.MenuListener;
    alias NoMenuInputProcessor = org_allbinary_game_displayable_canvas_NoMenuInputProcessor.NoMenuInputProcessor;
    alias BasicMenuInputProcessor = org_allbinary_game_displayable_canvas_BasicMenuInputProcessor.BasicMenuInputProcessor;
    alias ImmediateCommandFormInputProcessor = org_allbinary_game_displayable_canvas_ImmediateCommandFormInputProcessor.ImmediateCommandFormInputProcessor;
    private Processor repaintProcessor;
    GameInputStrings gameInputStrings;
    BasicColor foregroundBasicColor;
    BasicColor backgroundBasicColor;
    InputToGameKeyMapping inputToGameKeyMapping;
    GameKeyFactory gameKeyFactory;
    private GameKeyEventFactory gameKeyEventFactory;
    private DownGameKeyEventHandler downGameKeyEventHandler;
    private UpGameKeyEventHandler upGameKeyEventHandler;
    RepaintBehavior repaintBehavior;
    MyFontProcessor updateMyFontProcessor;
    MyFontProcessor myFontProcessor;
    int foregroundColor;
    int backgroundColor;
    private BasicMenuInputProcessor menuInputProcessor;
    private Paintable menuPaintable;
    private PaintableForm menuForm;
    private bool isSingleKeyRepeatableProcessing;
    int fontHeight = 0;
    enum int id = 0;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GameCommandCanvas()
{
    this.repaintProcessor = ScreenRepaintProcessorFactory.getInstance().create(this);
    this.gameInputStrings = GameInputStrings.getInstance();
    this.inputToGameKeyMapping = PlatformInputMappingFactory.getInstance().getPersistentInputMappingInstance().getInputMapping();
    this.gameKeyFactory = GameKeyFactory.getInstance();
    this.gameKeyEventFactory = GameKeyEventFactory.getInstance();
    this.downGameKeyEventHandler = DownGameKeyEventHandler.getInstance();
    this.upGameKeyEventHandler = UpGameKeyEventHandler.getInstance();
    this.updateMyFontProcessor = new UpdateMyFontProcessor(this);
    this.myFontProcessor = this.updateMyFontProcessor;
    this.menuInputProcessor = NoMenuInputProcessor.getInstance();
    this.menuPaintable = NullPaintable.getInstance();
    this.menuForm = PaintableForm.getNullPaintableForm();
    this.isSingleKeyRepeatableProcessing = Features.getInstance().isFeature(InputFeatureFactory.getInstance().SINGLE_KEY_REPEAT_PRESS);
}
    static if (__traits(hasMember, org_allbinary_graphics_displayable_MyCanvas.MyCanvas, "keyPressed") && __traits(getOverloads, org_allbinary_graphics_displayable_MyCanvas.MyCanvas, "keyPressed").length > 0) alias keyPressed = org_allbinary_graphics_displayable_MyCanvas.MyCanvas.keyPressed;
    static if (__traits(hasMember, org_allbinary_graphics_displayable_MyCanvas.MyCanvas, "keyReleased") && __traits(getOverloads, org_allbinary_graphics_displayable_MyCanvas.MyCanvas, "keyReleased").length > 0) alias keyReleased = org_allbinary_graphics_displayable_MyCanvas.MyCanvas.keyReleased;
    static if (__traits(hasMember, org_allbinary_graphics_displayable_MyCanvas.MyCanvas, "keyRepeated") && __traits(getOverloads, org_allbinary_graphics_displayable_MyCanvas.MyCanvas, "keyRepeated").length > 0) alias keyRepeated = org_allbinary_graphics_displayable_MyCanvas.MyCanvas.keyRepeated;
    static if (__traits(hasMember, org_allbinary_graphics_displayable_MyCanvas.MyCanvas, "keyPressedByDevice") && __traits(getOverloads, org_allbinary_graphics_displayable_MyCanvas.MyCanvas, "keyPressedByDevice").length > 0) alias keyPressedByDevice = org_allbinary_graphics_displayable_MyCanvas.MyCanvas.keyPressedByDevice;
    static if (__traits(hasMember, org_allbinary_graphics_displayable_MyCanvas.MyCanvas, "keyReleasedByDevice") && __traits(getOverloads, org_allbinary_graphics_displayable_MyCanvas.MyCanvas, "keyReleasedByDevice").length > 0) alias keyReleasedByDevice = org_allbinary_graphics_displayable_MyCanvas.MyCanvas.keyReleasedByDevice;
    static if (__traits(hasMember, org_allbinary_graphics_displayable_MyCanvas.MyCanvas, "keyRepeatedByDevice") && __traits(getOverloads, org_allbinary_graphics_displayable_MyCanvas.MyCanvas, "keyRepeatedByDevice").length > 0) alias keyRepeatedByDevice = org_allbinary_graphics_displayable_MyCanvas.MyCanvas.keyRepeatedByDevice;
    static if (__traits(hasMember, org_allbinary_graphics_displayable_MyCanvas.MyCanvas, "paint") && __traits(getOverloads, org_allbinary_graphics_displayable_MyCanvas.MyCanvas, "paint").length > 0) alias paint = org_allbinary_graphics_displayable_MyCanvas.MyCanvas.paint;
    

    this(CommandListener cmdListener, string name, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
    {
        super(name, CanvasStrings.getInstance().EMPTY_CHILD_NAME_LIST);
        this.jfields_GameCommandCanvas();
        this.repaintBehavior = RepaintBehavior.getInstance();
        this.foregroundBasicColor = foregroundBasicColor;
        this.backgroundBasicColor = backgroundBasicColor;
        this.foregroundColor = this.foregroundBasicColor.intValue();
        this.backgroundColor = this.backgroundBasicColor.intValue();
        this.initCommands(cmdListener);
        if (cmdListener !is NullCommandListener.NULL_COMMAND_LISTENER) {
            try {
                this.initMenu();
                this.repaintProcessor.process();
            } catch (JException e) {
                throw jthrowable(new JRuntimeException());
            }
        }
    }
    

    void updateMeasurement(Graphics graphics)
    {
        try {
            Font font = graphics.getFont();
            this.logUtil.putF(jstr(new StringMaker().append(this.commonStrings.START).append(this.canvasStrings.FD_WIDTH).appendint(MyFontProcessor.defaultCharWidth(font)).append(this.canvasStrings.FD_HEIGHT).appendint(font.getHeight())), this, this.canvasStrings.UPDATE_MEASUREMENT);
            this.fontHeight = font.getHeight();
            Rectangle rectangle = this.createRectangle(this.menuForm.size());
            this.menuForm.init_(rectangle, FormTypeFactory.getInstance().VERTICAL_CENTER_FORM);
            this.update();
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.canvasStrings.ON_DISPLAY_CHANGE_EVENT, e);
        }
        this.myFontProcessor = MyFontProcessor.getInstance();
    }
    

    void onEvent(AllBinaryEventObject eventObject)
    {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
    }
    

    void onDisplayChangeEvent(DisplayChangeEvent displayChangeEvent)
    {
        this.logUtil.putF(jstr(new StringMaker().append(this.commonStrings.START).append(jstr(DisplayInfoSingleton.getInstance()))), this, this.canvasStrings.ON_DISPLAY_CHANGE_EVENT);
        this.myFontProcessor = this.updateMyFontProcessor;
    }
    

    void initCommands(CommandListener cmdListener)
    {
        this.removeAllCommands();
        this.addCommand(GameCommandsFactory.getInstance().CLOSE_AND_SHOW_GAME_CANVAS);
        this.setCommandListener(cmdListener);
    }
    

    void initMenu()
    {
        ScrollSelectionForm form = this.createForm();
        this.menuForm = form;
        if (form !is ScrollSelectionFormNoneFactory.getInstance()) {
            this.setMenuInputProcessor(new ImmediateCommandFormInputProcessor(new BasicArrayListD(), -1, this, form));
            this.menuPaintable = new FormPaintable(form);
        }
        this.repaintBehavior.onChangeRepaint(this);
    }
    

    ScrollSelectionForm createForm()
    {
        ABCustomItem[] items = new CommandTextItemArrayFactory(new AllCommandsVisitor()).getInstance(this.getCommandStack(), this.backgroundBasicColor, this.foregroundBasicColor);
        Rectangle rectangle = this.createRectangle(cast(int) items.length);
        return CommandCurrentSelectionFormFactory.getInstance(StringUtil.getInstance().EMPTY_STRING, items, rectangle, FormTypeFactory.getInstance().VERTICAL_CENTER_FORM, 15, false, this.backgroundBasicColor, this.foregroundBasicColor);
    }
    

    Rectangle createRectangle(int size)
    {
        int height = size * this.fontHeight;
        int startY = (this.displayInfo.getLastHeight() * 2 / 3) - height;
        PointFactory pointFactory = PointFactory.getInstance();
        Rectangle rectangle = new Rectangle(pointFactory.createXY(30, startY), this.displayInfo.getLastWidth() - 30, startY);
        return rectangle;
    }
    

    void open()
    {
        this.logUtil.putF(this.commonStrings.START, this, "open");
        BasicMotionGesturesHandler.getInstance().addListenerInterface(this.getMenuInputProcessor());
        GameKeyEventHandler.getInstance().addListener(this.getMenuInputProcessor());
        DisplayChangeEventHandler.getInstance().addListenerInterface(this);
    }
    

    void close()
    {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CLOSE);
        BasicMotionGesturesHandler.getInstance().removeListener(this.getMenuInputProcessor());
        GameKeyEventHandler.getInstance().removeListener(this.getMenuInputProcessor());
        DisplayChangeEventHandler.getInstance().removeListener(this);
    }
    

    void update()
    {
        this.repaintProcessor.process();
    }
    

    int getSourceId()
    {
        return GameCommandCanvas.id;
    }
    

    override void keyPressed(int keyCode)
    {
        this.keyPressedByDevice(keyCode, 0);
    }
    

    override void keyReleased(int keyCode)
    {
        this.keyReleasedByDevice(keyCode, 0);
    }
    

    override void keyRepeated(int keyCode)
    {
        this.keyRepeatedByDevice(keyCode, 0);
    }
    

    override void keyPressedByDevice(int keyCode, int deviceId)
    {
        this.logUtil.putF(jstr(new StringMaker().append(CommonSeps.getInstance().SPACE).appendint(keyCode)), this, this.gameInputStrings.KEY_PRESSED);
        this.addGameKeyEvent(keyCode, 0, false);
    }
    

    override void keyReleasedByDevice(int keyCode, int deviceId)
    {
        this.removeGameKeyEvent(keyCode, deviceId, false);
    }
    

    override void keyRepeatedByDevice(int keyCode, int deviceId)
    {
        if (this.isSingleKeyRepeatableProcessing) {
            this.addGameKeyEvent(keyCode, deviceId, true);
        }
    }
    

    private void addGameKeyEvent(int keyCode, int deviceId, bool repeated)
    {
        try {
            GameKey gameKey = this.inputToGameKeyMapping.getInstanceForCanvas(this, keyCode);
            if (gameKey !is this.gameKeyFactory.NONE) {
                GameKeyEvent gameKeyEvent = this.gameKeyEventFactory.getInstanceForInput(this, gameKey);
                this.downGameKeyEventHandler.fireEvent(gameKeyEvent);
                this.downGameKeyEventHandler.getInstanceForDevice(deviceId).fireEvent(gameKeyEvent);
            } else {
                this.logUtil.putF(jstr(new StringMaker().append(this.gameInputStrings.NO_KEY).appendint(keyCode)), this, this.gameInputStrings.ADD_KEY_EVENT);
            }
        } catch (JException e) {
            this.logUtil.put("Key Event Error", this, this.gameInputStrings.ADD_KEY_EVENT, e);
        }
    }
    

    private void removeGameKeyEvent(int keyCode, int deviceId, bool repeated)
    {
        try {
            GameKey gameKey = this.inputToGameKeyMapping.getInstanceForCanvas(this, keyCode);
            if (gameKey !is this.gameKeyFactory.NONE) {
                GameKeyEvent gameKeyEvent = this.gameKeyEventFactory.getInstanceForInput(this, gameKey);
                this.upGameKeyEventHandler.fireEvent(gameKeyEvent);
                this.upGameKeyEventHandler.getInstanceForDevice(deviceId).fireEvent(gameKeyEvent);
            } else {
                this.logUtil.putF(jstr(new StringMaker().append(this.gameInputStrings.NO_KEY).appendint(keyCode)), this, this.gameInputStrings.REMOVE_KEY_EVENT);
            }
        } catch (JException e) {
            this.logUtil.put("Key Event Error", this, this.gameInputStrings.REMOVE_KEY_EVENT, e);
        }
    }
    

    override void paint(Graphics graphics)
    {
        this.myFontProcessor.process(graphics);
        this.menuPaintable.paint(graphics);
        this.repaintBehavior.repaint(this);
    }
    

    private void setMenuInputProcessor(BasicMenuInputProcessor menuInputProcessor)
    {
        this.menuInputProcessor = menuInputProcessor;
    }
    

    BasicMenuInputProcessor getMenuInputProcessor()
    {
        return this.menuInputProcessor;
    }
}

