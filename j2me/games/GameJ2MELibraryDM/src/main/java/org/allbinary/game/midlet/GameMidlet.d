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
module org_allbinary_game_midlet_GameMidlet;

import jall;
static import java_util_Enumeration;
static import javax_microedition_lcdui_Canvas;
static import javax_microedition_lcdui_Command;
static import javax_microedition_lcdui_CommandListener;
static import javax_microedition_lcdui_Displayable;
static import javax_microedition_lcdui_NullCanvas;
static import javax_microedition_midlet_MIDletStateChangeException;
static import org_allbinary_J2MEUtil;
static import org_allbinary_TsUtil;
static import org_allbinary_business_advertisement_GameAdStateFactory;
static import org_allbinary_canvas_FullScreenUtil;
static import org_allbinary_canvas_GameStatisticsFactory;
static import org_allbinary_debug_DebugFactory;
static import org_allbinary_debug_DebugInterface;
static import org_allbinary_game_GameAdState;
static import org_allbinary_game_GameInfo;
static import org_allbinary_game_GameMode;
static import org_allbinary_game_GameStrings;
static import org_allbinary_game_GameTypeFactory;
static import org_allbinary_game_PlayerTypesFactory;
static import org_allbinary_game_commands_GameCommandsFactory;
static import org_allbinary_game_configuration_GameOptionsForm;
static import org_allbinary_game_configuration_GameOptionsFormFactory;
static import org_allbinary_game_configuration_InGameFeatures;
static import org_allbinary_game_configuration_InGameOptionsForm;
static import org_allbinary_game_configuration_InGameOptionsFormFactory;
static import org_allbinary_game_configuration_LoadGameForm;
static import org_allbinary_game_configuration_event_ChangedGameFeatureListener;
static import org_allbinary_game_configuration_event_GameFeatureEventHandler;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_game_configuration_feature_GameFeatureFormUtil;
static import org_allbinary_game_configuration_feature_MainFeatureFactory;
static import org_allbinary_game_configuration_persistance_GamePersistanceSingleton;
static import org_allbinary_game_configuration_persistance_KeyValuePersistance;
static import org_allbinary_game_displayable_canvas_AllBinaryGameCanvas;
static import org_allbinary_game_displayable_canvas_BasicPaintablesCanvas;
static import org_allbinary_game_displayable_canvas_DemoCanvas;
static import org_allbinary_game_displayable_canvas_GameCanvasRunnableInterface;
static import org_allbinary_game_displayable_canvas_GameEventHandlerUtil;
static import org_allbinary_game_displayable_canvas_GameInputMappingCanvas;
static import org_allbinary_game_displayable_canvas_GameInputMappingInstructionsCanvas;
static import org_allbinary_game_displayable_canvas_MenuListener;
static import org_allbinary_game_displayable_canvas_NullGameCanvasRunnable;
static import org_allbinary_game_input_TextNotificationUtil;
static import org_allbinary_game_layer_AllBinaryGameLayerManager;
static import org_allbinary_game_layer_hud_event_GameNotificationEventHandler;
static import org_allbinary_game_paint_help_HelpPaintable;
static import org_allbinary_game_score_HighScoreCommands;
static import org_allbinary_game_score_HighScoreCommandsFactory;
static import org_allbinary_game_score_displayable_HighScoreTextBox;
static import org_allbinary_game_score_displayable_HighScoreUtil;
static import org_allbinary_game_score_displayable_HighScoresCanvas;
static import org_allbinary_game_state_GameStateFactory;
static import org_allbinary_graphics_ResizableListenerHandler;
static import org_allbinary_graphics_canvas_transition_progress_ProgressCanvas;
static import org_allbinary_graphics_canvas_transition_progress_ProgressCanvasFactory;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_graphics_color_ColorChangeEventHandler;
static import org_allbinary_graphics_displayable_CanvasStrings;
static import org_allbinary_graphics_displayable_MyCanvas;
static import org_allbinary_graphics_displayable_command_MyCommandsFactory;
static import org_allbinary_graphics_displayable_screen_AboutCommandProcessor;
static import org_allbinary_graphics_displayable_screen_AboutPaintableFactory;
static import org_allbinary_graphics_displayable_screen_CommandForm;
static import org_allbinary_graphics_displayable_screen_WebCommandProcessor;
static import org_allbinary_input_AllBinarySensorManager;
static import org_allbinary_input_event_VirtualKeyboardEventHandler;
static import org_allbinary_input_motion_gesture_observer_BasicMotionGesturesHandler;
static import org_allbinary_logic_communication_log_ForcedLogUtil;
static import org_allbinary_logic_communication_log_PreLogUtil;
static import org_allbinary_logic_math_SmallIntegerSingletonFactory;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_system_security_licensing_ClientInformationFactory;
static import org_allbinary_logic_system_security_licensing_InApplicationPurchaseFactory;
static import org_allbinary_logic_system_security_licensing_LockableFeature;
static import org_allbinary_logic_system_security_licensing_LockableFeatureFactory;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_logic_util_event_EventStrings;
static import org_allbinary_media_audio_AllBinaryMediaManager;
static import org_allbinary_midlet_MidletStrings;
static import org_allbinary_midlet_ProgressMidlet;
static import org_allbinary_thread_NullThread;
static import org_allbinary_thread_ThreadFactoryUtil;
static import org_allbinary_thread_ThreadUtil;
static import org_allbinary_time_TimeDelayHelper;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_EnumerationUtil;
static import org_allbinary_logic_StdUtil;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_game_midlet_GameMidletStateFactory;
static import org_allbinary_game_midlet_GameMidletEventHandler;
static import org_allbinary_game_midlet_DemoGameMidletEvent;
static import org_allbinary_game_midlet_DemoGameMidletStateFactory;

class GameMidlet : org_allbinary_midlet_ProgressMidlet.ProgressMidlet, javax_microedition_lcdui_CommandListener.CommandListener
{
    alias Enumeration = java_util_Enumeration.Enumeration;
    alias Canvas = javax_microedition_lcdui_Canvas.Canvas;
    alias Command = javax_microedition_lcdui_Command.Command;
    alias CommandListener = javax_microedition_lcdui_CommandListener.CommandListener;
    alias Displayable = javax_microedition_lcdui_Displayable.Displayable;
    alias NullCanvas = javax_microedition_lcdui_NullCanvas.NullCanvas;
    alias MIDletStateChangeException = javax_microedition_midlet_MIDletStateChangeException.MIDletStateChangeException;
    alias J2MEUtil = org_allbinary_J2MEUtil.J2MEUtil;
    alias TsUtil = org_allbinary_TsUtil.TsUtil;
    alias GameAdStateFactory = org_allbinary_business_advertisement_GameAdStateFactory.GameAdStateFactory;
    alias FullScreenUtil = org_allbinary_canvas_FullScreenUtil.FullScreenUtil;
    alias GameStatisticsFactory = org_allbinary_canvas_GameStatisticsFactory.GameStatisticsFactory;
    alias DebugFactory = org_allbinary_debug_DebugFactory.DebugFactory;
    alias DebugInterface = org_allbinary_debug_DebugInterface.DebugInterface;
    alias GameAdState = org_allbinary_game_GameAdState.GameAdState;
    alias GameInfo = org_allbinary_game_GameInfo.GameInfo;
    alias GameMode = org_allbinary_game_GameMode.GameMode;
    alias GameStrings = org_allbinary_game_GameStrings.GameStrings;
    alias GameTypeFactory = org_allbinary_game_GameTypeFactory.GameTypeFactory;
    alias PlayerTypesFactory = org_allbinary_game_PlayerTypesFactory.PlayerTypesFactory;
    alias GameCommandsFactory = org_allbinary_game_commands_GameCommandsFactory.GameCommandsFactory;
    alias GameOptionsForm = org_allbinary_game_configuration_GameOptionsForm.GameOptionsForm;
    alias GameOptionsFormFactory = org_allbinary_game_configuration_GameOptionsFormFactory.GameOptionsFormFactory;
    alias InGameFeatures = org_allbinary_game_configuration_InGameFeatures.InGameFeatures;
    alias InGameOptionsForm = org_allbinary_game_configuration_InGameOptionsForm.InGameOptionsForm;
    alias InGameOptionsFormFactory = org_allbinary_game_configuration_InGameOptionsFormFactory.InGameOptionsFormFactory;
    alias LoadGameForm = org_allbinary_game_configuration_LoadGameForm.LoadGameForm;
    alias ChangedGameFeatureListener = org_allbinary_game_configuration_event_ChangedGameFeatureListener.ChangedGameFeatureListener;
    alias GameFeatureEventHandler = org_allbinary_game_configuration_event_GameFeatureEventHandler.GameFeatureEventHandler;
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias GameFeatureFormUtil = org_allbinary_game_configuration_feature_GameFeatureFormUtil.GameFeatureFormUtil;
    alias MainFeatureFactory = org_allbinary_game_configuration_feature_MainFeatureFactory.MainFeatureFactory;
    alias GamePersistanceSingleton = org_allbinary_game_configuration_persistance_GamePersistanceSingleton.GamePersistanceSingleton;
    alias KeyValuePersistance = org_allbinary_game_configuration_persistance_KeyValuePersistance.KeyValuePersistance;
    alias AllBinaryGameCanvas = org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas;
    alias BasicPaintablesCanvas = org_allbinary_game_displayable_canvas_BasicPaintablesCanvas.BasicPaintablesCanvas;
    alias DemoCanvas = org_allbinary_game_displayable_canvas_DemoCanvas.DemoCanvas;
    alias GameCanvasRunnableInterface = org_allbinary_game_displayable_canvas_GameCanvasRunnableInterface.GameCanvasRunnableInterface;
    alias GameEventHandlerUtil = org_allbinary_game_displayable_canvas_GameEventHandlerUtil.GameEventHandlerUtil;
    alias GameInputMappingCanvas = org_allbinary_game_displayable_canvas_GameInputMappingCanvas.GameInputMappingCanvas;
    alias GameInputMappingInstructionsCanvas = org_allbinary_game_displayable_canvas_GameInputMappingInstructionsCanvas.GameInputMappingInstructionsCanvas;
    alias MenuListener = org_allbinary_game_displayable_canvas_MenuListener.MenuListener;
    alias NullGameCanvasRunnable = org_allbinary_game_displayable_canvas_NullGameCanvasRunnable.NullGameCanvasRunnable;
    alias TextNotificationUtil = org_allbinary_game_input_TextNotificationUtil.TextNotificationUtil;
    alias AllBinaryGameLayerManager = org_allbinary_game_layer_AllBinaryGameLayerManager.AllBinaryGameLayerManager;
    alias GameNotificationEventHandler = org_allbinary_game_layer_hud_event_GameNotificationEventHandler.GameNotificationEventHandler;
    alias HelpPaintable = org_allbinary_game_paint_help_HelpPaintable.HelpPaintable;
    alias HighScoreCommands = org_allbinary_game_score_HighScoreCommands.HighScoreCommands;
    alias HighScoreCommandsFactory = org_allbinary_game_score_HighScoreCommandsFactory.HighScoreCommandsFactory;
    alias HighScoreTextBox = org_allbinary_game_score_displayable_HighScoreTextBox.HighScoreTextBox;
    alias HighScoreUtil = org_allbinary_game_score_displayable_HighScoreUtil.HighScoreUtil;
    alias HighScoresCanvas = org_allbinary_game_score_displayable_HighScoresCanvas.HighScoresCanvas;
    alias GameStateFactory = org_allbinary_game_state_GameStateFactory.GameStateFactory;
    alias ResizableListenerHandler = org_allbinary_graphics_ResizableListenerHandler.ResizableListenerHandler;
    alias ProgressCanvas = org_allbinary_graphics_canvas_transition_progress_ProgressCanvas.ProgressCanvas;
    alias ProgressCanvasFactory = org_allbinary_graphics_canvas_transition_progress_ProgressCanvasFactory.ProgressCanvasFactory;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias ColorChangeEventHandler = org_allbinary_graphics_color_ColorChangeEventHandler.ColorChangeEventHandler;
    alias CanvasStrings = org_allbinary_graphics_displayable_CanvasStrings.CanvasStrings;
    alias MyCanvas = org_allbinary_graphics_displayable_MyCanvas.MyCanvas;
    alias MyCommandsFactory = org_allbinary_graphics_displayable_command_MyCommandsFactory.MyCommandsFactory;
    alias AboutCommandProcessor = org_allbinary_graphics_displayable_screen_AboutCommandProcessor.AboutCommandProcessor;
    alias AboutPaintableFactory = org_allbinary_graphics_displayable_screen_AboutPaintableFactory.AboutPaintableFactory;
    alias CommandForm = org_allbinary_graphics_displayable_screen_CommandForm.CommandForm;
    alias WebCommandProcessor = org_allbinary_graphics_displayable_screen_WebCommandProcessor.WebCommandProcessor;
    alias AllBinarySensorManager = org_allbinary_input_AllBinarySensorManager.AllBinarySensorManager;
    alias VirtualKeyboardEventHandler = org_allbinary_input_event_VirtualKeyboardEventHandler.VirtualKeyboardEventHandler;
    alias BasicMotionGesturesHandler = org_allbinary_input_motion_gesture_observer_BasicMotionGesturesHandler.BasicMotionGesturesHandler;
    alias ForcedLogUtil = org_allbinary_logic_communication_log_ForcedLogUtil.ForcedLogUtil;
    alias PreLogUtil = org_allbinary_logic_communication_log_PreLogUtil.PreLogUtil;
    alias SmallIntegerSingletonFactory = org_allbinary_logic_math_SmallIntegerSingletonFactory.SmallIntegerSingletonFactory;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias ClientInformationFactory = org_allbinary_logic_system_security_licensing_ClientInformationFactory.ClientInformationFactory;
    alias InApplicationPurchaseFactory = org_allbinary_logic_system_security_licensing_InApplicationPurchaseFactory.InApplicationPurchaseFactory;
    alias LockableFeature = org_allbinary_logic_system_security_licensing_LockableFeature.LockableFeature;
    alias LockableFeatureFactory = org_allbinary_logic_system_security_licensing_LockableFeatureFactory.LockableFeatureFactory;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias EventStrings = org_allbinary_logic_util_event_EventStrings.EventStrings;
    alias AllBinaryMediaManager = org_allbinary_media_audio_AllBinaryMediaManager.AllBinaryMediaManager;
    alias MidletStrings = org_allbinary_midlet_MidletStrings.MidletStrings;
    alias ProgressMidlet = org_allbinary_midlet_ProgressMidlet.ProgressMidlet;
    alias NullThread = org_allbinary_thread_NullThread.NullThread;
    alias ThreadFactoryUtil = org_allbinary_thread_ThreadFactoryUtil.ThreadFactoryUtil;
    alias ThreadUtil = org_allbinary_thread_ThreadUtil.ThreadUtil;
    alias TimeDelayHelper = org_allbinary_time_TimeDelayHelper.TimeDelayHelper;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias EnumerationUtil = org_allbinary_util_EnumerationUtil.EnumerationUtil;
    alias StdUtil = org_allbinary_logic_StdUtil.StdUtil;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias GameMidletStateFactory = org_allbinary_game_midlet_GameMidletStateFactory.GameMidletStateFactory;
    alias GameMidletEventHandler = org_allbinary_game_midlet_GameMidletEventHandler.GameMidletEventHandler;
    alias DemoGameMidletEvent = org_allbinary_game_midlet_DemoGameMidletEvent.DemoGameMidletEvent;
    alias DemoGameMidletStateFactory = org_allbinary_game_midlet_DemoGameMidletStateFactory.DemoGameMidletStateFactory;
    private EnumerationUtil enumerationUtil;
    BasicColorFactory basicColorFactory;
    Features features;
    MidletStrings midletStrings;
    MyCommandsFactory myCommandsFactory;
    GameStrings gameStrings;
    GameAdStateFactory gameAdStateFactory;
    GameStateFactory gameStateFactory;
    TsUtil tsUtil;
    private string DISPLAYABLE = " Displayable: ";
    private string COMMAND_NAME = "command Name/Label: ";
    private string NO_COMMAND = "No Command";
    private string NO_DISPLAYABLE = "No Displayable";
    private string COMMAND_ACTION;
    private string PAUSE_APP_BACKGROUND = "pauseAppBackground";
    private string UN_PAUSE_APP_BACKGROUND = "unPauseAppBackground";
    private AboutCommandProcessor aboutCommandProcessor;
    private WebCommandProcessor webCommandProcessor;
    private GameMidletStateFactory gameMidletStateFactory;
    TimeDelayHelper gameStartTimeHelper;
    private FullScreenUtil fullScreenUtil;
    private DebugInterface debugInterface;
    private GameCanvasRunnableInterface allbinaryGameCanvasRunnableInterface;
    private Thread thread;
    private CommandForm loadGameForm;
    private bool isFullScreen;
    private bool resized;
    private bool startedBefore = false;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GameMidlet()
{
    this.enumerationUtil = EnumerationUtil.getInstance();
    this.basicColorFactory = BasicColorFactory.getInstance();
    this.features = Features.getInstance();
    this.midletStrings = MidletStrings.getInstance();
    this.myCommandsFactory = MyCommandsFactory.getInstance();
    this.gameStrings = GameStrings.getInstance();
    this.gameAdStateFactory = GameAdStateFactory.getInstance();
    this.gameStateFactory = GameStateFactory.getInstance();
    this.tsUtil = TsUtil.getInstance();
    this.COMMAND_ACTION = jstr(new StringMaker().append("GameMidlet::").append(this.midletStrings.COMMAND_ACTION));
    this.aboutCommandProcessor = AboutCommandProcessor.getInstance();
    this.webCommandProcessor = WebCommandProcessor.getInstance();
    this.gameMidletStateFactory = GameMidletStateFactory.getInstance();
    this.gameStartTimeHelper = new TimeDelayHelper(240);
    this.fullScreenUtil = FullScreenUtil.getInstance();
    this.allbinaryGameCanvasRunnableInterface = NullGameCanvasRunnable.NULL_GAME_CANVAS_RUNNABLE;
    this.thread = NullThread.NULL_THREAD;
}
    static if (__traits(hasMember, org_allbinary_midlet_ProgressMidlet.ProgressMidlet, "pauseApp") && __traits(getOverloads, org_allbinary_midlet_ProgressMidlet.ProgressMidlet, "pauseApp").length > 0) alias pauseApp = org_allbinary_midlet_ProgressMidlet.ProgressMidlet.pauseApp;
    static if (__traits(hasMember, org_allbinary_midlet_ProgressMidlet.ProgressMidlet, "destroyAppInRunnable") && __traits(getOverloads, org_allbinary_midlet_ProgressMidlet.ProgressMidlet, "destroyAppInRunnable").length > 0) alias destroyAppInRunnable = org_allbinary_midlet_ProgressMidlet.ProgressMidlet.destroyAppInRunnable;
    static if (__traits(hasMember, org_allbinary_midlet_ProgressMidlet.ProgressMidlet, "destroyApp") && __traits(getOverloads, org_allbinary_midlet_ProgressMidlet.ProgressMidlet, "destroyApp").length > 0) alias destroyApp = org_allbinary_midlet_ProgressMidlet.ProgressMidlet.destroyApp;
    static if (__traits(hasMember, org_allbinary_midlet_ProgressMidlet.ProgressMidlet, "startApp") && __traits(getOverloads, org_allbinary_midlet_ProgressMidlet.ProgressMidlet, "startApp").length > 0) alias startApp = org_allbinary_midlet_ProgressMidlet.ProgressMidlet.startApp;
    static if (__traits(hasMember, org_allbinary_midlet_ProgressMidlet.ProgressMidlet, "commandAction") && __traits(getOverloads, org_allbinary_midlet_ProgressMidlet.ProgressMidlet, "commandAction").length > 0) alias commandAction = org_allbinary_midlet_ProgressMidlet.ProgressMidlet.commandAction;
    static if (__traits(hasMember, org_allbinary_midlet_ProgressMidlet.ProgressMidlet, "getCurrentStateHashtable") && __traits(getOverloads, org_allbinary_midlet_ProgressMidlet.ProgressMidlet, "getCurrentStateHashtable").length > 0) alias getCurrentStateHashtable = org_allbinary_midlet_ProgressMidlet.ProgressMidlet.getCurrentStateHashtable;
    

    this(ClientInformationFactory clientInformationFactory)
    {
        super(clientInformationFactory);
        this.jfields_GameMidlet();
        SmallIntegerSingletonFactory.getInstance().initWithRange(0x291, 6);
        this.loadGameForm = CommandForm.getNullCommandForm();
        ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
        progressCanvas.init_(this);
        GameFeatureEventHandler.getInstance().addListenerInterface(ChangedGameFeatureListener.getInstance());
        GamePersistanceSingleton.getInstance().clear();
        this.debugInterface = DebugFactory.getInstance();
        this.init_();
    }
    

    void init_()
    {
    }
    

    void setDemo()
    {
        throw jthrowable(new JException(this.commonStrings.NOT_IMPLEMENTED));
    }
    

    void createGame()
    {
        throw jthrowable(new JException(this.commonStrings.NOT_IMPLEMENTED));
    }
    

    void mediaShutdown()
    {
        throw jthrowable(new JException(this.commonStrings.NOT_IMPLEMENTED));
    }
    

    void stopAll()
    {
    }
    

    override void pauseApp()
    {
        this.pauseAppBackground(true);
        GameAdState gameAdState = this.gameAdStateFactory.getCurrentInstance();
        gameAdState.getAdvertisements().stopAll();
    }
    

    void pauseAppBackground(bool background)
    {
        this.logUtil.putF(this.commonStrings.START, this, this.PAUSE_APP_BACKGROUND);
        if (this.allbinaryGameCanvasRunnableInterface !is NullGameCanvasRunnable.NULL_GAME_CANVAS_RUNNABLE) {
            this.allbinaryGameCanvasRunnableInterface.pause();
        } else {
            this.logUtil.putF("<<<<<< Null", this, this.PAUSE_APP_BACKGROUND);
        }
        AllBinarySensorManager.getInstance().shutdown();
    }
    

    void unPauseApp()
    {
        this.unPauseAppBackground(true);
        GameAdState gameAdState = this.gameAdStateFactory.getCurrentInstance();
        gameAdState.getAdvertisements().startAll();
    }
    

    void unPauseAppBackground(bool background)
    {
        this.logUtil.putF(this.commonStrings.START, this, this.UN_PAUSE_APP_BACKGROUND);
        AllBinarySensorManager.getInstance().init_();
        GameCanvasRunnableInterface gameCanvasRunnableInterface = this.allbinaryGameCanvasRunnableInterface;
        if (gameCanvasRunnableInterface !is NullGameCanvasRunnable.NULL_GAME_CANVAS_RUNNABLE) {
            gameCanvasRunnableInterface.unPause();
        } else {
            this.logUtil.putF("<<<<<< Null", this, this.UN_PAUSE_APP_BACKGROUND);
        }
    }
    

    override void destroyAppInRunnable(bool unconditional, bool isProgress)
    {
        ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
        if (isProgress) {
            progressCanvas.start();
            this.commandAction(this.myCommandsFactory.SET_DISPLAYABLE, progressCanvas);
        }
        this.destroyApp(unconditional);
        if (isProgress) {
            progressCanvas.end();
        }
    }
    

    override void destroyApp(bool unconditional)
    {
        string METHOD_NAME = "GameMidlet::destroyApp";
        try {
            PreLogUtil.put(jstr(GameStatisticsFactory.getInstance()), this, METHOD_NAME);
            GameAdState gameAdState = this.gameAdStateFactory.getCurrentInstance();
            gameAdState.getAdvertisements().stopAll();
            if (!this.isDestroyed()) {
                this.stopGameCanvasRunnableInterface();
                this.setGameCanvasRunnableInterface(NullGameCanvasRunnable.NULL_GAME_CANVAS_RUNNABLE);
                this.mediaShutdown();
            } else {
                this.logUtil.putF("Midlet Managment Error: Midlet Should Only Be Destroyed Once", this, METHOD_NAME);
            }
            super.destroyApp(true);
            PreLogUtil.put(this.commonStrings.END, this, METHOD_NAME);
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, METHOD_NAME, e);
        }
        this.logUtil.putF(this.commonStrings.END, this, METHOD_NAME);
    }
    

    override void startApp()
    {
        try {
            GameAdState gameAdState = this.gameAdStateFactory.getCurrentInstance();
            gameAdState.getAdvertisements().startAll();
            string START_APP = "startApp";
            this.logUtil.putF(this.commonStrings.START, this, START_APP);
            JObject gameCanvasRunnableInterface = this.allbinaryGameCanvasRunnableInterface;
            if (gameCanvasRunnableInterface is NullGameCanvasRunnable.NULL_GAME_CANVAS_RUNNABLE) {
                this.gameMidletStateFactory.setCurrentGameState(this.gameStateFactory.NO_GAME_STATE);
                this.setDemo();
            } else {
                this.logUtil.putF("GameCanvasRunnableInterface is available", this, START_APP);
                if (gameCanvasRunnableInterface is this.getCurrentDisplayable()) {
                    this.unPauseAppBackground(false);
                } else {
                    this.logUtil.putF("GameCanvasRunnableInterface is not current displayable", this, START_APP);
                }
            }
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "startApp", e);
            this.destroyApp(false);
            this.notifyDestroyed();
        }
    }
    

    override void commandAction(Command command, Displayable displayable)
    {
        try {
            string displayableAsString = this.NO_DISPLAYABLE;
            if (displayable !is null) {
                displayableAsString = jstr(displayable);
            }
            string label = this.NO_COMMAND;
            if (command !is null) {
                label = command.getLabel();
            }
            PreLogUtil.put(jstr(new StringMaker().append(this.COMMAND_NAME).append(label).append(this.DISPLAYABLE).append(displayableAsString)), this, this.COMMAND_ACTION);
            GameCommandsFactory gameCommandsFactory = GameCommandsFactory.getInstance();
            GameCanvasRunnableInterface allbinaryGameCanvasRunnableInterface = this.allbinaryGameCanvasRunnableInterface;
            JObject gameCanvasRunnableInterface = allbinaryGameCanvasRunnableInterface;
            if (command is gameCommandsFactory.SHOW_GAME_CANVAS) {
                if (this.getDisplay().getCurrent() !is gameCanvasRunnableInterface && allbinaryGameCanvasRunnableInterface.getType() != NullGameCanvasRunnable.NULL_GAME_CANVAS_RUNNABLE.getType()) {
                    this.setDisplay(jcast!(Displayable)(gameCanvasRunnableInterface));
                }
                this.unPauseAppBackground(false);
            } else if (command is gameCommandsFactory.CLOSE_AND_SHOW_GAME_CANVAS) {
                MenuListener menuListener = jcast!(MenuListener)(displayable);
                menuListener.close();
                this.setDisplay(jcast!(Displayable)(gameCanvasRunnableInterface));
                this.unPauseAppBackground(false);
            } else if (command is gameCommandsFactory.EXIT_COMMAND) {
                if (GameMidletEventHandler.getInstance().getEventListenerInterfaceListP().size() == 0) {
                    this.exitProgress(true);
                }
                GameMidletEventHandler.getInstance().fireEvent(new DemoGameMidletEvent(this, DemoGameMidletStateFactory.getInstance().NONE));
            } else if (command is gameCommandsFactory.EXIT_WITHOUT_PROGRESS_COMMAND) {
                this.exitProgress(false);
            } else if (command is gameCommandsFactory.START_COMMAND || command is gameCommandsFactory.RESTART_COMMAND || command is gameCommandsFactory.CONTINUE_COMMAND) {
                if (this.gameMidletStateFactory.getCurrentGameState() !is this.gameStateFactory.PLAYING_GAME_STATE || command is gameCommandsFactory.RESTART_COMMAND) {
                    if (this.gameStartTimeHelper.isTimeTNT()) {
                        if (command is gameCommandsFactory.START_COMMAND && this.isDemoLoading()) {
                            this.logUtil.putF("Trying to Start Game Before Loading Complete", this, this.midletStrings.COMMAND_ACTION);
                        } else {
                            this.startedBefore = true;
                            this.createGame();
                            this.gameMidletStateFactory.setCurrentGameState(this.gameStateFactory.PLAYING_GAME_STATE);
                        }
                    } else {
                        this.logUtil.putF("Starting Game Too Often", this, this.midletStrings.COMMAND_ACTION);
                    }
                } else {
                    this.logUtil.putF("Already in playing state", this, this.COMMAND_ACTION);
                }
            } else if (command is gameCommandsFactory.BUY_COMMAND) {
                InApplicationPurchaseFactory inApplicationPurchaseFactory = InApplicationPurchaseFactory.getInstance();
                BasicArrayList list = LockableFeatureFactory.getInstance().getList();
                LockableFeature lockableFeature = jcast!(LockableFeature)(list.get(0));
                if (list.size() > 0 && !inApplicationPurchaseFactory.isPurchased(lockableFeature)) {
                    inApplicationPurchaseFactory.purchase(lockableFeature);
                } else {
                    TextNotificationUtil.getInstance().fireSuccess("Already Purchased");
                }
            } else if (command is gameCommandsFactory.QUIT_COMMAND) {
                if (this.gameStartTimeHelper.isTimeTNT()) {
                    if ((jcast!(HighScoreTextBox)(displayable) !is null)) {
                        MenuListener menuListener = jcast!(MenuListener)(displayable);
                        menuListener.close();
                    }
                    this.stopGameCanvasRunnableInterface();
                    this.gameMidletStateFactory.setCurrentGameState(this.gameStateFactory.NO_GAME_STATE);
                    this.setDemo();
                }
            } else if (command is this.myCommandsFactory.RESUME_COMMAND) {
                this.unPauseAppBackground(false);
            } else if (command is this.myCommandsFactory.PAUSE_COMMAND) {
                this.pauseAppBackground(false);
            } else if (command is this.myCommandsFactory.SET_DISPLAYABLE) {
                this.pauseAppBackground(false);
                this.setDisplay(displayable);
            } else if (command is gameCommandsFactory.SET_MENU_DISPLAYABLE) {
                this.pauseAppBackground(false);
                MenuListener menuListener = jcast!(MenuListener)(displayable);
                menuListener.open();
                this.setDisplay(displayable);
            } else if (command is gameCommandsFactory.START_TRACE) {
                this.debugInterface.start();
                AllBinaryGameCanvas gameCanvas = jcast!(AllBinaryGameCanvas)(allbinaryGameCanvasRunnableInterface);
                gameCanvas.addCommand(gameCommandsFactory.STOP_TRACE);
                gameCanvas.removeCommand(gameCommandsFactory.START_TRACE);
            } else if (command is gameCommandsFactory.STOP_TRACE) {
                this.pauseAppBackground(false);
                this.debugInterface.stop();
                this.unPauseAppBackground(false);
                AllBinaryGameCanvas gameCanvas = jcast!(AllBinaryGameCanvas)(allbinaryGameCanvasRunnableInterface);
                gameCanvas.addCommand(gameCommandsFactory.START_TRACE);
                gameCanvas.removeCommand(gameCommandsFactory.STOP_TRACE);
            } else if (command is gameCommandsFactory.DEFAULT_OPTIONS) {
                Displayable tempDisplayable = displayable;
                if ((jcast!(GameOptionsForm)(tempDisplayable) !is null)) {
                    GameFeatureFormUtil.getInstance().setDefault(jcast!(CommandForm)(tempDisplayable));
                }
            } else if (command is GameInputMappingInstructionsCanvas.DISPLAY) {
                Displayable tempDisplayable = displayable;
                if ((jcast!(GameInputMappingCanvas)(tempDisplayable) !is null)) {
                    GameInputMappingCanvas gameInputMappingCanvas = jcast!(GameInputMappingCanvas)(tempDisplayable);
                    gameInputMappingCanvas.update();
                }
                this.commandAction(gameCommandsFactory.SET_MENU_DISPLAYABLE, this.getInputMappingInstructionsCanvas());
            } else if (HighScoreCommandsFactory.getInstance().isHighScoreCommand(command)) {
                Displayable tempDisplayable = displayable;
                if ((jcast!(HighScoresCanvas)(tempDisplayable) !is null)) {
                    HighScoresCanvas highScoresCanvas = jcast!(HighScoresCanvas)(tempDisplayable);
                    highScoresCanvas.updateCommand(command);
                }
            } else if (command is HighScoreCommands.getInstance().DISPLAY) {
                this.commandAction(gameCommandsFactory.SET_MENU_DISPLAYABLE, this.createHighScoresCanvas());
            } else if (command is GameInputMappingInstructionsCanvas.CLOSE) {
                MenuListener menuListener = jcast!(MenuListener)(displayable);
                menuListener.close();
                this.commandAction(GameInputMappingCanvas.DISPLAY, NullCanvas.NULL_CANVAS);
            } else if (command is GameInputMappingCanvas.DISPLAY) {
                if (J2MEUtil.isHTML()) {
                    this.pauseAppBackground(false);
                }
                this.commandAction(gameCommandsFactory.SET_MENU_DISPLAYABLE, this.getInputMappingCanvas());
            } else if (command is GameInputMappingCanvas.DEFAULT) {
                Displayable tempDisplayable = displayable;
                if ((jcast!(GameInputMappingCanvas)(tempDisplayable) !is null)) {
                    GameInputMappingCanvas gameInputMappingCanvas = jcast!(GameInputMappingCanvas)(tempDisplayable);
                    gameInputMappingCanvas.setDefault();
                }
            } else if (command is InGameOptionsForm.DISPLAY) {
                this.pauseAppBackground(false);
                ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
                progressCanvas.addNormalPortion(50, "In Game Options");
                AllBinaryGameLayerManager layerManager = this.createGameLayerManager();
                InGameOptionsFormFactory inGameOptionsFormFactory = InGameOptionsFormFactory.getInstance();
                inGameOptionsFormFactory.init_(this, new InGameFeatures(), "Options In Game", layerManager.getBackgroundBasicColor(), layerManager.getForegroundBasicColor());
                CommandForm inGameOptionsForm = jcast!(CommandForm)(inGameOptionsFormFactory.get());
                inGameOptionsForm.setItemStateListener(allbinaryGameCanvasRunnableInterface);
                this.commandAction(gameCommandsFactory.SET_MENU_DISPLAYABLE, inGameOptionsForm);
            } else if (command is InGameOptionsForm.DEFAULT) {
                InGameOptionsForm inGameOptionsForm = jcast!(InGameOptionsForm)(InGameOptionsFormFactory.getInstance().get());
                GameFeatureFormUtil.getInstance().setDefault(inGameOptionsForm);
            } else if (command is gameCommandsFactory.DISPLAY_OPTIONS) {
                AllBinaryMediaManager.setMuted(true);
                this.stopAll();
                MainFeatureFactory mainFeatureFactory = MainFeatureFactory.getInstance();
                this.isFullScreen = this.features.isFeature(mainFeatureFactory.FULL_SCREEN);
                ResizableListenerHandler.getInstance().fireEvent(true);
                this.setResized(false);
                this.commandAction(gameCommandsFactory.SET_MENU_DISPLAYABLE, this.getGameOptionsForm());
            } else if (command is gameCommandsFactory.CLOSE_OPTIONS) {
                ResizableListenerHandler.getInstance().fireEvent(false);
                this.commandAction(gameCommandsFactory.CLOSE_AND_SHOW_GAME_CANVAS, displayable);
                StringMaker stringBuffer = new StringMaker();
                stringBuffer.append("Close isFullScreen/change: ");
                stringBuffer.appendboolean(this.isFullScreen);
                stringBuffer.appendboolean(this.fullScreenUtil.isScreenChange(this.isFullScreen));
                stringBuffer.append(" isResized: ");
                stringBuffer.appendboolean(this.isResized());
                PreLogUtil.put(jstr(stringBuffer), this, this.COMMAND_ACTION);
                if (this.isResized() || this.fullScreenUtil.isScreenChange(this.isFullScreen)) {
                    this.updateFullScreen();
                }
                AllBinaryMediaManager.setMuted(false);
            } else if (command is gameCommandsFactory.DISPLAY_LOAD_FORM) {
                this.pauseAppBackground(false);
                KeyValuePersistance keyValuePersistance = GamePersistanceSingleton.getInstance();
                keyValuePersistance.clear();
                keyValuePersistance.loadAll(this.abeClientInformation);
                if (this.getLoadGameForm() is CommandForm.getNullCommandForm()) {
                    AllBinaryGameLayerManager layerManager = this.createGameLayerManager();
                    this.setLoadGameForm(new LoadGameForm(this, "Load Game", layerManager.getBackgroundBasicColor(), layerManager.getForegroundBasicColor()));
                } else {
                    this.getLoadGameForm().update();
                }
                this.commandAction(gameCommandsFactory.SET_MENU_DISPLAYABLE, this.getLoadGameForm());
            } else if (command is gameCommandsFactory.LOAD_FILE) {
                LoadGameForm loadGameForm = jcast!(LoadGameForm)(this.getLoadGameForm());
                int index = loadGameForm.getSelectedId();
                if (index != -1) {
                    KeyValuePersistance keyValuePersistance = GamePersistanceSingleton.getInstance();
                    this.setStartStateHashtable(keyValuePersistance.get(index));
                    MenuListener menuListener = this.getLoadGameForm();
                    menuListener.close();
                    PreLogUtil.put(jstr(BasicMotionGesturesHandler.getInstance()), this, this.COMMAND_ACTION);
                    this.commandAction(gameCommandsFactory.START_COMMAND, NullCanvas.NULL_CANVAS);
                    PreLogUtil.put(jstr(BasicMotionGesturesHandler.getInstance()), this, this.COMMAND_ACTION);
                }
            } else if (command is gameCommandsFactory.DELETE_FILE) {
                LoadGameForm loadGameForm = jcast!(LoadGameForm)(this.getLoadGameForm());
                int index = loadGameForm.getSelectedText();
                if (index != -1) {
                    KeyValuePersistance keyValuePersistance = GamePersistanceSingleton.getInstance();
                    keyValuePersistance.delete_(this.abeClientInformation, index);
                    keyValuePersistance.clear();
                    keyValuePersistance.loadAllSize(this.abeClientInformation, 1);
                    this.getLoadGameForm().update();
                }
            } else if (command is gameCommandsFactory.SAVE) {
                KeyValuePersistance keyValuePersistance = GamePersistanceSingleton.getInstance();
                this.pauseAppBackground(false);
                keyValuePersistance.save(this.abeClientInformation, this.getCurrentStateHashtable());
                this.unPauseAppBackground(false);
            } else if (command is HighScoreUtil.SUBMIT_TEXTBOX_COMMAND) {
                this.logUtil.putF("Submitted Score", this, this.COMMAND_ACTION);
                if ((jcast!(HighScoreTextBox)(displayable) !is null)) {
                    HighScoreTextBox highScoreTextBox = jcast!(HighScoreTextBox)(displayable);
                    highScoreTextBox.submitted = true;
                }
                allbinaryGameCanvasRunnableInterface.setHighScoreSubmitted(true);
                this.commandAction(gameCommandsFactory.CLOSE_AND_SHOW_GAME_CANVAS, displayable);
            } else if (command is gameCommandsFactory.DISPLAY_ABOUT) {
                this.aboutCommandProcessor.process(this, gameCommandsFactory.SET_MENU_DISPLAYABLE, this.getAboutCanvas());
            } else if (command is gameCommandsFactory.OPEN_WEB_URL) {
                this.webCommandProcessor.process(this, gameCommandsFactory.OPEN_WEB_URL, NullCanvas.NULL_CANVAS);
            } else if (command is gameCommandsFactory.TOGGLE_KEYBOARD) {
                VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();
                virtualKeyboardEventHandler.fireEvent(virtualKeyboardEventHandler.SHOW_EVENT);
            } else if (this.tsUtil.compareTo(command.getLabel(), gameCommandsFactory.TOGGLE_FULLSCREEN.getLabel()) == 0) {
                MainFeatureFactory mainFeatureFactory = MainFeatureFactory.getInstance();
                bool isFullScreen = this.features.isFeature(mainFeatureFactory.FULL_SCREEN);
                if (isFullScreen) {
                    this.features.removeDefault(mainFeatureFactory.FULL_SCREEN);
                } else {
                    this.features.addDefault(mainFeatureFactory.FULL_SCREEN);
                }
                this.updateFullScreen();
            }
        } catch (JException e) {
            this.logUtil.put(jstr(new StringMaker().append(this.commonStrings.EXCEPTION_LABEL).append(command.getLabel())), this, this.midletStrings.COMMAND_ACTION, e);
            if (command !is GameCommandsFactory.getInstance().EXIT_COMMAND) {
                this.exitProgress(false);
            }
        }
    }
    

    private void updateFullScreen()
    {
        MainFeatureFactory mainFeatureFactory = MainFeatureFactory.getInstance();
        bool isFullScreen = this.features.isFeature(mainFeatureFactory.FULL_SCREEN);
        Displayable displayable = this.getDisplay().getCurrent();
        if ((jcast!(Canvas)(displayable) !is null)) {
            Canvas canvas = jcast!(Canvas)(displayable);
            canvas.setFullScreenMode(isFullScreen);
        }
    }
    

    void onEvent(AllBinaryEventObject eventObject)
    {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
    }
    

    MyCanvas getInputMappingInstructionsCanvas()
    {
        return new GameInputMappingInstructionsCanvas(this, this.createGameLayerManager());
    }
    

    MyCanvas getInputMappingCanvas()
    {
        return new GameInputMappingCanvas(this.abeClientInformation, this, this.createGameLayerManager(), this.getHelpPaintable());
    }
    

    MyCanvas getAboutCanvas()
    {
        return new BasicPaintablesCanvas(this, CanvasStrings.getInstance().ABOUT, this.createGameLayerManager(), AboutPaintableFactory.getInstance().paintableArray);
    }
    

    HelpPaintable getHelpPaintable()
    {
        throw jthrowable(new JException(this.commonStrings.NOT_IMPLEMENTED));
    }
    

    HighScoresCanvas createHighScoresCanvas()
    {
        throw jthrowable(new JException(this.commonStrings.NOT_IMPLEMENTED));
    }
    

    void startGameCanvasRunnableInterface()
    {
        ThreadFactoryUtil threadFactoryUtil = ThreadFactoryUtil.getInstance();
        this.thread = threadFactoryUtil.getInstanceGameCanvasRunnable(this.allbinaryGameCanvasRunnableInterface);
        this.logUtil.putF(jstr(new StringMaker().append("Thread Priority: ").appendint(this.thread.getPriority())), this, "startGameCanvasRunnableInterface");
        this.allbinaryGameCanvasRunnableInterface.setThread(this.thread);
        threadFactoryUtil.start(this.thread);
    }
    

    void stopGameCanvasRunnableInterface()
    {
        this.logUtil.putF(this.commonStrings.START, this, this.gameStrings.STOP_GAME_CANVAS_RUNNABLE_INTERFACE);
        GameNotificationEventHandler.getInstance().removeAllListeners();
        ColorChangeEventHandler.getInstance().removeAllListeners();
        GameEventHandlerUtil.removeAllListeners();
        GameCanvasRunnableInterface gameCanvasRunnableInterface = this.allbinaryGameCanvasRunnableInterface;
        if (gameCanvasRunnableInterface !is NullGameCanvasRunnable.NULL_GAME_CANVAS_RUNNABLE) {
            this.logUtil.putF(jstr(new StringMaker().append("Set Running False: ").append(jstr(gameCanvasRunnableInterface))), this, this.gameStrings.STOP_GAME_CANVAS_RUNNABLE_INTERFACE);
            gameCanvasRunnableInterface.setRunning(false);
        } else {
            this.logUtil.putF("StopGame - Could Not Stop", this, this.gameStrings.STOP_GAME_CANVAS_RUNNABLE_INTERFACE);
        }
        ThreadUtil.getInstance().join(this.thread);
        ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
        if (this.features.isFeature(MainFeatureFactory.getInstance().LOAD_ALL)) {
            progressCanvas.addNormalPortion(50, "Stopped Game Runnable");
        } else {
            progressCanvas.addNormalPortion(50, "Stopped Main Runnable");
        }
        this.logUtil.putF(this.commonStrings.END, this, this.gameStrings.STOP_GAME_CANVAS_RUNNABLE_INTERFACE);
    }
    

    GameCanvasRunnableInterface getGameCanvasRunnableInterface()
    {
        return this.allbinaryGameCanvasRunnableInterface;
    }
    

    void setGameCanvasRunnableInterface(GameCanvasRunnableInterface gameCanvasRunnableInterface)
    {
        this.allbinaryGameCanvasRunnableInterface = gameCanvasRunnableInterface;
    }
    

    AllBinaryGameLayerManager createGameLayerManager()
    {
        GameInfo gameInfo = new GameInfo(GameTypeFactory.getInstance().SINGLE_PLAYER, GameMode.SERVER, PlayerTypesFactory.getInstance().PLAYER_TYPE_ONE, 1, 1);
        return new AllBinaryGameLayerManager(this.basicColorFactory.BLACK, this.basicColorFactory.WHITE, gameInfo);
    }
    

    CommandForm getGameOptionsForm()
    {
        AllBinaryGameLayerManager layerManager = this.createGameLayerManager();
        return GameOptionsFormFactory.getInstance().init_(this, "Game Options", layerManager.getBackgroundBasicColor(), layerManager.getForegroundBasicColor());
    }
    

    void save()
    {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.SAVE);
        ABHashtable hashtable = this.getCurrentStateHashtable();
        GamePersistanceSingleton.getInstance().save(this.abeClientInformation, hashtable);
    }
    

    override ABHashtable getCurrentStateHashtable()
    {
        this.logUtil.putF(this.commonStrings.START, this, "getCurrentStateHashtable");
        ABHashtable hashtable = StdUtil.getInstance().createHashtable();
        if (this.allbinaryGameCanvasRunnableInterface !is NullGameCanvasRunnable.NULL_GAME_CANVAS_RUNNABLE) {
            ABHashtable currentHashtable = this.allbinaryGameCanvasRunnableInterface.getCurrentStateHashtable();
            Enumeration enumeration = currentHashtable.keys();
            JObject key;
            while (this.enumerationUtil.hasMoreElements(enumeration)) {
                key = this.enumerationUtil.nextElement(enumeration);
                hashtable.put(key, currentHashtable.get(key));
            }
        }
        return hashtable;
    }
    

    void setLoadGameForm(LoadGameForm loadGameForm)
    {
        this.loadGameForm = loadGameForm;
    }
    

    CommandForm getLoadGameForm()
    {
        return this.loadGameForm;
    }
    

    void setResized(bool resized)
    {
        this.resized = resized;
    }
    

    bool isResized()
    {
        return this.resized;
    }
    

    bool isDemoLoading()
    {
        if (this.startedBefore) {
            return false;
        }
        Displayable displayable = this.getDisplay().getCurrent();
        if ((jcast!(DemoCanvas)(displayable) !is null)) {
            DemoCanvas demoCanvas = jcast!(DemoCanvas)(displayable);
            if (demoCanvas.isDemoLoading()) {
                return true;
            }
        }
        return false;
    }
}

