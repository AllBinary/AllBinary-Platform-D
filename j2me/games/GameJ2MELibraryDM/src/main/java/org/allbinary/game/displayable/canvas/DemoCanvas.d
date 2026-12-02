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
module org_allbinary_game_displayable_canvas_DemoCanvas;

import jall;
static import javax_microedition_lcdui_Command;
static import javax_microedition_lcdui_CommandListener;
static import javax_microedition_lcdui_Graphics;
static import javax_microedition_lcdui_Item;
static import org_allbinary_J2MEUtil;
static import org_allbinary_animation_Animation;
static import org_allbinary_animation_IndexedAnimationBehavior;
static import org_allbinary_animation_special_SpecialAnimation;
static import org_allbinary_business_advertisement_GameAdStateFactory;
static import org_allbinary_canvas_BaseGameStatistics;
static import org_allbinary_canvas_CustomGameMenuUtil;
static import org_allbinary_canvas_FullScreenUtil;
static import org_allbinary_canvas_GameStatisticsFactory;
static import org_allbinary_canvas_RunnableCanvas;
static import org_allbinary_game_GameAdState;
static import org_allbinary_game_GameInfo;
static import org_allbinary_game_commands_GameCommandsFactory;
static import org_allbinary_game_configuration_event_ChangedGameFeatureListener;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_game_configuration_feature_GameFeatureFactory;
static import org_allbinary_game_configuration_feature_InputFeatureFactory;
static import org_allbinary_game_configuration_feature_MainFeatureFactory;
static import org_allbinary_game_init_BasicBuildGameInitializerFactory;
static import org_allbinary_game_init_GameInitializationUtil;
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
static import org_allbinary_game_layer_AllBinaryGameLayerManager;
static import org_allbinary_game_layer_SWTUtil;
static import org_allbinary_game_midlet_DemoGameMidlet;
static import org_allbinary_game_score_HighScoreCommands;
static import org_allbinary_game_score_HighScores;
static import org_allbinary_game_score_HighScoresFactoryInterface;
static import org_allbinary_game_score_HighScoresHelper;
static import org_allbinary_game_score_HighScoresHelperBase;
static import org_allbinary_game_score_HighScoresPaintable;
static import org_allbinary_game_score_NullHighScoresSingletonFactory;
static import org_allbinary_game_state_GameState;
static import org_allbinary_game_state_GameStateFactory;
static import org_allbinary_graphics_Rectangle;
static import org_allbinary_graphics_ResizableListenerHandler;
static import org_allbinary_graphics_canvas_transition_progress_ProgressCanvas;
static import org_allbinary_graphics_canvas_transition_progress_ProgressCanvasFactory;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_graphics_displayable_command_MyCommandsFactory;
static import org_allbinary_graphics_displayable_event_DisplayChangeEvent;
static import org_allbinary_graphics_displayable_event_DisplayChangeEventHandler;
static import org_allbinary_graphics_displayable_event_DisplayChangeEventListener;
static import org_allbinary_graphics_displayable_screen_FullScreenPaintableFactory;
static import org_allbinary_graphics_form_CommandCurrentSelectionFormFactory;
static import org_allbinary_graphics_form_FormType;
static import org_allbinary_graphics_form_FormTypeFactory;
static import org_allbinary_graphics_form_ScrollSelectionForm;
static import org_allbinary_graphics_form_ScrollSelectionFormNoneFactory;
static import org_allbinary_graphics_form_item_CommandTextItemArrayFactory;
static import org_allbinary_graphics_form_item_ABCustomItem;
static import org_allbinary_graphics_opengles_CurrentDisplayableFactory;
static import org_allbinary_graphics_opengles_OpenGLFeatureFactory;
static import org_allbinary_graphics_opengles_OpenGLFeatureUtil;
static import org_allbinary_graphics_opengles_OpenGLThreadUtil;
static import org_allbinary_graphics_paint_InitUpdatePaintable;
static import org_allbinary_graphics_paint_NullPaintable;
static import org_allbinary_graphics_paint_Paintable;
static import org_allbinary_graphics_paint_PaintableInterface;
static import org_allbinary_graphics_paint_StatePaintable;
static import org_allbinary_graphics_paint_StatePaintableFactory;
static import org_allbinary_input_motion_gesture_observer_BasicMotionGesturesHandler;
static import org_allbinary_logic_communication_log_ForcedLogUtil;
static import org_allbinary_logic_communication_log_PreLogUtil;
static import org_allbinary_logic_math_SmallIntegerSingletonFactory;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_logic_system_os_OperatingSystemFactory;
static import org_allbinary_logic_system_security_licensing_AbeClientInformationInterface;
static import org_allbinary_logic_system_security_licensing_InApplicationPurchaseFactory;
static import org_allbinary_logic_system_security_licensing_LockableFeature;
static import org_allbinary_logic_system_security_licensing_LockableFeatureFactory;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_logic_util_event_EventStrings;
static import org_allbinary_media_audio_AllBinaryMediaManager;
static import org_allbinary_media_audio_EarlySoundsFactory;
static import org_allbinary_media_audio_PrimaryPlayerQueueFactory;
static import org_allbinary_media_audio_SecondaryPlayerQueueFactory;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_thread_NullThread;
static import org_allbinary_thread_ThreadFactoryUtil;
static import org_allbinary_thread_ThreadUtil;
static import org_allbinary_time_TimeDelayHelper;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_game_displayable_canvas_GameCanvasRunnableInterface;
static import org_allbinary_game_displayable_canvas_MenuListener;
static import org_allbinary_game_displayable_canvas_DemoPaintableInterface;
static import org_allbinary_game_displayable_canvas_FormUtil;
static import org_allbinary_game_displayable_canvas_NullGameCanvas;
static import org_allbinary_game_displayable_canvas_AllBinaryGameCanvas;
static import org_allbinary_game_displayable_canvas_NoMenuInputProcessor;
static import org_allbinary_game_displayable_canvas_BasicMenuInputProcessor;
static import org_allbinary_game_displayable_canvas_DemoGameStartupRunnable;
static import org_allbinary_game_displayable_canvas_NullWaitGameRunnable;
static import org_allbinary_game_displayable_canvas_GameRunnable;
static import org_allbinary_game_displayable_canvas_GameInputMappingCanvas;
static import org_allbinary_game_displayable_canvas_DemoLimitedCommandTextItemArrayFactory;
static import org_allbinary_game_displayable_canvas_CommandFormInputProcessor;
static import org_allbinary_game_displayable_canvas_DemoCanvasProgressUtil;
static import org_allbinary_game_displayable_canvas_DemoGameRunnable;

class DemoCanvas : org_allbinary_canvas_RunnableCanvas.RunnableCanvas, org_allbinary_game_displayable_canvas_GameCanvasRunnableInterface.GameCanvasRunnableInterface, org_allbinary_game_displayable_canvas_MenuListener.MenuListener, org_allbinary_graphics_displayable_event_DisplayChangeEventListener.DisplayChangeEventListener, org_allbinary_game_displayable_canvas_DemoPaintableInterface.DemoPaintableInterface
{
    alias Command = javax_microedition_lcdui_Command.Command;
    alias CommandListener = javax_microedition_lcdui_CommandListener.CommandListener;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Item = javax_microedition_lcdui_Item.Item;
    alias J2MEUtil = org_allbinary_J2MEUtil.J2MEUtil;
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias IndexedAnimationBehavior = org_allbinary_animation_IndexedAnimationBehavior.IndexedAnimationBehavior;
    alias SpecialAnimation = org_allbinary_animation_special_SpecialAnimation.SpecialAnimation;
    alias GameAdStateFactory = org_allbinary_business_advertisement_GameAdStateFactory.GameAdStateFactory;
    alias BaseGameStatistics = org_allbinary_canvas_BaseGameStatistics.BaseGameStatistics;
    alias CustomGameMenuUtil = org_allbinary_canvas_CustomGameMenuUtil.CustomGameMenuUtil;
    alias FullScreenUtil = org_allbinary_canvas_FullScreenUtil.FullScreenUtil;
    alias GameStatisticsFactory = org_allbinary_canvas_GameStatisticsFactory.GameStatisticsFactory;
    alias RunnableCanvas = org_allbinary_canvas_RunnableCanvas.RunnableCanvas;
    alias GameAdState = org_allbinary_game_GameAdState.GameAdState;
    alias GameInfo = org_allbinary_game_GameInfo.GameInfo;
    alias GameCommandsFactory = org_allbinary_game_commands_GameCommandsFactory.GameCommandsFactory;
    alias ChangedGameFeatureListener = org_allbinary_game_configuration_event_ChangedGameFeatureListener.ChangedGameFeatureListener;
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias GameFeatureFactory = org_allbinary_game_configuration_feature_GameFeatureFactory.GameFeatureFactory;
    alias InputFeatureFactory = org_allbinary_game_configuration_feature_InputFeatureFactory.InputFeatureFactory;
    alias MainFeatureFactory = org_allbinary_game_configuration_feature_MainFeatureFactory.MainFeatureFactory;
    alias BasicBuildGameInitializerFactory = org_allbinary_game_init_BasicBuildGameInitializerFactory.BasicBuildGameInitializerFactory;
    alias GameInitializationUtil = org_allbinary_game_init_GameInitializationUtil.GameInitializationUtil;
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
    alias AllBinaryGameLayerManager = org_allbinary_game_layer_AllBinaryGameLayerManager.AllBinaryGameLayerManager;
    alias SWTUtil = org_allbinary_game_layer_SWTUtil.SWTUtil;
    alias DemoGameMidlet = org_allbinary_game_midlet_DemoGameMidlet.DemoGameMidlet;
    alias HighScoreCommands = org_allbinary_game_score_HighScoreCommands.HighScoreCommands;
    alias HighScores = org_allbinary_game_score_HighScores.HighScores;
    alias HighScoresFactoryInterface = org_allbinary_game_score_HighScoresFactoryInterface.HighScoresFactoryInterface;
    alias HighScoresHelper = org_allbinary_game_score_HighScoresHelper.HighScoresHelper;
    alias HighScoresHelperBase = org_allbinary_game_score_HighScoresHelperBase.HighScoresHelperBase;
    alias HighScoresPaintable = org_allbinary_game_score_HighScoresPaintable.HighScoresPaintable;
    alias NullHighScoresSingletonFactory = org_allbinary_game_score_NullHighScoresSingletonFactory.NullHighScoresSingletonFactory;
    alias GameState = org_allbinary_game_state_GameState.GameState;
    alias GameStateFactory = org_allbinary_game_state_GameStateFactory.GameStateFactory;
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    alias ResizableListenerHandler = org_allbinary_graphics_ResizableListenerHandler.ResizableListenerHandler;
    alias ProgressCanvas = org_allbinary_graphics_canvas_transition_progress_ProgressCanvas.ProgressCanvas;
    alias ProgressCanvasFactory = org_allbinary_graphics_canvas_transition_progress_ProgressCanvasFactory.ProgressCanvasFactory;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias MyCommandsFactory = org_allbinary_graphics_displayable_command_MyCommandsFactory.MyCommandsFactory;
    alias DisplayChangeEvent = org_allbinary_graphics_displayable_event_DisplayChangeEvent.DisplayChangeEvent;
    alias DisplayChangeEventHandler = org_allbinary_graphics_displayable_event_DisplayChangeEventHandler.DisplayChangeEventHandler;
    alias DisplayChangeEventListener = org_allbinary_graphics_displayable_event_DisplayChangeEventListener.DisplayChangeEventListener;
    alias FullScreenPaintableFactory = org_allbinary_graphics_displayable_screen_FullScreenPaintableFactory.FullScreenPaintableFactory;
    alias CommandCurrentSelectionFormFactory = org_allbinary_graphics_form_CommandCurrentSelectionFormFactory.CommandCurrentSelectionFormFactory;
    alias FormType = org_allbinary_graphics_form_FormType.FormType;
    alias FormTypeFactory = org_allbinary_graphics_form_FormTypeFactory.FormTypeFactory;
    alias ScrollSelectionForm = org_allbinary_graphics_form_ScrollSelectionForm.ScrollSelectionForm;
    alias ScrollSelectionFormNoneFactory = org_allbinary_graphics_form_ScrollSelectionFormNoneFactory.ScrollSelectionFormNoneFactory;
    alias CommandTextItemArrayFactory = org_allbinary_graphics_form_item_CommandTextItemArrayFactory.CommandTextItemArrayFactory;
    alias ABCustomItem = org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem;
    alias CurrentDisplayableFactory = org_allbinary_graphics_opengles_CurrentDisplayableFactory.CurrentDisplayableFactory;
    alias OpenGLFeatureFactory = org_allbinary_graphics_opengles_OpenGLFeatureFactory.OpenGLFeatureFactory;
    alias OpenGLFeatureUtil = org_allbinary_graphics_opengles_OpenGLFeatureUtil.OpenGLFeatureUtil;
    alias OpenGLThreadUtil = org_allbinary_graphics_opengles_OpenGLThreadUtil.OpenGLThreadUtil;
    alias InitUpdatePaintable = org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable;
    alias NullPaintable = org_allbinary_graphics_paint_NullPaintable.NullPaintable;
    alias Paintable = org_allbinary_graphics_paint_Paintable.Paintable;
    alias PaintableInterface = org_allbinary_graphics_paint_PaintableInterface.PaintableInterface;
    alias StatePaintable = org_allbinary_graphics_paint_StatePaintable.StatePaintable;
    alias StatePaintableFactory = org_allbinary_graphics_paint_StatePaintableFactory.StatePaintableFactory;
    alias BasicMotionGesturesHandler = org_allbinary_input_motion_gesture_observer_BasicMotionGesturesHandler.BasicMotionGesturesHandler;
    alias ForcedLogUtil = org_allbinary_logic_communication_log_ForcedLogUtil.ForcedLogUtil;
    alias PreLogUtil = org_allbinary_logic_communication_log_PreLogUtil.PreLogUtil;
    alias SmallIntegerSingletonFactory = org_allbinary_logic_math_SmallIntegerSingletonFactory.SmallIntegerSingletonFactory;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias OperatingSystemFactory = org_allbinary_logic_system_os_OperatingSystemFactory.OperatingSystemFactory;
    alias AbeClientInformationInterface = org_allbinary_logic_system_security_licensing_AbeClientInformationInterface.AbeClientInformationInterface;
    alias InApplicationPurchaseFactory = org_allbinary_logic_system_security_licensing_InApplicationPurchaseFactory.InApplicationPurchaseFactory;
    alias LockableFeature = org_allbinary_logic_system_security_licensing_LockableFeature.LockableFeature;
    alias LockableFeatureFactory = org_allbinary_logic_system_security_licensing_LockableFeatureFactory.LockableFeatureFactory;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias EventStrings = org_allbinary_logic_util_event_EventStrings.EventStrings;
    alias AllBinaryMediaManager = org_allbinary_media_audio_AllBinaryMediaManager.AllBinaryMediaManager;
    alias EarlySoundsFactory = org_allbinary_media_audio_EarlySoundsFactory.EarlySoundsFactory;
    alias PrimaryPlayerQueueFactory = org_allbinary_media_audio_PrimaryPlayerQueueFactory.PrimaryPlayerQueueFactory;
    alias SecondaryPlayerQueueFactory = org_allbinary_media_audio_SecondaryPlayerQueueFactory.SecondaryPlayerQueueFactory;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias NullThread = org_allbinary_thread_NullThread.NullThread;
    alias ThreadFactoryUtil = org_allbinary_thread_ThreadFactoryUtil.ThreadFactoryUtil;
    alias ThreadUtil = org_allbinary_thread_ThreadUtil.ThreadUtil;
    alias TimeDelayHelper = org_allbinary_time_TimeDelayHelper.TimeDelayHelper;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias GameCanvasRunnableInterface = org_allbinary_game_displayable_canvas_GameCanvasRunnableInterface.GameCanvasRunnableInterface;
    alias MenuListener = org_allbinary_game_displayable_canvas_MenuListener.MenuListener;
    alias DemoPaintableInterface = org_allbinary_game_displayable_canvas_DemoPaintableInterface.DemoPaintableInterface;
    alias FormUtil = org_allbinary_game_displayable_canvas_FormUtil.FormUtil;
    alias NullGameCanvas = org_allbinary_game_displayable_canvas_NullGameCanvas.NullGameCanvas;
    alias AllBinaryGameCanvas = org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas;
    alias NoMenuInputProcessor = org_allbinary_game_displayable_canvas_NoMenuInputProcessor.NoMenuInputProcessor;
    alias BasicMenuInputProcessor = org_allbinary_game_displayable_canvas_BasicMenuInputProcessor.BasicMenuInputProcessor;
    alias DemoGameStartupRunnable = org_allbinary_game_displayable_canvas_DemoGameStartupRunnable.DemoGameStartupRunnable;
    alias NullWaitGameRunnable = org_allbinary_game_displayable_canvas_NullWaitGameRunnable.NullWaitGameRunnable;
    alias GameRunnable = org_allbinary_game_displayable_canvas_GameRunnable.GameRunnable;
    alias GameInputMappingCanvas = org_allbinary_game_displayable_canvas_GameInputMappingCanvas.GameInputMappingCanvas;
    alias DemoLimitedCommandTextItemArrayFactory = org_allbinary_game_displayable_canvas_DemoLimitedCommandTextItemArrayFactory.DemoLimitedCommandTextItemArrayFactory;
    alias CommandFormInputProcessor = org_allbinary_game_displayable_canvas_CommandFormInputProcessor.CommandFormInputProcessor;
    alias DemoCanvasProgressUtil = org_allbinary_game_displayable_canvas_DemoCanvasProgressUtil.DemoCanvasProgressUtil;
    alias DemoGameRunnable = org_allbinary_game_displayable_canvas_DemoGameRunnable.DemoGameRunnable;
    BasicColorFactory basicColorFactory;
    MyCommandsFactory myCommandsFactory;
    GameAdStateFactory gameAdStateFactory;
    GameInputStrings gameInputStrings;
    GameStateFactory gameStateFactory;
    private ThreadFactoryUtil threadFactoryUtil;
    FormUtil formUtil;
    Paintable fullscreenPaintable;
    private StatePaintable basicGameDemoPaintable;
    private SpecialAnimation specialAnimationInterface;
    private Animation paintedSpecialAnimationInterface;
    private FullScreenUtil fullScreenUtil;
    private AllBinaryGameCanvas gameCanvas;
    private HighScoresHelperBase highScoresHelper;
    private HighScoresPaintable realHighScoresPaintable;
    private Paintable highScoresPaintable;
    private int state = 0;
    private Thread canvasThread;
    private TimeDelayHelper timeDelayHelper;
    private BasicColor basicColor;
    AbeClientInformationInterface abeClientInformation;
    private HighScoresFactoryInterface highScoresFactoryInterface;
    private BasicMenuInputProcessor menuInputProcessor;
    private ScrollSelectionForm menuForm;
    private BasicBuildGameInitializerFactory gameInitializationInterfaceFactoryInterface;
    private bool initialized;
    private DemoGameStartupRunnable demoGameRunnable;
    private Paintable defaultPaintableInterface;
    private PaintableInterface paintableInterface;
    private InitUpdatePaintable overlayPaintable;
    private PaintableInterface progressPaintable;
    private int tempWait;
    private InputToGameKeyMapping inputToGameKeyMapping;
    GameRunnable gameRunnable;
    private bool isSingleKeyRepeatableProcessing;
    private GameKey NONE;
    private GameKeyEventFactory gameKeyEventFactory;
    private int lastKeyNotMapped = -1;
    private string SET_STATE = "setState";
    private BaseGameStatistics baseGameStatistics;
    enum int id = 0;
    enum string BOT_GAME_STATS = "Bot Game Statistics: ";
    enum int TYPE = 3;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_DemoCanvas()
{
    this.basicColorFactory = BasicColorFactory.getInstance();
    this.myCommandsFactory = MyCommandsFactory.getInstance();
    this.gameAdStateFactory = GameAdStateFactory.getInstance();
    this.gameInputStrings = GameInputStrings.getInstance();
    this.gameStateFactory = GameStateFactory.getInstance();
    this.threadFactoryUtil = ThreadFactoryUtil.getInstance();
    this.formUtil = FormUtil.getInstance();
    this.fullscreenPaintable = FullScreenPaintableFactory.getInstance().paintable;
    this.basicGameDemoPaintable = StatePaintableFactory.getInstance();
    this.specialAnimationInterface = SpecialAnimation.getInstance();
    this.paintedSpecialAnimationInterface = SpecialAnimation.getInstance();
    this.fullScreenUtil = FullScreenUtil.getInstance();
    this.gameCanvas = NullGameCanvas.getInstance();
    this.highScoresHelper = new HighScoresHelper();
    this.realHighScoresPaintable = new HighScoresPaintable();
    this.highScoresPaintable = NullPaintable.getInstance();
    this.canvasThread = NullThread.NULL_THREAD;
    this.timeDelayHelper = new TimeDelayHelper(6000);
    this.basicColor = this.basicColorFactory.RED;
    this.menuInputProcessor = NoMenuInputProcessor.getInstance();
    this.menuForm = ScrollSelectionForm.getNullScrollSelectionForm();
    this.defaultPaintableInterface = NullPaintable.getInstance();
    this.paintableInterface = NullPaintable.getInstance();
    this.progressPaintable = ProgressCanvasFactory.getLazyInstance();
    this.tempWait = NullWaitGameRunnable.getInstance().WAIT;
    this.inputToGameKeyMapping = PlatformInputMappingFactory.getInstance().getPersistentInputMappingInstance().getInputMapping();
    this.gameRunnable = NullWaitGameRunnable.getInstance();
    this.isSingleKeyRepeatableProcessing = Features.getInstance().isFeature(InputFeatureFactory.getInstance().SINGLE_KEY_REPEAT_PRESS);
    this.NONE = GameKeyFactory.getInstance().NONE;
    this.gameKeyEventFactory = GameKeyEventFactory.getInstance();
    this.baseGameStatistics = GameStatisticsFactory.getInstance();
}
    static if (__traits(hasMember, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "initCommands") && __traits(getOverloads, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "initCommands").length > 0) alias initCommands = org_allbinary_canvas_RunnableCanvas.RunnableCanvas.initCommands;
    static if (__traits(hasMember, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "keyPressed") && __traits(getOverloads, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "keyPressed").length > 0) alias keyPressed = org_allbinary_canvas_RunnableCanvas.RunnableCanvas.keyPressed;
    static if (__traits(hasMember, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "keyReleased") && __traits(getOverloads, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "keyReleased").length > 0) alias keyReleased = org_allbinary_canvas_RunnableCanvas.RunnableCanvas.keyReleased;
    static if (__traits(hasMember, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "keyRepeated") && __traits(getOverloads, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "keyRepeated").length > 0) alias keyRepeated = org_allbinary_canvas_RunnableCanvas.RunnableCanvas.keyRepeated;
    static if (__traits(hasMember, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "keyPressedByDevice") && __traits(getOverloads, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "keyPressedByDevice").length > 0) alias keyPressedByDevice = org_allbinary_canvas_RunnableCanvas.RunnableCanvas.keyPressedByDevice;
    static if (__traits(hasMember, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "keyReleasedByDevice") && __traits(getOverloads, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "keyReleasedByDevice").length > 0) alias keyReleasedByDevice = org_allbinary_canvas_RunnableCanvas.RunnableCanvas.keyReleasedByDevice;
    static if (__traits(hasMember, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "keyRepeatedByDevice") && __traits(getOverloads, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "keyRepeatedByDevice").length > 0) alias keyRepeatedByDevice = org_allbinary_canvas_RunnableCanvas.RunnableCanvas.keyRepeatedByDevice;
    static if (__traits(hasMember, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "pause") && __traits(getOverloads, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "pause").length > 0) alias pause = org_allbinary_canvas_RunnableCanvas.RunnableCanvas.pause;
    static if (__traits(hasMember, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "unPause") && __traits(getOverloads, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "unPause").length > 0) alias unPause = org_allbinary_canvas_RunnableCanvas.RunnableCanvas.unPause;
    static if (__traits(hasMember, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "isPausable") && __traits(getOverloads, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "isPausable").length > 0) alias isPausable = org_allbinary_canvas_RunnableCanvas.RunnableCanvas.isPausable;
    static if (__traits(hasMember, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "paint") && __traits(getOverloads, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "paint").length > 0) alias paint = org_allbinary_canvas_RunnableCanvas.RunnableCanvas.paint;
    static if (__traits(hasMember, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "process") && __traits(getOverloads, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "process").length > 0) alias process = org_allbinary_canvas_RunnableCanvas.RunnableCanvas.process;
    static if (__traits(hasMember, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "run") && __traits(getOverloads, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "run").length > 0) alias run = org_allbinary_canvas_RunnableCanvas.RunnableCanvas.run;
    static if (__traits(hasMember, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "setRunning") && __traits(getOverloads, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "setRunning").length > 0) alias setRunning = org_allbinary_canvas_RunnableCanvas.RunnableCanvas.setRunning;
    static if (__traits(hasMember, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "isSingleThread") && __traits(getOverloads, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "isSingleThread").length > 0) alias isSingleThread = org_allbinary_canvas_RunnableCanvas.RunnableCanvas.isSingleThread;
    static if (__traits(hasMember, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "getType") && __traits(getOverloads, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "getType").length > 0) alias getType = org_allbinary_canvas_RunnableCanvas.RunnableCanvas.getType;
    static if (__traits(hasMember, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "getTitle") && __traits(getOverloads, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "getTitle").length > 0) alias getTitle = org_allbinary_canvas_RunnableCanvas.RunnableCanvas.getTitle;
    static if (__traits(hasMember, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "isPaused") && __traits(getOverloads, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "isPaused").length > 0) alias isPaused = org_allbinary_canvas_RunnableCanvas.RunnableCanvas.isPaused;
    

    this(AbeClientInformationInterface abeClientInformation, CommandListener commandListener, HighScoresFactoryInterface highScoresFactoryInterface, Paintable paintable, InitUpdatePaintable overlayPaintable, BasicBuildGameInitializerFactory gameInitializationInterfaceFactoryInterface, bool isContinue)
    {
        super(commandListener, CurrentDisplayableFactory.getInstance().DEFAULT_CHILD_NAME_LIST, true);
        this.jfields_DemoCanvas();
        this.abeClientInformation = abeClientInformation;
        this.setWait(NullWaitGameRunnable.getInstance().WAIT);
        this.gameInitializationInterfaceFactoryInterface = gameInitializationInterfaceFactoryInterface;
        GameInitializationUtil.getInstance().initDemo(abeClientInformation, this, gameInitializationInterfaceFactoryInterface);
        ResizableListenerHandler.getInstance().fireEvent(false);
        this.overlayPaintable = overlayPaintable;
        this.highScoresFactoryInterface = highScoresFactoryInterface;
        this.setDefaultPaintableInterface(paintable);
        this.setPaintableInterface(this.getDefaultPaintableInterface());
        if (isContinue) {
            this.addCommand(GameCommandsFactory.getInstance().CONTINUE_COMMAND);
        }
        if (ChangedGameFeatureListener.getInstance().isChangedFeature(GameFeatureFactory.getInstance().SOUND)) {
            this.mediaInit();
        }
        this.demoGameRunnable = new DemoGameStartupRunnable(this);
        DisplayChangeEventHandler.getInstance().addListenerInterface(this);
    }
    

    void onEvent(AllBinaryEventObject eventObject)
    {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
    }
    

    void onDisplayChangeEvent(DisplayChangeEvent displayChangeEvent)
    {
        try {
            this.logUtil.putF(jstr(new StringMaker().append(this.commonLabels.START_LABEL).append(jstr(this.displayInfo))), this, this.canvasStrings.ON_DISPLAY_CHANGE_EVENT);
            ScrollSelectionForm scrollSelectionForm = this.getMenuForm();
            if (scrollSelectionForm !is null) {
                FormType formType = FormTypeFactory.getInstance().getFormType();
                Rectangle rectangle = this.formUtil.createFormRectangle();
                scrollSelectionForm.init_(rectangle, formType);
            }
            this.overlayPaintable.init_();
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.canvasStrings.ON_DISPLAY_CHANGE_EVENT, e);
        }
    }
    

    JObject[] getCustomCommands()
    {
        GameCommandsFactory gameCommandsFactory = GameCommandsFactory.getInstance();
        if (J2MEUtil.isHTML()) {
            JObject[] commandArray = jobjects(gameCommandsFactory.START_COMMAND, HighScoreCommands.getInstance().DISPLAY, GameInputMappingCanvas.DISPLAY, gameCommandsFactory.DISPLAY_ABOUT);
            return commandArray;
        } else {
            BasicArrayList commandList = new BasicArrayListD();
            commandList.add(gameCommandsFactory.START_COMMAND);
            InApplicationPurchaseFactory inApplicationPurchaseFactory = InApplicationPurchaseFactory.getInstance();
            if (inApplicationPurchaseFactory.isEnabled()) {
                BasicArrayList list = LockableFeatureFactory.getInstance().getList();
                if (list.size() > 0 && !inApplicationPurchaseFactory.isPurchased(jcast!(LockableFeature)(list.get(0)))) {
                    commandList.add(gameCommandsFactory.BUY_COMMAND);
                }
            }
            commandList.add(HighScoreCommands.getInstance().DISPLAY);
            try {
                bool isOverScan = OperatingSystemFactory.getInstance().getOperatingSystemInstance().isOverScan();
                if (SWTUtil.isSWT) {
                    commandList.add(GameInputMappingCanvas.DISPLAY);
                } else if (!isOverScan) {
                    commandList.add(gameCommandsFactory.DISPLAY_OPTIONS);
                    commandList.add(gameCommandsFactory.DISPLAY_LOAD_FORM);
                    commandList.add(GameInputMappingCanvas.DISPLAY);
                }
            } catch (JException e) {
            }
            commandList.add(gameCommandsFactory.DISPLAY_ABOUT);
            JObject[] commandArray = commandList.toArray();
            return commandArray;
        }
        return null;
    }
    

    override void initCommands(CommandListener cmdListener)
    {
        this.removeAllCommands();
        JObject[] commandArray = this.getCustomCommands();
        int size = cast(int) commandArray.length;
        for (int index = 0; index < size; index++) {
            this.addCommand(jcast!(Command)(commandArray[index]));
        }
        CustomGameMenuUtil.add(this);
        this.setCommandListener(cmdListener);
    }
    

    void initPostPaint()
    {
    }
    

    void mediaInit()
    {
        AllBinaryMediaManager.init_(EarlySoundsFactory.getInstance());
    }
    

    void itemStateChanged(Item item)
    {
        ForcedLogUtil.log(this.commonStrings.NOT_IMPLEMENTED, this);
    }
    

    void initMenu()
    {
        this.close();
        CommandTextItemArrayFactory commandTextItemArrayFactory = DemoLimitedCommandTextItemArrayFactory.getInstance().getCommandTextItemArrayFactory();
        ABCustomItem[] items = commandTextItemArrayFactory.getInstance(this.getCommandStack(), this.basicColorFactory.BLACK, this.basicColorFactory.WHITE);
        FormType formType = FormTypeFactory.getInstance().getFormType();
        Rectangle rectangle = this.formUtil.createFormRectangle();
        PreLogUtil.put(jstr(new StringMaker().append(this.commonLabels.START_LABEL).append(jstr(this.displayInfo))), this, "initMenu");
        ScrollSelectionForm scrollSelectionForm = CommandCurrentSelectionFormFactory.getInstance(StringUtil.getInstance().EMPTY_STRING, items, rectangle, formType, 15, true, this.basicColorFactory.BLACK, this.basicColorFactory.WHITE);
        this.setMenuForm(scrollSelectionForm);
        FormType formType2 = FormTypeFactory.getInstance().getFormType();
        Rectangle rectangle2 = this.formUtil.createFormRectangle();
        scrollSelectionForm.init_(rectangle2, formType2);
        if (this.getMenuForm() !is ScrollSelectionFormNoneFactory.getInstance()) {
            this.setMenuInputProcessor(new CommandFormInputProcessor(new BasicArrayListD(), -1, this, this.getMenuForm()));
        }
        this.open();
    }
    

    void open()
    {
        BasicMotionGesturesHandler.getInstance().addListenerInterface(this.getMenuInputProcessor());
        GameKeyEventHandler.getInstance().addListener(this.getMenuInputProcessor());
    }
    

    void close()
    {
        BasicMotionGesturesHandler.getInstance().removeListener(this.getMenuInputProcessor());
        GameKeyEventHandler.getInstance().removeListener(this.getMenuInputProcessor());
    }
    

    int getSourceId()
    {
        return DemoCanvas.id;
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
        this.addGameKeyEvent(keyCode, false);
    }
    

    override void keyReleasedByDevice(int keyCode, int deviceId)
    {
        this.removeGameKeyEvent(keyCode, false);
    }
    

    override void keyRepeatedByDevice(int keyCode, int deviceId)
    {
        if (this.isSingleKeyRepeatableProcessing) {
            this.addGameKeyEvent(keyCode, true);
        }
    }
    

    private void addGameKeyEvent(int keyCode, bool repeated)
    {
        try {
            GameKey gameKey = this.inputToGameKeyMapping.getInstanceForCanvas(this, keyCode);
            if (gameKey !is this.NONE) {
                GameKeyEvent gameKeyEvent = this.gameKeyEventFactory.getInstanceForInput(this, gameKey);
                DownGameKeyEventHandler.getInstance().fireEvent(gameKeyEvent);
            } else {
                if (this.lastKeyNotMapped != keyCode) {
                    this.lastKeyNotMapped = keyCode;
                    this.logUtil.putF(jstr(new StringMaker().append(this.gameInputStrings.NO_KEY).appendint(keyCode)), this, this.gameInputStrings.ADD_KEY_EVENT);
                }
            }
        } catch (JException e) {
            this.logUtil.put("Key Event Error", this, this.gameInputStrings.ADD_KEY_EVENT, e);
        }
    }
    

    private void removeGameKeyEvent(int keyCode, bool repeated)
    {
        try {
            GameKey gameKey = this.inputToGameKeyMapping.getInstanceForCanvas(this, keyCode);
            if (gameKey !is this.NONE) {
                GameKeyEvent gameKeyEvent = this.gameKeyEventFactory.getInstanceForInput(this, gameKey);
                UpGameKeyEventHandler.getInstance().fireEvent(gameKeyEvent);
            } else {
                this.logUtil.putF(jstr(new StringMaker().append(this.gameInputStrings.NO_KEY).appendint(keyCode)), this, this.gameInputStrings.REMOVE_KEY_EVENT);
            }
        } catch (JException e) {
            this.logUtil.put("Key Event Error", this, this.gameInputStrings.REMOVE_KEY_EVENT, e);
        }
    }
    

    override void pause()
    {
        this.close();
        this.setPaused(true);
        this.gameRunnable = NullWaitGameRunnable.getInstance();
        this.gameCanvas.pause();
    }
    

    override void unPause()
    {
        this.open();
        this.gameCanvas.unPause();
        this.gameRunnable = this.gameCanvas.gameRunnable;
        this.setPaused(false);
    }
    

    override bool isPausable()
    {
        if (CurrentDisplayableFactory.getInstance().getUsedRunnable() is NullWaitGameRunnable.getInstance()) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    bool isGameOver()
    {
        this.logUtil.putF(jstr(new StringMaker().append(this.commonStrings.NOT_IMPLEMENTED).append(" since not a game")), this, "isGameOver");
        return false;
    }
    

    void setLoadStateHashtable(ABHashtable hashtable)
    {
        this.logUtil.putF("Trying to continue a demo lol - only continue a game canvas not the demo", this, "setLoadStateHashtable");
    }
    

    ABHashtable getLoadStateHashtable()
    {
        this.logUtil.putF("Trying to continue a demo lol - only continue a game canvas not the demo", this, "getLoadStateHashtable");
        return this.stdUtil.NULL_TABLE;
    }
    

    ABHashtable getCurrentStateHashtable()
    {
        this.logUtil.putF("Trying to save the AI lol", this, "getCurrentStateHashtable");
        return this.stdUtil.NULL_TABLE;
    }
    

    void setHighScoreSubmitted(bool isNotUsed)
    {
    }
    

    override void paint(Graphics graphics)
    {
        this.paintableInterface.paint(graphics);
        this.paintedSpecialAnimationInterface.paintXY(graphics, 0, 0);
        this.highScoresPaintable.paint(graphics);
        this.getBasicGameDemoPaintable().paint(graphics);
        this.overlayPaintable.paint(graphics);
        this.fullscreenPaintable.paint(graphics);
        this.progressPaintable.paint(graphics);
    }
    

    void paintThreed(Graphics graphics)
    {
        this.paintableInterface.paintThreed(graphics);
        this.paintedSpecialAnimationInterface.paintThreedXYZ(graphics, 0, 0, 0);
    }
    

    void processGameOver()
    {
        this.logUtil.putF("Not Implemented since not a game", this, "setGameOver");
    }
    

    void demoStateChange()
    {
        int newState = this.state + 1;
        if (newState > 2) {
            newState = 0;
        } else if (newState == 2) {
            if (!this.highScoresHelper.isAnyHighScores()) {
                newState = 0;
            } else {
                HighScores highScores = this.highScoresHelper.getNextHighScores();
                if (highScores is NullHighScoresSingletonFactory.getInstance()) {
                    newState = 0;
                } else {
                    this.getRealHighScoresPaintable().setHighScores(highScores);
                }
            }
        }
        this.setState(newState);
        this.updateDemoState();
    }
    

    void updateDemoState()
    {
        PreLogUtil.put(jstr(SmallIntegerSingletonFactory.getInstance().createInstance(this.state)), this, this.SET_STATE);
        this.getBasicGameDemoPaintable().setState(this.state);
        if (this.state == 0) {
            this.highScoresPaintable = NullPaintable.getInstance();
            this.paintedSpecialAnimationInterface = this.getSpecialAnimationInterface();
            if (!this.demoGameRunnable.isRunning() && this.gameCanvas.isInitialized()) {
                this.getSpecialAnimationInterface().reset();
            }
        } else if (this.state == 1) {
            this.paintedSpecialAnimationInterface = SpecialAnimation.getInstance();
        } else if (this.state == 2) {
            this.highScoresPaintable = this.getRealHighScoresPaintable();
        }
        GameAdState gameAdState = this.gameAdStateFactory.getCurrentInstance();
        gameAdState.processPageAdState();
    }
    

    int getNextRandom()
    {
        throw jthrowable(new JException(this.commonStrings.NOT_IMPLEMENTED));
    }
    

    AllBinaryGameLayerManager createGameLayerManager(int randomValue)
    {
        throw jthrowable(new JException(this.commonStrings.NOT_IMPLEMENTED));
    }
    

    GameCanvasRunnableInterface createRunnable(int randomLevel)
    {
        throw jthrowable(new JException(this.commonStrings.NOT_IMPLEMENTED));
    }
    

    void create()
    {
        PreLogUtil.put(this.commonStrings.START, this, "create");
        this.highScoresPaintable = NullPaintable.getInstance();
        int randomLevel = this.getNextRandom();
        this.gameCanvas = jcast!(AllBinaryGameCanvas)(this.createRunnable(randomLevel));
        this.basicColor = this.gameCanvas.getLayerManager().getForegroundBasicColor();
        this.getRealHighScoresPaintable().setBasicColorP(this.basicColor);
        this.gameCanvas.setGameCanvasStartListener(this);
        GameInfo gameInfo = this.gameCanvas.getLayerManager().getGameInfo();
        this.getHighScoresFactoryInterface().fetchHighScores(gameInfo, this.highScoresHelper);
    }
    

    void start()
    {
        AllBinaryGameCanvas gameCanvas = this.gameCanvas;
        PreLogUtil.put(jstr(new StringMaker().append("Game Thread in DemoCanvas: ").append(this.stringUtil.toString(gameCanvas))), this, this.commonStrings.START);
        this.canvasThread = this.threadFactoryUtil.getInstanceGameCanvasRunnable(gameCanvas);
        this.gameCanvas.setThread(this.canvasThread);
        this.threadFactoryUtil.start(this.canvasThread);
        if (this.getWait() == NullWaitGameRunnable.getInstance().WAIT) {
            this.setWait(this.getTempWait());
        }
    }
    

    void preDemoProcess()
    {
        if (!this.gameCanvas.isInitialized() || this.gameCanvas.getTitle() == NullGameCanvas.NO_GAME) {
            if (AllBinaryMediaManager.update()) {
                if (!PrimaryPlayerQueueFactory.getInstance().process()) {
                    SecondaryPlayerQueueFactory.getInstance().process();
                }
            }
        }
        this.overlayPaintable.update();
    }
    

    override void process()
    {
        super.process();
        this.getMenuInputProcessor().processInputList();
        this.preDemoProcess();
        if (this.state == 0) {
            IndexedAnimationBehavior indexedAnimationBehavior = (jcast!(IndexedAnimationBehavior)(this.getSpecialAnimationInterface().getAnimationBehavior()));
            if (indexedAnimationBehavior.loopIndex < 1) {
                this.timeDelayHelper.setStartTimeTNT();
            }
            DemoGameMidlet demoGameMidlet = jcast!(DemoGameMidlet)(this.getCustomCommandListener());
            if (this.gameCanvas !is NullGameCanvas.getInstance() && this.gameCanvas.isGameOver()) {
                this.stopGameDemo();
                int randomLevel = this.getNextRandom();
                GameInfo gameInfo = this.gameCanvas.getLayerManager().getGameInfo();
                gameInfo.setCurrentLevel(randomLevel);
                this.gameCanvas.setGameOver(false);
                this.start();
            } else if (this.gameCanvas is NullGameCanvas.getInstance() && demoGameMidlet.isReady()) {
                if (!this.demoGameRunnable.isRunning()) {
                    this.startDemoGame();
                    this.demoGameRunnable.setRunning(true);
                    Thread thread = this.threadFactoryUtil.getInstanceForRunnable(this.demoGameRunnable);
                    this.demoGameRunnable.setThread(thread);
                    this.threadFactoryUtil.start(thread);
                }
            }
        }
    }
    

    final void startDemoGame()
    {
        DemoCanvasProgressUtil.showProgress(this);
    }
    

    void stopGameDemo()
    {
        if (this.gameCanvas !is NullGameCanvas.getInstance()) {
            this.logUtil.putF("Set Running False", this, "stopGameDemo");
            this.gameCanvas.setRunning(false);
        }
        ThreadUtil.getInstance().join(this.canvasThread);
    }
    

    void showGamePaintable()
    {
        string METHOD_NAME = "showGamePaintable";
        PreLogUtil.put(this.commonStrings.START, this, METHOD_NAME);
        bool isDefault = J2MEUtil.isHTML();
        if (this.gameCanvas !is NullGameCanvas.getInstance() && (this.gameCanvas.isRunning() || isDefault || SWTUtil.isSWT) && !(this.gameCanvas.getType() == NullGameCanvas.TYPE)) {
            this.gameRunnable = this.gameCanvas.gameRunnable;
            PreLogUtil.put("Showing Game", this, METHOD_NAME);
            this.setPaintableInterface(this.gameCanvas);
        } else {
            this.gameRunnable = NullWaitGameRunnable.getInstance();
            PreLogUtil.put("Not Showing Game", this, METHOD_NAME);
            this.setPaintableInterface(this.getDefaultPaintableInterface());
        }
    }
    

    bool isReadyForStateChange()
    {
        return !this.demoGameRunnable.isRunning() && this.gameCanvas.isInitialized();
    }
    

    void processGame()
    {
        this.gameRunnable.run();
        if (!this.specialAnimationInterface.isComplete() && this.isReadyForStateChange()) {
            this.specialAnimationInterface.nextFrame();
        }
        if (this.timeDelayHelper.isTimeTNT() && this.isReadyForStateChange()) {
            this.demoStateChange();
        } else {
            this.process();
        }
    }
    

    override void run()
    {
        this.logUtil.putF(this.commonStrings.START_RUNNABLE, this, this.commonStrings.RUN);
        try {
            ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
            Features features = Features.getInstance();
            OpenGLFeatureFactory openGLFeatureFactory = OpenGLFeatureFactory.getInstance();
            progressCanvas.addNormalPortion(50, "Demo Thread");
            this.setCurrentThread();
            this.setRunning(true);
            if (features.isFeature(MainFeatureFactory.getInstance().LOAD_ONDEMAND)) {
                progressCanvas.end();
            } else {
                progressCanvas.addNormalPortion(50, "Demo Thread Running");
            }
            this.fullScreenUtil.initOnRun(this, this.getCustomCommandListener());
            this.initMenu();
            this.initPostPaint();
            this.updateDemoState();
            if (features.isDefault(openGLFeatureFactory.OPENGL_AS_GAME_THREAD)) {
                while (this.gameCanvas is NullGameCanvas.getInstance() || !this.gameCanvas.isInitialized()) {
                    this.loopTimeHelper.setStartTimeTNT();
                    this.processGame();
                    this.processLoopSleep();
                }
                DemoGameRunnable demoGameRunnable = new DemoGameRunnable(this);
                CurrentDisplayableFactory currentDisplayableFactory = CurrentDisplayableFactory.getInstance();
                currentDisplayableFactory.setRunnable(demoGameRunnable);
                currentDisplayableFactory.setMyCanvas(this);
                OpenGLThreadUtil.getInstance().onResume();
            }
            if (features.isDefault(openGLFeatureFactory.OPENGL_AS_GAME_THREAD) || J2MEUtil.isHTML()) {
                DemoGameRunnable demoGameRunnable = new DemoGameRunnable(this);
                CurrentDisplayableFactory currentDisplayableFactory = CurrentDisplayableFactory.getInstance();
                currentDisplayableFactory.setRunnable(demoGameRunnable);
                currentDisplayableFactory.setMyCanvas(this);
            } else {
                while (this.isRunning()) {
                    this.run3();
                }
                this.end();
            }
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.RUN, e);
        }
        this.logUtil.putF(this.commonStrings.END_RUNNABLE, this, this.commonStrings.RUN);
    }
    

    void run3()
    {
        this.loopTimeHelper.setStartTimeTNT();
        this.processGame();
        this.processLoopSleep();
    }
    

    override void setRunning(bool running)
    {
        super.setRunning(running);
        try {
            Features features = Features.getInstance();
            OpenGLFeatureFactory openGLFeatureFactory = OpenGLFeatureFactory.getInstance();
            if (running) {
            } else {
                if ((features.isDefault(openGLFeatureFactory.OPENGL) || J2MEUtil.isHTML()) || SWTUtil.isSWT) {
                    CurrentDisplayableFactory currentDisplayableFactory = CurrentDisplayableFactory.getInstance();
                    currentDisplayableFactory.clearRunnable();
                    this.end();
                }
            }
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.SET_RUNNING, e);
        }
    }
    

    void end()
    {
        ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
        Features features = Features.getInstance();
        this.baseGameStatistics.add(jstr(new StringMaker().append(DemoCanvas.BOT_GAME_STATS).append(jstr(this.baseGameStatistics)).append(CommonSeps.getInstance().NEW_LINE)));
        this.baseGameStatistics.init_();
        if (features.isFeature(MainFeatureFactory.getInstance().LOAD_ONDEMAND)) {
            progressCanvas.start();
        }
        this.logUtil.putF("Demo End", this, this.commonStrings.RUN);
        this.close();
        DisplayChangeEventHandler.getInstance().removeListener(this);
        this.stopGameDemo();
    }
    

    void setGameState(GameState gameState)
    {
    }
    

    GameState getGameState()
    {
        return this.gameStateFactory.PLAYING_GAME_STATE;
    }
    

    AllBinaryGameCanvas getGameCanvasRunnableInterface()
    {
        return this.gameCanvas;
    }
    

    bool isDemoLoading()
    {
        AllBinaryGameCanvas gameCanvas = this.gameCanvas;
        if (gameCanvas is NullGameCanvas.getInstance()) {
            return true;
        } else if (gameCanvas.isInitialized()) {
            return false;
        }
        return true;
    }
    

    int getState()
    {
        return this.state;
    }
    

    void setState(int state)
    {
        this.state = state;
    }
    

    bool isHighScoreSubmitted()
    {
        this.logUtil.putF("Wow the AI got a high score!", this, "isHighScoreSubmitted");
        return false;
    }
    

    HighScoresPaintable getRealHighScoresPaintable()
    {
        return this.realHighScoresPaintable;
    }
    

    void setSpecialAnimationInterface(SpecialAnimation specialAnimationInterface)
    {
        specialAnimationInterface.setFrame(0);
        this.specialAnimationInterface = specialAnimationInterface;
    }
    

    SpecialAnimation getSpecialAnimationInterface()
    {
        return this.specialAnimationInterface;
    }
    

    void setPaintableInterface(PaintableInterface paintableInterface)
    {
        this.paintableInterface = paintableInterface;
    }
    

    PaintableInterface getPaintableInterface()
    {
        return this.paintableInterface;
    }
    

    void setDefaultPaintableInterface(Paintable defaultPaintableInterface)
    {
        this.defaultPaintableInterface = defaultPaintableInterface;
    }
    

    Paintable getDefaultPaintableInterface()
    {
        return this.defaultPaintableInterface;
    }
    

    HighScoresFactoryInterface getHighScoresFactoryInterface()
    {
        return this.highScoresFactoryInterface;
    }
    

    void setMenuInputProcessor(BasicMenuInputProcessor menuInputProcessor)
    {
        this.menuInputProcessor = menuInputProcessor;
    }
    

    BasicMenuInputProcessor getMenuInputProcessor()
    {
        return this.menuInputProcessor;
    }
    

    ScrollSelectionForm getMenuForm()
    {
        return this.menuForm;
    }
    

    void setMenuForm(ScrollSelectionForm menuForm)
    {
        this.menuForm = menuForm;
    }
    

    bool isInitialized()
    {
        return this.initialized;
    }
    

    Paintable getOverlayPaintable()
    {
        return this.overlayPaintable;
    }
    

    void setBasicGameDemoPaintable(StatePaintable basicGameDemoPaintable)
    {
        this.basicGameDemoPaintable = basicGameDemoPaintable;
    }
    

    StatePaintable getBasicGameDemoPaintable()
    {
        return this.basicGameDemoPaintable;
    }
    

    void setTempWait(int tempWait)
    {
        this.tempWait = tempWait;
    }
    

    int getTempWait()
    {
        return this.tempWait;
    }
    

    override bool isSingleThread()
    {
        return OpenGLFeatureUtil.getInstance().isAnyThreed() || SWTUtil.isSWT;
    }
    

    bool isRunningInAnotherThread()
    {
        Features features = Features.getInstance();
        OpenGLFeatureFactory openGLFeatureFactory = OpenGLFeatureFactory.getInstance();
        if (features.isDefault(openGLFeatureFactory.OPENGL_AS_GAME_THREAD)) {
            return true;
        } else {
            return this.isRunning();
        }
        return false;
    }
    

    BasicBuildGameInitializerFactory getGameInitializationInterfaceFactoryInterface()
    {
        return this.gameInitializationInterfaceFactoryInterface;
    }
    

    override int getType()
    {
        return DemoCanvas.TYPE;
    }
    

    override string getTitle()
    {
        return super.getTitle();
    }
    

    override bool isPaused()
    {
        return super.isPaused();
    }
}

