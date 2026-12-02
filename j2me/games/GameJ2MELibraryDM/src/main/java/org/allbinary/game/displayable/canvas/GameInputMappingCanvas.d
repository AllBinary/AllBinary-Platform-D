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
module org_allbinary_game_displayable_canvas_GameInputMappingCanvas;

import jall;
static import javax_microedition_lcdui_Command;
static import javax_microedition_lcdui_CommandListener;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_game_commands_GameCommandsFactory;
static import org_allbinary_game_input_GameKey;
static import org_allbinary_game_input_GameKeyFactory;
static import org_allbinary_game_input_Input;
static import org_allbinary_game_input_InputFactory;
static import org_allbinary_game_input_PlatformInputMappingFactory;
static import org_allbinary_game_input_mapping_InputMappingInterface;
static import org_allbinary_game_input_mapping_PersistentInputMapping;
static import org_allbinary_game_layer_AllBinaryGameLayerManager;
static import org_allbinary_game_paint_ColorFillBasePaintable;
static import org_allbinary_game_paint_ColorFillPaintableFactory;
static import org_allbinary_game_paint_help_HelpPaintable;
static import org_allbinary_game_paint_help_InputMappingHelpPaintable;
static import org_allbinary_graphics_paint_ProcessPaintable;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_logic_system_security_licensing_AbeClientInformationInterface;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_game_displayable_canvas_GameCommandCanvas;
static import org_allbinary_game_displayable_canvas_GameInputMappingInstructionsCanvas;

class GameInputMappingCanvas : org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas, org_allbinary_game_input_mapping_InputMappingInterface.InputMappingInterface
{
    alias Command = javax_microedition_lcdui_Command.Command;
    alias CommandListener = javax_microedition_lcdui_CommandListener.CommandListener;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias GameCommandsFactory = org_allbinary_game_commands_GameCommandsFactory.GameCommandsFactory;
    alias GameKey = org_allbinary_game_input_GameKey.GameKey;
    alias GameKeyFactory = org_allbinary_game_input_GameKeyFactory.GameKeyFactory;
    alias Input = org_allbinary_game_input_Input.Input;
    alias InputFactory = org_allbinary_game_input_InputFactory.InputFactory;
    alias PlatformInputMappingFactory = org_allbinary_game_input_PlatformInputMappingFactory.PlatformInputMappingFactory;
    alias InputMappingInterface = org_allbinary_game_input_mapping_InputMappingInterface.InputMappingInterface;
    alias PersistentInputMapping = org_allbinary_game_input_mapping_PersistentInputMapping.PersistentInputMapping;
    alias AllBinaryGameLayerManager = org_allbinary_game_layer_AllBinaryGameLayerManager.AllBinaryGameLayerManager;
    alias ColorFillBasePaintable = org_allbinary_game_paint_ColorFillBasePaintable.ColorFillBasePaintable;
    alias ColorFillPaintableFactory = org_allbinary_game_paint_ColorFillPaintableFactory.ColorFillPaintableFactory;
    alias HelpPaintable = org_allbinary_game_paint_help_HelpPaintable.HelpPaintable;
    alias InputMappingHelpPaintable = org_allbinary_game_paint_help_InputMappingHelpPaintable.InputMappingHelpPaintable;
    alias ProcessPaintable = org_allbinary_graphics_paint_ProcessPaintable.ProcessPaintable;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias AbeClientInformationInterface = org_allbinary_logic_system_security_licensing_AbeClientInformationInterface.AbeClientInformationInterface;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias GameCommandCanvas = org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas;
    alias GameInputMappingInstructionsCanvas = org_allbinary_game_displayable_canvas_GameInputMappingInstructionsCanvas.GameInputMappingInstructionsCanvas;
    private ProcessPaintable paintable;
    private InputMappingHelpPaintable helpPaintable;
    ColorFillBasePaintable colorFillPaintable;
    private PersistentInputMapping inputMapping;
    private GameKey NONE;
    private AbeClientInformationInterface abeClientInformation;
    private GameKey selectedGameKey;
    private Input selectedInput;
    private InputFactory inputFactory;
    enum string NAME = "GameInputMappingCanvas";
    private static __gshared Command jcell_DISPLAY;
    static ref Command DISPLAY() { jclinit(); return jcell_DISPLAY; }
    private static __gshared Command jcell_DEFAULT;
    static ref Command DEFAULT() { jclinit(); return jcell_DEFAULT; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_DISPLAY = new Command("Controls", StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 2);
    jcell_DEFAULT = new Command("Default", StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 2);
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GameInputMappingCanvas()
{
    this.NONE = GameKeyFactory.getInstance().NONE;
    this.selectedGameKey = this.NONE;
    this.selectedInput = this.NONE;
    this.inputFactory = InputFactory.getInstance();
}
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas, "close") && __traits(getOverloads, org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas, "close").length > 0) alias close = org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas.close;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas, "initCommands") && __traits(getOverloads, org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas, "initCommands").length > 0) alias initCommands = org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas.initCommands;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas, "keyPressed") && __traits(getOverloads, org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas, "keyPressed").length > 0) alias keyPressed = org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas.keyPressed;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas, "keyReleased") && __traits(getOverloads, org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas, "keyReleased").length > 0) alias keyReleased = org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas.keyReleased;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas, "keyRepeated") && __traits(getOverloads, org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas, "keyRepeated").length > 0) alias keyRepeated = org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas.keyRepeated;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas, "keyPressedByDevice") && __traits(getOverloads, org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas, "keyPressedByDevice").length > 0) alias keyPressedByDevice = org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas.keyPressedByDevice;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas, "update") && __traits(getOverloads, org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas, "update").length > 0) alias update = org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas.update;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas, "paint") && __traits(getOverloads, org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas, "paint").length > 0) alias paint = org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas.paint;
    

    this(AbeClientInformationInterface abeClientInformation, CommandListener commandListener, AllBinaryGameLayerManager allBinaryGameLayerManager, HelpPaintable helpPaintable)
    {
        super(commandListener, GameInputMappingCanvas.NAME, allBinaryGameLayerManager.getBackgroundBasicColor(), allBinaryGameLayerManager.getForegroundBasicColor());
        this.jfields_GameInputMappingCanvas();
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        if (helpPaintable is null) {
            throw jthrowable(new JException("Help Paintable Exception"));
        }
        this.abeClientInformation = abeClientInformation;
        this.helpPaintable = jcast!(InputMappingHelpPaintable)(helpPaintable);
        this.inputMapping = PlatformInputMappingFactory.getInstance().getPersistentInputMappingInstance();
        this.paintable = new ProcessPaintable();
        this.colorFillPaintable = ColorFillPaintableFactory.getInstance_jstatic().getInstance(allBinaryGameLayerManager.getBackgroundBasicColor(), false);
    }
    

    override void close()
    {
        super.close();
        this.paintable.process();
        this.selectedGameKey = this.NONE;
        this.selectedInput = this.NONE;
        this.update();
    }
    

    override void initCommands(CommandListener cmdListener)
    {
        this.removeAllCommands();
        this.addCommand(GameCommandsFactory.getInstance().CLOSE_AND_SHOW_GAME_CANVAS);
        this.addCommand(GameInputMappingCanvas.DEFAULT);
        this.addCommand(GameInputMappingInstructionsCanvas.DISPLAY);
        this.setCommandListener(cmdListener);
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
        this.addGameKey(keyCode, false);
        super.keyPressedByDevice(keyCode, 0);
    }
    

    private void addGameKey(int keyCode, bool repeated)
    {
        try {
            this.logUtil.putF(jstr(new StringMaker().append("Raw Device Key Code: ").append(Integer.toHexString(keyCode))), this, this.gameInputStrings.ADD_KEY_EVENT);
            GameKey gameKey = this.inputToGameKeyMapping.getInstanceForCanvas(this, keyCode);
            Input input = this.inputFactory.getInstanceById(keyCode);
            this.processInputMapping(gameKey, input);
        } catch (JException e) {
            this.logUtil.put("Key Event Error", this, this.gameInputStrings.ADD_KEY_EVENT, e);
        }
    }
    

    void processInputMapping(GameKey gameKey, Input input)
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append("Start Passed GameKey: ");
        stringBuffer.append(this.stringUtil.toString(gameKey));
        stringBuffer.append(" Input: ");
        stringBuffer.append(this.stringUtil.toString(input));
        this.logUtil.putF(jstr(stringBuffer), this, this.commonStrings.PROCESS);
        if (this.selectedGameKey !is this.NONE) {
            this.gameActionCrud(gameKey, input);
        } else {
            this.setSelectedAction(gameKey);
        }
    }
    

    private void setSelectedAction(GameKey gameKey)
    {
        this.logUtil.putF(jstr(new StringMaker().append("Selected GameKey: ").append(this.stringUtil.toString(gameKey))), this, "setSelectedAction");
        this.selectedGameKey = gameKey;
        this.selectedInput = this.NONE;
        this.helpPaintable.update(this.selectedGameKey, this.selectedInput);
        this.repaintBehavior.onChangeRepaint(this);
    }
    

    private void gameActionCrud(GameKey gameKey, Input input)
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append("Start GameKey: ");
        stringBuffer.append(this.stringUtil.toString(this.selectedGameKey));
        stringBuffer.append(" Input: ");
        stringBuffer.append(this.stringUtil.toString(this.selectedInput));
        this.logUtil.putF(jstr(stringBuffer), this, "gameActionCrud");
        if (this.selectedInput is this.NONE) {
            BasicArrayList list = this.inputMapping.getInputMapping().getMappedInput(this.selectedGameKey);
            bool isInputAlreadyMappedToSelectedAction = list.contains(input);
            if (isInputAlreadyMappedToSelectedAction) {
                this.logUtil.putF(jstr(new StringMaker().append("Already Mapped Input: ").append(this.stringUtil.toString(input))), this, "gameActionCrud");
                this.selectedInput = input;
                this.helpPaintable.update(this.selectedGameKey, this.selectedInput);
                this.repaintBehavior.onChangeRepaint(this);
            } else {
                this.addNewMapping(gameKey, input);
            }
        } else if (this.inputMapping.isDelete(input)) {
            this.deleteCurrentMapping();
        } else {
            this.setSelectedAction(gameKey);
        }
    }
    

    private void addNewMapping(GameKey gameKey, Input input)
    {
        string METHOD_NAME = "addNewMapping";
        this.logUtil.putF(this.commonStrings.START, this, METHOD_NAME);
        bool isInputAlreadyMapped = this.inputMapping.getInputMapping().isMapped(input);
        if (!isInputAlreadyMapped && !this.inputMapping.isSystemInput(input)) {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append("Add Key Mapping : GameKey: ");
            stringBuffer.append(this.stringUtil.toString(this.selectedGameKey));
            stringBuffer.append(" Input: ");
            stringBuffer.append(this.stringUtil.toString(this.selectedInput));
            this.logUtil.putF(jstr(stringBuffer), this, METHOD_NAME);
            this.inputMapping.getInputMapping().add(this.selectedGameKey, input);
            this.selectedInput = input;
            this.update();
        } else {
            this.logUtil.putF("Unable to add Mapping since one already exists or is MENU, HOME, or BACK key and setting selected action to what it is already mapped to", this, METHOD_NAME);
            this.setSelectedAction(gameKey);
        }
    }
    

    private void deleteCurrentMapping()
    {
        string METHOD_NAME = "deleteCurrentMapping";
        BasicArrayList list = this.inputMapping.getInputMapping().getMappedInput(this.selectedGameKey);
        if (list.size() > 1) {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append("Start GameKey: ");
            stringBuffer.append("Remove Key Mapping: GameKey: ");
            stringBuffer.append(this.stringUtil.toString(this.selectedGameKey));
            stringBuffer.append(" Input: ");
            stringBuffer.append(this.stringUtil.toString(this.selectedInput));
            this.logUtil.putF(jstr(stringBuffer), this, METHOD_NAME);
            this.inputMapping.getInputMapping().remove(this.selectedGameKey, this.selectedInput);
            this.selectedInput = this.NONE;
            this.update();
        } else {
            this.logUtil.putF("Can't Remove Last Key Mapping", this, METHOD_NAME);
        }
    }
    

    void setDefault()
    {
        this.inputMapping.setDefault(this.abeClientInformation);
        this.helpPaintable.update(this.NONE, this.NONE);
        this.repaintBehavior.onChangeRepaint(this);
    }
    

    override void update()
    {
        this.inputMapping.update(this.abeClientInformation);
        this.helpPaintable.update(this.selectedGameKey, this.selectedInput);
        this.repaintBehavior.onChangeRepaint(this);
    }
    

    override void paint(Graphics graphics)
    {
        this.colorFillPaintable.paint(graphics);
        this.helpPaintable.paint(graphics);
        this.paintable.paint(graphics);
        super.paint(graphics);
    }
}

