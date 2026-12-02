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
module org_allbinary_game_displayable_canvas_AllBinaryGameCanvas;

import jall;
static import javax_microedition_lcdui_ChoiceGroup;
static import javax_microedition_lcdui_CommandListener;
static import javax_microedition_lcdui_Font;
static import javax_microedition_lcdui_Graphics;
static import javax_microedition_lcdui_Item;
static import javax_microedition_lcdui_NullCommandListener;
static import org_allbinary_AndroidUtil;
static import org_allbinary_J2MEUtil;
static import org_allbinary_business_advertisement_GameAdStateFactory;
static import org_allbinary_canvas_BaseGameStatistics;
static import org_allbinary_canvas_GameStatisticsFactory;
static import org_allbinary_canvas_Processor;
static import org_allbinary_canvas_RunnableCanvas;
static import org_allbinary_debug_DebugFactory;
static import org_allbinary_debug_NoDebug;
static import org_allbinary_game_GameAdState;
static import org_allbinary_game_GameInfo;
static import org_allbinary_game_GameStrings;
static import org_allbinary_game_GameTypeFactory;
static import org_allbinary_game_Intermission;
static import org_allbinary_game_IntermissionCompositeInterface;
static import org_allbinary_game_IntermissionEnableListenerInterface;
static import org_allbinary_game_IntermissionInterface;
static import org_allbinary_game_PlayerTypesFactory;
static import org_allbinary_game_commands_GameCommandsFactory;
static import org_allbinary_game_configuration_InGameFeatures;
static import org_allbinary_game_configuration_InGameOptionsForm;
static import org_allbinary_game_configuration_event_ChangedGameFeatureListener;
static import org_allbinary_game_configuration_event_GameInitializedEvent;
static import org_allbinary_game_configuration_event_GameInitializedEventHandler;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_game_configuration_feature_GameFeatureFactory;
static import org_allbinary_game_configuration_feature_GameFeatureUtil;
static import org_allbinary_game_configuration_feature_InputFeatureFactory;
static import org_allbinary_game_configuration_feature_MainFeatureFactory;
static import org_allbinary_game_configuration_feature_SensorFeatureFactory;
static import org_allbinary_game_configuration_feature_TouchFeatureFactory;
static import org_allbinary_game_displayable_GameLevelDisplayChangeEventListenersFactory;
static import org_allbinary_game_init_BasicBuildGameInitializerFactory;
static import org_allbinary_game_init_GameInitializationUtil;
static import org_allbinary_game_input_GameInputStrings;
static import org_allbinary_game_input_InputProcessor;
static import org_allbinary_game_input_NoPlayerGameInput;
static import org_allbinary_game_input_PlayerGameInput;
static import org_allbinary_game_input_event_GameKeyEventHandler;
static import org_allbinary_game_layer_AllBinaryGameLayerManager;
static import org_allbinary_game_layer_SWTUtil;
static import org_allbinary_game_paint_ColorFillBasePaintable;
static import org_allbinary_game_paint_ColorFillPaintableFactory;
static import org_allbinary_game_resource_ResourceLoadingLevel;
static import org_allbinary_game_resource_ResourceLoadingLevelFactory;
static import org_allbinary_game_score_HighScore;
static import org_allbinary_game_score_HighScoresHelperBaseInterface;
static import org_allbinary_game_score_HighScoresFactoryInterface;
static import org_allbinary_game_score_HighScoresPaintable;
static import org_allbinary_game_score_NullHighScoresSingletonFactory;
static import org_allbinary_game_score_displayable_HighScoreTextBox;
static import org_allbinary_game_state_GameState;
static import org_allbinary_game_state_GameStateFactory;
static import org_allbinary_graphics_GraphicsStrings;
static import org_allbinary_graphics_Rectangle;
static import org_allbinary_graphics_ScreenCapture;
static import org_allbinary_graphics_ScreenCaptureFactory;
static import org_allbinary_graphics_canvas_transition_progress_ProgressCanvas;
static import org_allbinary_graphics_canvas_transition_progress_ProgressCanvasFactory;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_graphics_color_BasicColorSetUtil;
static import org_allbinary_graphics_displayable_CanvasStrings;
static import org_allbinary_graphics_displayable_DisplayInfoSingleton;
static import org_allbinary_graphics_displayable_GameTickDisplayInfoSingleton;
static import org_allbinary_graphics_displayable_command_MyCommandsFactory;
static import org_allbinary_graphics_displayable_event_DisplayChangeEvent;
static import org_allbinary_graphics_displayable_event_DisplayChangeEventHandler;
static import org_allbinary_graphics_displayable_event_DisplayChangeEventListener;
static import org_allbinary_graphics_font_MyFontProcessor;
static import org_allbinary_graphics_font_UpdateMyFontInterface;
static import org_allbinary_graphics_font_UpdateMyFontProcessor;
static import org_allbinary_graphics_form_CommandCurrentSelectionFormFactory;
static import org_allbinary_graphics_form_FormPaintable;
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
static import org_allbinary_graphics_paint_NullInitUpdatePaintable;
static import org_allbinary_graphics_paint_NullPaintable;
static import org_allbinary_graphics_paint_Paintable;
static import org_allbinary_graphics_paint_PaintableInterface;
static import org_allbinary_image_opengles_OpenGLImageSpecificFactory;
static import org_allbinary_input_gyro_SensorGameUpdateProcessor;
static import org_allbinary_input_gyro_SingleSensorGameUpdateProcessor;
static import org_allbinary_input_motion_button_BaseTouchInput;
static import org_allbinary_input_motion_button_NoButtonsTouchInputFactory;
static import org_allbinary_input_motion_button_TouchButtonFactory;
static import org_allbinary_input_motion_button_TouchButtonsPaintableFactory;
static import org_allbinary_input_motion_button_TouchScreenFactory;
static import org_allbinary_input_motion_gesture_observer_BasicMotionGesturesHandler;
static import org_allbinary_logic_communication_log_ForcedLogUtil;
static import org_allbinary_logic_communication_log_PreLogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_logic_system_os_OperatingSystemFactory;
static import org_allbinary_logic_system_security_licensing_AbeClientInformationInterface;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_logic_util_event_EventStrings;
static import org_allbinary_media_audio_AllBinaryMediaManager;
static import org_allbinary_media_audio_PlayerQueue;
static import org_allbinary_media_audio_PrimaryPlayerQueueFactory;
static import org_allbinary_media_audio_SecondaryPlayerQueueFactory;
static import org_allbinary_media_audio_SelectSound;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_thread_SecondaryThreadPool;
static import org_allbinary_time_GameTickTimeDelayHelper;
static import org_allbinary_time_GameTickTimeDelayHelperFactory;
static import org_allbinary_time_TimeDelayHelper;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_util_BasicArrayListUtil;
static import org_allbinary_game_displayable_canvas_AllBinaryGameCanvasInterface;
static import org_allbinary_game_displayable_canvas_GameCanvasRunnableInterface;
static import org_allbinary_game_displayable_canvas_MenuListener;
static import org_allbinary_game_displayable_canvas_PopupMenuInterface;
static import org_allbinary_game_displayable_canvas_GameCanvasRunnable;
static import org_allbinary_game_displayable_canvas_GameCanvasPauseRunnable;
static import org_allbinary_game_displayable_canvas_FormUtil;
static import org_allbinary_game_displayable_canvas_MyFormUtil;
static import org_allbinary_game_displayable_canvas_EndGameInfo;
static import org_allbinary_game_displayable_canvas_NoMenuInputProcessor;
static import org_allbinary_game_displayable_canvas_BasicMenuInputProcessor;
static import org_allbinary_game_displayable_canvas_DemoGameBehavior;
static import org_allbinary_game_displayable_canvas_BaseMenuBehavior;
static import org_allbinary_game_displayable_canvas_BaseGameBehavior;
static import org_allbinary_game_displayable_canvas_BasicPopupMenuPaintable;
static import org_allbinary_game_displayable_canvas_PopupMenuInputProcessor;
static import org_allbinary_game_displayable_canvas_InGameMenuBehavior;
static import org_allbinary_game_displayable_canvas_GameLimitedCommandTextItemArrayFactory;
static import org_allbinary_game_displayable_canvas_PopupCommandFormInputProcessor;
static import org_allbinary_game_displayable_canvas_NullWaitGameRunnable;
static import org_allbinary_game_displayable_canvas_GameProcessor;
static import org_allbinary_game_displayable_canvas_CheatGameInputProcessor;
static import org_allbinary_game_displayable_canvas_EndGameProcessor;
static import org_allbinary_game_displayable_canvas_StartIntermissionProcessor;
static import org_allbinary_game_displayable_canvas_EndGamePaintable;
static import org_allbinary_game_displayable_canvas_NullDemoPaintable;
static import org_allbinary_game_displayable_canvas_DemoPaintableInterface;
static import org_allbinary_game_displayable_canvas_GameCanvasInputProcessor;
static import org_allbinary_game_displayable_canvas_FormInputProcessor;
static import org_allbinary_game_displayable_canvas_SaveHighScoreRunnable;

class AllBinaryGameCanvas : org_allbinary_canvas_RunnableCanvas.RunnableCanvas, org_allbinary_game_displayable_canvas_AllBinaryGameCanvasInterface.AllBinaryGameCanvasInterface, org_allbinary_game_displayable_canvas_GameCanvasRunnableInterface.GameCanvasRunnableInterface, org_allbinary_game_displayable_canvas_MenuListener.MenuListener, org_allbinary_game_IntermissionCompositeInterface.IntermissionCompositeInterface, org_allbinary_game_IntermissionEnableListenerInterface.IntermissionEnableListenerInterface, org_allbinary_game_displayable_canvas_PopupMenuInterface.PopupMenuInterface, org_allbinary_graphics_displayable_event_DisplayChangeEventListener.DisplayChangeEventListener, org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface
{
    alias ChoiceGroup = javax_microedition_lcdui_ChoiceGroup.ChoiceGroup;
    alias CommandListener = javax_microedition_lcdui_CommandListener.CommandListener;
    alias Font = javax_microedition_lcdui_Font.Font;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Item = javax_microedition_lcdui_Item.Item;
    alias NullCommandListener = javax_microedition_lcdui_NullCommandListener.NullCommandListener;
    alias AndroidUtil = org_allbinary_AndroidUtil.AndroidUtil;
    alias J2MEUtil = org_allbinary_J2MEUtil.J2MEUtil;
    alias GameAdStateFactory = org_allbinary_business_advertisement_GameAdStateFactory.GameAdStateFactory;
    alias BaseGameStatistics = org_allbinary_canvas_BaseGameStatistics.BaseGameStatistics;
    alias GameStatisticsFactory = org_allbinary_canvas_GameStatisticsFactory.GameStatisticsFactory;
    alias Processor = org_allbinary_canvas_Processor.Processor;
    alias RunnableCanvas = org_allbinary_canvas_RunnableCanvas.RunnableCanvas;
    alias DebugFactory = org_allbinary_debug_DebugFactory.DebugFactory;
    alias NoDebug = org_allbinary_debug_NoDebug.NoDebug;
    alias GameAdState = org_allbinary_game_GameAdState.GameAdState;
    alias GameInfo = org_allbinary_game_GameInfo.GameInfo;
    alias GameStrings = org_allbinary_game_GameStrings.GameStrings;
    alias GameTypeFactory = org_allbinary_game_GameTypeFactory.GameTypeFactory;
    alias Intermission = org_allbinary_game_Intermission.Intermission;
    alias IntermissionCompositeInterface = org_allbinary_game_IntermissionCompositeInterface.IntermissionCompositeInterface;
    alias IntermissionEnableListenerInterface = org_allbinary_game_IntermissionEnableListenerInterface.IntermissionEnableListenerInterface;
    alias IntermissionInterface = org_allbinary_game_IntermissionInterface.IntermissionInterface;
    alias PlayerTypesFactory = org_allbinary_game_PlayerTypesFactory.PlayerTypesFactory;
    alias GameCommandsFactory = org_allbinary_game_commands_GameCommandsFactory.GameCommandsFactory;
    alias InGameFeatures = org_allbinary_game_configuration_InGameFeatures.InGameFeatures;
    alias InGameOptionsForm = org_allbinary_game_configuration_InGameOptionsForm.InGameOptionsForm;
    alias ChangedGameFeatureListener = org_allbinary_game_configuration_event_ChangedGameFeatureListener.ChangedGameFeatureListener;
    alias GameInitializedEvent = org_allbinary_game_configuration_event_GameInitializedEvent.GameInitializedEvent;
    alias GameInitializedEventHandler = org_allbinary_game_configuration_event_GameInitializedEventHandler.GameInitializedEventHandler;
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias GameFeatureFactory = org_allbinary_game_configuration_feature_GameFeatureFactory.GameFeatureFactory;
    alias GameFeatureUtil = org_allbinary_game_configuration_feature_GameFeatureUtil.GameFeatureUtil;
    alias InputFeatureFactory = org_allbinary_game_configuration_feature_InputFeatureFactory.InputFeatureFactory;
    alias MainFeatureFactory = org_allbinary_game_configuration_feature_MainFeatureFactory.MainFeatureFactory;
    alias SensorFeatureFactory = org_allbinary_game_configuration_feature_SensorFeatureFactory.SensorFeatureFactory;
    alias TouchFeatureFactory = org_allbinary_game_configuration_feature_TouchFeatureFactory.TouchFeatureFactory;
    alias GameLevelDisplayChangeEventListenersFactory = org_allbinary_game_displayable_GameLevelDisplayChangeEventListenersFactory.GameLevelDisplayChangeEventListenersFactory;
    alias BasicBuildGameInitializerFactory = org_allbinary_game_init_BasicBuildGameInitializerFactory.BasicBuildGameInitializerFactory;
    alias GameInitializationUtil = org_allbinary_game_init_GameInitializationUtil.GameInitializationUtil;
    alias GameInputStrings = org_allbinary_game_input_GameInputStrings.GameInputStrings;
    alias InputProcessor = org_allbinary_game_input_InputProcessor.InputProcessor;
    alias NoPlayerGameInput = org_allbinary_game_input_NoPlayerGameInput.NoPlayerGameInput;
    alias PlayerGameInput = org_allbinary_game_input_PlayerGameInput.PlayerGameInput;
    alias GameKeyEventHandler = org_allbinary_game_input_event_GameKeyEventHandler.GameKeyEventHandler;
    alias AllBinaryGameLayerManager = org_allbinary_game_layer_AllBinaryGameLayerManager.AllBinaryGameLayerManager;
    alias SWTUtil = org_allbinary_game_layer_SWTUtil.SWTUtil;
    alias ColorFillBasePaintable = org_allbinary_game_paint_ColorFillBasePaintable.ColorFillBasePaintable;
    alias ColorFillPaintableFactory = org_allbinary_game_paint_ColorFillPaintableFactory.ColorFillPaintableFactory;
    alias ResourceLoadingLevel = org_allbinary_game_resource_ResourceLoadingLevel.ResourceLoadingLevel;
    alias ResourceLoadingLevelFactory = org_allbinary_game_resource_ResourceLoadingLevelFactory.ResourceLoadingLevelFactory;
    alias HighScore = org_allbinary_game_score_HighScore.HighScore;
    alias HighScoresHelperBaseInterface = org_allbinary_game_score_HighScoresHelperBaseInterface.HighScoresHelperBaseInterface;
    alias HighScoresFactoryInterface = org_allbinary_game_score_HighScoresFactoryInterface.HighScoresFactoryInterface;
    alias HighScoresPaintable = org_allbinary_game_score_HighScoresPaintable.HighScoresPaintable;
    alias NullHighScoresSingletonFactory = org_allbinary_game_score_NullHighScoresSingletonFactory.NullHighScoresSingletonFactory;
    alias HighScoreTextBox = org_allbinary_game_score_displayable_HighScoreTextBox.HighScoreTextBox;
    alias GameState = org_allbinary_game_state_GameState.GameState;
    alias GameStateFactory = org_allbinary_game_state_GameStateFactory.GameStateFactory;
    alias GraphicsStrings = org_allbinary_graphics_GraphicsStrings.GraphicsStrings;
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    alias ScreenCapture = org_allbinary_graphics_ScreenCapture.ScreenCapture;
    alias ScreenCaptureFactory = org_allbinary_graphics_ScreenCaptureFactory.ScreenCaptureFactory;
    alias ProgressCanvas = org_allbinary_graphics_canvas_transition_progress_ProgressCanvas.ProgressCanvas;
    alias ProgressCanvasFactory = org_allbinary_graphics_canvas_transition_progress_ProgressCanvasFactory.ProgressCanvasFactory;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias BasicColorSetUtil = org_allbinary_graphics_color_BasicColorSetUtil.BasicColorSetUtil;
    alias CanvasStrings = org_allbinary_graphics_displayable_CanvasStrings.CanvasStrings;
    alias DisplayInfoSingleton = org_allbinary_graphics_displayable_DisplayInfoSingleton.DisplayInfoSingleton;
    alias GameTickDisplayInfoSingleton = org_allbinary_graphics_displayable_GameTickDisplayInfoSingleton.GameTickDisplayInfoSingleton;
    alias MyCommandsFactory = org_allbinary_graphics_displayable_command_MyCommandsFactory.MyCommandsFactory;
    alias DisplayChangeEvent = org_allbinary_graphics_displayable_event_DisplayChangeEvent.DisplayChangeEvent;
    alias DisplayChangeEventHandler = org_allbinary_graphics_displayable_event_DisplayChangeEventHandler.DisplayChangeEventHandler;
    alias DisplayChangeEventListener = org_allbinary_graphics_displayable_event_DisplayChangeEventListener.DisplayChangeEventListener;
    alias MyFontProcessor = org_allbinary_graphics_font_MyFontProcessor.MyFontProcessor;
    alias UpdateMyFontInterface = org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface;
    alias UpdateMyFontProcessor = org_allbinary_graphics_font_UpdateMyFontProcessor.UpdateMyFontProcessor;
    alias CommandCurrentSelectionFormFactory = org_allbinary_graphics_form_CommandCurrentSelectionFormFactory.CommandCurrentSelectionFormFactory;
    alias FormPaintable = org_allbinary_graphics_form_FormPaintable.FormPaintable;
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
    alias NullInitUpdatePaintable = org_allbinary_graphics_paint_NullInitUpdatePaintable.NullInitUpdatePaintable;
    alias NullPaintable = org_allbinary_graphics_paint_NullPaintable.NullPaintable;
    alias Paintable = org_allbinary_graphics_paint_Paintable.Paintable;
    alias PaintableInterface = org_allbinary_graphics_paint_PaintableInterface.PaintableInterface;
    alias OpenGLImageSpecificFactory = org_allbinary_image_opengles_OpenGLImageSpecificFactory.OpenGLImageSpecificFactory;
    alias SensorGameUpdateProcessor = org_allbinary_input_gyro_SensorGameUpdateProcessor.SensorGameUpdateProcessor;
    alias SingleSensorGameUpdateProcessor = org_allbinary_input_gyro_SingleSensorGameUpdateProcessor.SingleSensorGameUpdateProcessor;
    alias BaseTouchInput = org_allbinary_input_motion_button_BaseTouchInput.BaseTouchInput;
    alias NoButtonsTouchInputFactory = org_allbinary_input_motion_button_NoButtonsTouchInputFactory.NoButtonsTouchInputFactory;
    alias TouchButtonFactory = org_allbinary_input_motion_button_TouchButtonFactory.TouchButtonFactory;
    alias TouchButtonsPaintableFactory = org_allbinary_input_motion_button_TouchButtonsPaintableFactory.TouchButtonsPaintableFactory;
    alias TouchScreenFactory = org_allbinary_input_motion_button_TouchScreenFactory.TouchScreenFactory;
    alias BasicMotionGesturesHandler = org_allbinary_input_motion_gesture_observer_BasicMotionGesturesHandler.BasicMotionGesturesHandler;
    alias ForcedLogUtil = org_allbinary_logic_communication_log_ForcedLogUtil.ForcedLogUtil;
    alias PreLogUtil = org_allbinary_logic_communication_log_PreLogUtil.PreLogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias OperatingSystemFactory = org_allbinary_logic_system_os_OperatingSystemFactory.OperatingSystemFactory;
    alias AbeClientInformationInterface = org_allbinary_logic_system_security_licensing_AbeClientInformationInterface.AbeClientInformationInterface;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias EventStrings = org_allbinary_logic_util_event_EventStrings.EventStrings;
    alias AllBinaryMediaManager = org_allbinary_media_audio_AllBinaryMediaManager.AllBinaryMediaManager;
    alias PlayerQueue = org_allbinary_media_audio_PlayerQueue.PlayerQueue;
    alias PrimaryPlayerQueueFactory = org_allbinary_media_audio_PrimaryPlayerQueueFactory.PrimaryPlayerQueueFactory;
    alias SecondaryPlayerQueueFactory = org_allbinary_media_audio_SecondaryPlayerQueueFactory.SecondaryPlayerQueueFactory;
    alias SelectSound = org_allbinary_media_audio_SelectSound.SelectSound;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias SecondaryThreadPool = org_allbinary_thread_SecondaryThreadPool.SecondaryThreadPool;
    alias GameTickTimeDelayHelper = org_allbinary_time_GameTickTimeDelayHelper.GameTickTimeDelayHelper;
    alias GameTickTimeDelayHelperFactory = org_allbinary_time_GameTickTimeDelayHelperFactory.GameTickTimeDelayHelperFactory;
    alias TimeDelayHelper = org_allbinary_time_TimeDelayHelper.TimeDelayHelper;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias BasicArrayListUtil = org_allbinary_util_BasicArrayListUtil.BasicArrayListUtil;
    alias AllBinaryGameCanvasInterface = org_allbinary_game_displayable_canvas_AllBinaryGameCanvasInterface.AllBinaryGameCanvasInterface;
    alias GameCanvasRunnableInterface = org_allbinary_game_displayable_canvas_GameCanvasRunnableInterface.GameCanvasRunnableInterface;
    alias MenuListener = org_allbinary_game_displayable_canvas_MenuListener.MenuListener;
    alias PopupMenuInterface = org_allbinary_game_displayable_canvas_PopupMenuInterface.PopupMenuInterface;
    alias GameCanvasRunnable = org_allbinary_game_displayable_canvas_GameCanvasRunnable.GameCanvasRunnable;
    alias GameCanvasPauseRunnable = org_allbinary_game_displayable_canvas_GameCanvasPauseRunnable.GameCanvasPauseRunnable;
    alias FormUtil = org_allbinary_game_displayable_canvas_FormUtil.FormUtil;
    alias MyFormUtil = org_allbinary_game_displayable_canvas_MyFormUtil.MyFormUtil;
    alias EndGameInfo = org_allbinary_game_displayable_canvas_EndGameInfo.EndGameInfo;
    alias NoMenuInputProcessor = org_allbinary_game_displayable_canvas_NoMenuInputProcessor.NoMenuInputProcessor;
    alias BasicMenuInputProcessor = org_allbinary_game_displayable_canvas_BasicMenuInputProcessor.BasicMenuInputProcessor;
    alias DemoGameBehavior = org_allbinary_game_displayable_canvas_DemoGameBehavior.DemoGameBehavior;
    alias BaseMenuBehavior = org_allbinary_game_displayable_canvas_BaseMenuBehavior.BaseMenuBehavior;
    alias BaseGameBehavior = org_allbinary_game_displayable_canvas_BaseGameBehavior.BaseGameBehavior;
    alias BasicPopupMenuPaintable = org_allbinary_game_displayable_canvas_BasicPopupMenuPaintable.BasicPopupMenuPaintable;
    alias PopupMenuInputProcessor = org_allbinary_game_displayable_canvas_PopupMenuInputProcessor.PopupMenuInputProcessor;
    alias InGameMenuBehavior = org_allbinary_game_displayable_canvas_InGameMenuBehavior.InGameMenuBehavior;
    alias GameLimitedCommandTextItemArrayFactory = org_allbinary_game_displayable_canvas_GameLimitedCommandTextItemArrayFactory.GameLimitedCommandTextItemArrayFactory;
    alias PopupCommandFormInputProcessor = org_allbinary_game_displayable_canvas_PopupCommandFormInputProcessor.PopupCommandFormInputProcessor;
    alias NullWaitGameRunnable = org_allbinary_game_displayable_canvas_NullWaitGameRunnable.NullWaitGameRunnable;
    alias GameProcessor = org_allbinary_game_displayable_canvas_GameProcessor.GameProcessor;
    alias CheatGameInputProcessor = org_allbinary_game_displayable_canvas_CheatGameInputProcessor.CheatGameInputProcessor;
    alias EndGameProcessor = org_allbinary_game_displayable_canvas_EndGameProcessor.EndGameProcessor;
    alias StartIntermissionProcessor = org_allbinary_game_displayable_canvas_StartIntermissionProcessor.StartIntermissionProcessor;
    alias EndGamePaintable = org_allbinary_game_displayable_canvas_EndGamePaintable.EndGamePaintable;
    alias NullDemoPaintable = org_allbinary_game_displayable_canvas_NullDemoPaintable.NullDemoPaintable;
    alias DemoPaintableInterface = org_allbinary_game_displayable_canvas_DemoPaintableInterface.DemoPaintableInterface;
    alias GameCanvasInputProcessor = org_allbinary_game_displayable_canvas_GameCanvasInputProcessor.GameCanvasInputProcessor;
    alias FormInputProcessor = org_allbinary_game_displayable_canvas_FormInputProcessor.FormInputProcessor;
    alias SaveHighScoreRunnable = org_allbinary_game_displayable_canvas_SaveHighScoreRunnable.SaveHighScoreRunnable;
    BasicColorFactory basicColorFactory;
    BasicColorSetUtil basicSetColorUtil;
    TouchFeatureFactory touchFeatureFactory;
    OpenGLFeatureFactory openGLFeatureFactory;
    TouchButtonFactory touchButtonFactory;
    GameAdStateFactory gameAdStateFactory;
    GameStrings gameStrings;
    GameInputStrings gameInputStrings;
    GameStateFactory gameStateFactory;
    private GameTickTimeDelayHelper gameTickTimeDelayHelper;
    private GameTickDisplayInfoSingleton gameTickDisplayInfoSingleton;
    GameCanvasRunnable gameRunnable;
    GameCanvasPauseRunnable gamePauseRunnable;
    FormUtil formUtil;
    MyFormUtil myFormUtil;
    private MyFontProcessor updateMyFontProcessor;
    private MyFontProcessor myFontProcessor;
    Paintable gameSpecificPaintable;
    private SensorGameUpdateProcessor sensorGameUpdateProcessor;
    EndGameInfo endGameInfo;
    private IntermissionInterface startIntermissionInterface;
    private IntermissionInterface endLevelIntermissionInterface;
    AllBinaryGameLayerManager gameLayerManager;
    private GameState gameState;
    private bool gameOver;
    private bool initialized;
    private TimeDelayHelper gameStateTimeHelper;
    HighScoresHelperBaseInterface highScoresHelper;
    private bool highScoreSubmitted;
    private HighScoresPaintable realHighScoresPaintable;
    private Paintable highScoresPaintable;
    private BasicArrayList localPlayerGameInputList;
    private bool isCheating;
    private ABHashtable hashtable;
    private bool isSingleKeyRepeatableProcessing;
    private BasicBuildGameInitializerFactory gameInitializationInterfaceFactoryInterface;
    private Paintable touchButtonsPaintable;
    Paintable touchPaintable;
    private PlayerGameInput cheatProcessor;
    private Processor gameInputProcessor;
    private Processor endGameProcessor;
    private Processor realEndGameProcessor;
    private Processor startIntermissionProcessor;
    private Processor realStartIntermissionProcessor;
    private Paintable endGamePaintable;
    private Paintable endGameStatePaintable;
    Paintable nonBotPaintable;
    private Paintable intermissionPaintable;
    private InitUpdatePaintable startIntermissionPaintable;
    private Processor mainStateProcessor;
    private Processor processGameProcessor;
    private HighScoresFactoryInterface highScoresFactoryInterface;
    private int startLevel;
    private BasicMenuInputProcessor mainMenuInputProcessor;
    private BasicMenuInputProcessor popupMenuInputProcessor;
    private BasicMenuInputProcessor menuInputProcessor;
    private ScrollSelectionForm menuForm;
    private Paintable formPaintable;
    private Paintable openMenuPaintable;
    private Paintable menuPaintable;
    private BaseTouchInput currentTouchInputFactory;
    ColorFillBasePaintable colorFillPaintable;
    private BaseGameStatistics baseGameStatistics;
    private PlayerQueue primaryPlayerQueue;
    private PlayerQueue secondaryPlayerQueue;
    string BUILD_GAME = "buildGame";
    GameTypeFactory gameTypeFactory;
    ScreenCapture screenCapture;
    private BasicMotionGesturesHandler basicMotionGesturesHandler;
    private GameKeyEventHandler gameKeyEventHandler;
    private DemoGameBehavior gameBehavior;
    private BaseMenuBehavior menuBehavior;
    private PaintableInterface progressPaintable;
    int fontHeightP;
    private DemoPaintableInterface gameCanvasStartListener;
    private InputProcessor rawGameInputProcessor;
    private InputProcessor rawInputProcessor;
    private InputProcessor inputProcessor;
    private long YIELD_SLEEP = 100L;
    enum int id = 0;
    enum int TYPE = 2;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_AllBinaryGameCanvas()
{
    this.basicColorFactory = BasicColorFactory.getInstance();
    this.basicSetColorUtil = BasicColorSetUtil.getInstance();
    this.touchFeatureFactory = TouchFeatureFactory.getInstance();
    this.openGLFeatureFactory = OpenGLFeatureFactory.getInstance();
    this.touchButtonFactory = TouchButtonFactory.getInstance();
    this.gameAdStateFactory = GameAdStateFactory.getInstance();
    this.gameStrings = GameStrings.getInstance();
    this.gameInputStrings = GameInputStrings.getInstance();
    this.gameStateFactory = GameStateFactory.getInstance();
    this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();
    this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
    this.gameRunnable = new GameCanvasRunnable(this);
    this.gamePauseRunnable = new GameCanvasPauseRunnable(this);
    this.formUtil = FormUtil.getInstance();
    this.myFormUtil = MyFormUtil.getInstance();
    this.updateMyFontProcessor = new UpdateMyFontProcessor(this);
    this.myFontProcessor = this.updateMyFontProcessor;
    this.gameSpecificPaintable = NullPaintable.getInstance();
    this.sensorGameUpdateProcessor = new SingleSensorGameUpdateProcessor();
    this.endGameInfo = new EndGameInfo();
    this.startIntermissionInterface = new Intermission();
    this.endLevelIntermissionInterface = new Intermission();
    this.gameLayerManager = AllBinaryGameLayerManager.getNullInstance();
    this.gameState = this.gameStateFactory.NO_GAME_STATE;
    this.gameStateTimeHelper = new TimeDelayHelper(0);
    this.realHighScoresPaintable = new HighScoresPaintable();
    this.highScoresPaintable = NullPaintable.getInstance();
    this.localPlayerGameInputList = new BasicArrayListD();
    this.hashtable = this.stdUtil.NULL_TABLE;
    this.gameInitializationInterfaceFactoryInterface = BasicBuildGameInitializerFactory.NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY;
    this.touchButtonsPaintable = NullPaintable.getInstance();
    this.touchPaintable = NullPaintable.getInstance();
    this.cheatProcessor = NoPlayerGameInput.getInstance();
    this.gameInputProcessor = Processor.getInstance();
    this.endGameProcessor = Processor.getInstance();
    this.realEndGameProcessor = Processor.getInstance();
    this.startIntermissionProcessor = Processor.getInstance();
    this.realStartIntermissionProcessor = Processor.getInstance();
    this.endGamePaintable = NullPaintable.getInstance();
    this.endGameStatePaintable = NullPaintable.getInstance();
    this.nonBotPaintable = NullPaintable.getInstance();
    this.intermissionPaintable = NullPaintable.getInstance();
    this.startIntermissionPaintable = NullInitUpdatePaintable.getInstance();
    this.mainStateProcessor = Processor.getInstance();
    this.processGameProcessor = Processor.getInstance();
    this.mainMenuInputProcessor = NoMenuInputProcessor.getInstance();
    this.popupMenuInputProcessor = NoMenuInputProcessor.getInstance();
    this.menuInputProcessor = NoMenuInputProcessor.getInstance();
    this.menuForm = ScrollSelectionForm.getNullScrollSelectionForm();
    this.formPaintable = NullPaintable.getInstance();
    this.openMenuPaintable = NullPaintable.getInstance();
    this.menuPaintable = NullPaintable.getInstance();
    this.currentTouchInputFactory = NoButtonsTouchInputFactory.getInstance();
    this.colorFillPaintable = ColorFillPaintableFactory.getInstance_jstatic().getInstance(this.basicColorFactory.BLACK, true);
    this.baseGameStatistics = GameStatisticsFactory.getInstance();
    this.primaryPlayerQueue = PrimaryPlayerQueueFactory.getInstance();
    this.secondaryPlayerQueue = SecondaryPlayerQueueFactory.getInstance();
    this.gameTypeFactory = GameTypeFactory.getInstance();
    this.screenCapture = ScreenCaptureFactory.getInstance();
    this.basicMotionGesturesHandler = BasicMotionGesturesHandler.getInstance();
    this.gameKeyEventHandler = GameKeyEventHandler.getInstance();
    this.progressPaintable = ProgressCanvasFactory.getLazyInstance();
    this.gameCanvasStartListener = NullDemoPaintable.NULL_DEMO_PAINTABLE;
    this.rawGameInputProcessor = new GameCanvasInputProcessor(this);
    this.rawInputProcessor = new FormInputProcessor(this);
    this.inputProcessor = this.getRawGameInputProcessor();
}
    static if (__traits(hasMember, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "setCurrentThread") && __traits(getOverloads, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "setCurrentThread").length > 0) alias setCurrentThread = org_allbinary_canvas_RunnableCanvas.RunnableCanvas.setCurrentThread;
    static if (__traits(hasMember, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "processSleep") && __traits(getOverloads, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "processSleep").length > 0) alias processSleep = org_allbinary_canvas_RunnableCanvas.RunnableCanvas.processSleep;
    static if (__traits(hasMember, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "pause") && __traits(getOverloads, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "pause").length > 0) alias pause = org_allbinary_canvas_RunnableCanvas.RunnableCanvas.pause;
    static if (__traits(hasMember, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "unPause") && __traits(getOverloads, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "unPause").length > 0) alias unPause = org_allbinary_canvas_RunnableCanvas.RunnableCanvas.unPause;
    static if (__traits(hasMember, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "isPausable") && __traits(getOverloads, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "isPausable").length > 0) alias isPausable = org_allbinary_canvas_RunnableCanvas.RunnableCanvas.isPausable;
    static if (__traits(hasMember, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "initCommands") && __traits(getOverloads, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "initCommands").length > 0) alias initCommands = org_allbinary_canvas_RunnableCanvas.RunnableCanvas.initCommands;
    static if (__traits(hasMember, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "draw") && __traits(getOverloads, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "draw").length > 0) alias draw = org_allbinary_canvas_RunnableCanvas.RunnableCanvas.draw;
    static if (__traits(hasMember, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "paint") && __traits(getOverloads, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "paint").length > 0) alias paint = org_allbinary_canvas_RunnableCanvas.RunnableCanvas.paint;
    static if (__traits(hasMember, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "keyPressed") && __traits(getOverloads, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "keyPressed").length > 0) alias keyPressed = org_allbinary_canvas_RunnableCanvas.RunnableCanvas.keyPressed;
    static if (__traits(hasMember, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "keyReleased") && __traits(getOverloads, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "keyReleased").length > 0) alias keyReleased = org_allbinary_canvas_RunnableCanvas.RunnableCanvas.keyReleased;
    static if (__traits(hasMember, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "keyRepeated") && __traits(getOverloads, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "keyRepeated").length > 0) alias keyRepeated = org_allbinary_canvas_RunnableCanvas.RunnableCanvas.keyRepeated;
    static if (__traits(hasMember, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "keyPressedByDevice") && __traits(getOverloads, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "keyPressedByDevice").length > 0) alias keyPressedByDevice = org_allbinary_canvas_RunnableCanvas.RunnableCanvas.keyPressedByDevice;
    static if (__traits(hasMember, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "keyRepeatedByDevice") && __traits(getOverloads, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "keyRepeatedByDevice").length > 0) alias keyRepeatedByDevice = org_allbinary_canvas_RunnableCanvas.RunnableCanvas.keyRepeatedByDevice;
    static if (__traits(hasMember, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "keyReleasedByDevice") && __traits(getOverloads, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "keyReleasedByDevice").length > 0) alias keyReleasedByDevice = org_allbinary_canvas_RunnableCanvas.RunnableCanvas.keyReleasedByDevice;
    static if (__traits(hasMember, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "run") && __traits(getOverloads, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "run").length > 0) alias run = org_allbinary_canvas_RunnableCanvas.RunnableCanvas.run;
    static if (__traits(hasMember, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "setRunning") && __traits(getOverloads, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "setRunning").length > 0) alias setRunning = org_allbinary_canvas_RunnableCanvas.RunnableCanvas.setRunning;
    static if (__traits(hasMember, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "isSingleThread") && __traits(getOverloads, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "isSingleThread").length > 0) alias isSingleThread = org_allbinary_canvas_RunnableCanvas.RunnableCanvas.isSingleThread;
    static if (__traits(hasMember, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "getType") && __traits(getOverloads, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "getType").length > 0) alias getType = org_allbinary_canvas_RunnableCanvas.RunnableCanvas.getType;
    static if (__traits(hasMember, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "getTitle") && __traits(getOverloads, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "getTitle").length > 0) alias getTitle = org_allbinary_canvas_RunnableCanvas.RunnableCanvas.getTitle;
    static if (__traits(hasMember, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "isPaused") && __traits(getOverloads, org_allbinary_canvas_RunnableCanvas.RunnableCanvas, "isPaused").length > 0) alias isPaused = org_allbinary_canvas_RunnableCanvas.RunnableCanvas.isPaused;
    

    this(CommandListener commandListener, AllBinaryGameLayerManager gameLayerManager, HighScoresFactoryInterface highScoresFactoryInterface, BasicBuildGameInitializerFactory gameInitializationInterfaceFactoryInterface, bool buffered)
    {
        super(commandListener, CanvasStrings.getInstance().EMPTY_CHILD_NAME_LIST, true);
        this.jfields_AllBinaryGameCanvas();
        this.highScoresHelper = highScoresFactoryInterface.createHighScoresHelper();
        this.gameInitializationInterfaceFactoryInterface = gameInitializationInterfaceFactoryInterface;
        this.init_(gameLayerManager, buffered);
        this.highScoresFactoryInterface = highScoresFactoryInterface;
        if (this.gameLayerManager.getGameInfo().getGameType() is this.gameTypeFactory.BOT || this.gameLayerManager.getGameInfo().getGameType() is this.gameTypeFactory.NONE) {
            this.gameBehavior = DemoGameBehavior.getInstance();
            this.menuBehavior = BaseMenuBehavior.getInstance();
        } else {
            this.gameBehavior = BaseGameBehavior.getInstance();
            this.menuBehavior = this.getInGameMenuBehavior();
        }
        this.initPopupMenu();
        this.initMenu();
        this.initSpecialPaint();
        DisplayChangeEventHandler.getInstance().addListenerInterface(this);
    }
    

    void updateMeasurement(Graphics graphics)
    {
        try {
            Font font = graphics.getFont();
            this.logUtil.putF(jstr(new StringMaker().append(this.commonStrings.START).append(this.canvasStrings.FD_WIDTH).appendint(MyFontProcessor.defaultCharWidth(font)).append(this.canvasStrings.FD_HEIGHT).appendint(font.getHeight())), this, this.canvasStrings.UPDATE_MEASUREMENT);
            this.fontHeightP = font.getHeight();
            this.myFormUtil.updateMeasurement(graphics);
            Rectangle popupMenuRectangle = this.myFormUtil.getPopupMenuRectangle();
            BasicPopupMenuPaintable basicPopupMenuPaintable = (jcast!(BasicPopupMenuPaintable)(this.getOpenMenuPaintable()));
            basicPopupMenuPaintable.init_(popupMenuRectangle);
            if (this.getPopupMenuInputProcessor() !is NoMenuInputProcessor.getInstance()) {
                PopupMenuInputProcessor popupMenuInputProcessor = (jcast!(PopupMenuInputProcessor)(this.getPopupMenuInputProcessor()));
                popupMenuInputProcessor.init_(popupMenuRectangle);
            }
            this.myFontProcessor = MyFontProcessor.getInstance();
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.canvasStrings.ON_DISPLAY_CHANGE_EVENT, e);
        }
    }
    

    BaseMenuBehavior getInGameMenuBehavior()
    {
        return InGameMenuBehavior.getInstance();
    }
    

    override void setCurrentThread()
    {
        if (J2MEUtil.isHTML()) {
            super.setCurrentThreadFake();
        } else {
            super.setCurrentThread();
        }
    }
    

    void onEvent(AllBinaryEventObject eventObject)
    {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
    }
    

    void onDisplayChangeEvent(DisplayChangeEvent displayChangeEvent)
    {
        try {
            this.logUtil.putF(jstr(new StringMaker().append(this.commonStrings.START).append(jstr(DisplayInfoSingleton.getInstance()))), this, this.canvasStrings.UPDATE_MEASUREMENT);
            this.myFontProcessor = this.updateMyFontProcessor;
            this.menuBehavior.onDisplayChangeEvent(this, displayChangeEvent);
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.canvasStrings.ON_DISPLAY_CHANGE_EVENT, e);
        }
    }
    

    void updateMenuFromEvent(DisplayChangeEvent displayChangeEvent)
    {
        FormType formType = FormTypeFactory.getInstance().getFormType();
        Rectangle rectangle = this.formUtil.createFormRectangle();
        this.menuForm.init_(rectangle, formType);
        if (this.currentTouchInputFactory !is NoButtonsTouchInputFactory.getInstance()) {
            this.touchButtonFactory.toggle(this.isPaused(), this.currentTouchInputFactory.getList());
        }
        this.myFontProcessor = this.updateMyFontProcessor;
    }
    

    override void processSleep()
    {
        super.processSleep();
        if (AllBinaryMediaManager.update()) {
            if (!this.primaryPlayerQueue.process()) {
                this.secondaryPlayerQueue.process();
            }
        }
        if (this.menuInputProcessor.processInputList() != -1) {
            this.runnableCanvasRefreshHelper.process();
        }
    }
    

    void initPopupMenu()
    {
        if (this.popupMenuInputProcessor is NoMenuInputProcessor.getInstance()) {
            Features features = Features.getInstance();
            Rectangle popupMenuRectangle = this.myFormUtil.getPopupMenuRectangle();
            if (features.isFeature(this.touchFeatureFactory.TOUCH_ENABLED)) {
                this.setOpenMenuPaintable(new BasicPopupMenuPaintable(popupMenuRectangle, this.gameLayerManager.getBackgroundBasicColor(), this.gameLayerManager.getForegroundBasicColor()));
                this.setPopupMenuInputProcessor(new PopupMenuInputProcessor(new BasicArrayListD(), -1, this, popupMenuRectangle));
            }
        } else {
        }
    }
    

    void initMenu()
    {
        try {
            this.menuBehavior.initMenu(this);
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "initMenu", e);
        }
    }
    

    void initMenu2()
    {
        this.closeMenu();
        FormType formType = FormTypeFactory.getInstance().getFormType();
        GameLimitedCommandTextItemArrayFactory gameLimitedCommandTextItemArrayFactory = GameLimitedCommandTextItemArrayFactory.getInstance();
        CommandTextItemArrayFactory commandTextItemArrayFactory = gameLimitedCommandTextItemArrayFactory.getCommandTextItemArrayFactory();
        ABCustomItem[] items = commandTextItemArrayFactory.getInstance(this.getCommandStack(), this.gameLayerManager.getBackgroundBasicColor(), this.gameLayerManager.getForegroundBasicColor());
        Rectangle rectangle = this.formUtil.createFormRectangle();
        this.setMenuForm(CommandCurrentSelectionFormFactory.getInstance(StringUtil.getInstance().EMPTY_STRING, items, rectangle, formType, 25, false, this.gameLayerManager.getBackgroundBasicColor(), this.gameLayerManager.getForegroundBasicColor()));
        ScrollSelectionForm scrollSelectionForm = this.getMenuForm();
        Features features = Features.getInstance();
        if (features.isFeature(this.touchFeatureFactory.TOUCH_ENABLED)) {
            this.mainMenuInputProcessor = new PopupCommandFormInputProcessor(new BasicArrayListD(), -1, this, scrollSelectionForm, jcast!(PopupMenuInputProcessor)(this.getPopupMenuInputProcessor()));
        } else {
        }
        this.setMenuInputProcessor(this.getPopupMenuInputProcessor());
        if (scrollSelectionForm !is ScrollSelectionFormNoneFactory.getInstance()) {
            this.setFormPaintable(new FormPaintable(scrollSelectionForm));
        } else {
        }
        this.closeMenu();
    }
    

    void updateMenu()
    {
        try {
            this.menuBehavior.updateMenu(this);
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "initMenu", e);
        }
    }
    

    void updateMenu2()
    {
        ScrollSelectionForm scrollSelectionForm = this.getMenuForm();
        scrollSelectionForm.deleteAll();
        GameLimitedCommandTextItemArrayFactory gameLimitedCommandTextItemArrayFactory = GameLimitedCommandTextItemArrayFactory.getInstance();
        CommandTextItemArrayFactory commandTextItemArrayFactory = gameLimitedCommandTextItemArrayFactory.getCommandTextItemArrayFactory();
        ABCustomItem[] items = commandTextItemArrayFactory.getInstance(this.getCommandStack(), this.gameLayerManager.getBackgroundBasicColor(), this.gameLayerManager.getForegroundBasicColor());
        int size = cast(int) items.length;
        for (int index = 0; index < size; index++) {
            scrollSelectionForm.append(items[index]);
        }
        FormType formType = FormTypeFactory.getInstance().getFormType();
        Rectangle rectangle = this.formUtil.createFormRectangle();
        scrollSelectionForm.init_(rectangle, formType);
    }
    

    override void pause()
    {
        this.gameBehavior.pause(this);
        this.closeMenu();
        super.pause();
        this.touchButtonFactory.toggle(this.isPaused(), BasicArrayListUtil.getInstance().getImmutableInstance());
        this.tsUtil.gc();
    }
    

    override void unPause()
    {
        this.logUtil.putF(this.commonStrings.START, this, this.gameStrings.UNPAUSE);
        this.closeMenu();
        this.tsUtil.gc();
        super.unPause();
        this.touchButtonFactory.toggle(this.isPaused(), BasicArrayListUtil.getInstance().getImmutableInstance());
        this.gameBehavior.unPause(this);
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
    

    void popupMenu()
    {
        this.menuBehavior.popupMenu(this);
    }
    

    void popupMenu2()
    {
        this.primaryPlayerQueue.add(SelectSound.getInstance());
        this.setMenuPaintable(this.getFormPaintable());
        this.setMenuInputProcessor(this.mainMenuInputProcessor);
        this.basicMotionGesturesHandler.addListenerInterface(this.mainMenuInputProcessor);
        this.gameKeyEventHandler.addListener(this.mainMenuInputProcessor);
    }
    

    void toggleMenu()
    {
        this.logUtil.putF(this.commonStrings.START, this, this.gameStrings.TOGGLE_MENU);
        if (this.getMenuPaintable() is this.getOpenMenuPaintable()) {
            this.pause();
            this.updateMenu();
            this.popupMenu();
        } else if (this.getMenuPaintable() is this.getFormPaintable()) {
            this.primaryPlayerQueue.add(SelectSound.getInstance());
            this.unPause();
        }
    }
    

    void closeMenu()
    {
        this.menuBehavior.closeMenu(this);
    }
    

    void closeMenu2()
    {
        this.setMenuPaintable(this.getOpenMenuPaintable());
        this.basicMotionGesturesHandler.removeListener(this.mainMenuInputProcessor);
        this.gameKeyEventHandler.removeListener(this.mainMenuInputProcessor);
        this.setMenuInputProcessor(this.getPopupMenuInputProcessor());
    }
    

    void open()
    {
        this.basicMotionGesturesHandler.addListenerInterface(this.menuInputProcessor);
        this.gameKeyEventHandler.addListener(this.menuInputProcessor);
    }
    

    void close()
    {
        this.basicMotionGesturesHandler.removeListener(this.menuInputProcessor);
        this.gameKeyEventHandler.removeListener(this.menuInputProcessor);
        this.primaryPlayerQueue.clear();
        this.secondaryPlayerQueue.clear();
    }
    

    void processorInit()
    {
        this.setMainStateProcessor(Processor.getInstance());
        this.setProcessGameProcessorInit();
    }
    

    void setProcessGameProcessorInit()
    {
        this.setProcessGameProcessor(new GameProcessor(this));
    }
    

    void initSpecialPaint()
    {
        this.menuBehavior.initSpecialPaint(this);
    }
    

    private void init_(AllBinaryGameLayerManager gameLayerManager, bool buffered)
    {
        this.gameStateTimeHelper.setStartTimeTNT();
        this.setHighScoreSubmitted(false);
        this.setLayerManager(gameLayerManager);
        if (!buffered) {
            string BUFF_MESSAGE = "XXX Not Buffering Causes Concurrency Issues XXX";
            this.logUtil.putF(BUFF_MESSAGE, this, this.commonStrings.CONSTRUCTOR);
        } else {
            throw jthrowable(new JException("Buffering is disabled"));
        }
        this.setGameInputProcessor(Processor.getInstance());
        Features features = Features.getInstance();
        if (features.isFeature(GameFeatureFactory.getInstance().CHEATING)) {
            this.isCheating = true;
            this.cheatProcessor = new CheatGameInputProcessor(this);
            this.gameKeyEventHandler.addListener(this.cheatProcessor);
        } else {
            this.isCheating = false;
            this.cheatProcessor = NoPlayerGameInput.getInstance();
        }
        this.realEndGameProcessor = new EndGameProcessor(this);
        this.setEndGameProcessor(Processor.getInstance());
        this.realStartIntermissionProcessor = new StartIntermissionProcessor(this);
        this.startIntermissionProcessor = Processor.getInstance();
        this.setEndGameStatePaintable(new EndGamePaintable(this));
        this.setEndGamePaintable(NullPaintable.getInstance());
        this.setIntermissionPaintable(NullPaintable.getInstance());
        this.getStartIntermissionInterface().setListener(this);
    }
    

    void notifyIntermission(bool enable)
    {
        if (enable) {
            this.startIntermissionProcessor = this.realStartIntermissionProcessor;
        } else {
            this.startIntermissionProcessor = Processor.getInstance();
        }
        if (enable) {
            this.setIntermissionPaintable(this.getStartIntermissionPaintable());
        } else {
            this.setIntermissionPaintable(NullPaintable.getInstance());
        }
    }
    

    void mediaInit()
    {
        ForcedLogUtil.log(this.commonStrings.NOT_IMPLEMENTED, this);
    }
    

    void initConfigurable(AbeClientInformationInterface abeClientInformation)
    {
        ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
        progressCanvas.addNormalPortion(50, "Setting Configurables");
        GameInitializationUtil.getInstance().initGame(abeClientInformation, this, this.gameInitializationInterfaceFactoryInterface);
        GameFeatureFactory gameFeatureFactory = GameFeatureFactory.getInstance();
        ChangedGameFeatureListener changedGameFeatureListener = ChangedGameFeatureListener.getInstance();
        if (changedGameFeatureListener.isChangedFeature(gameFeatureFactory.SOUND)) {
            Features features = Features.getInstance();
            this.logUtil.putF(jstr(new StringMaker().append("Sound Changing To: ").appendboolean(features.isFeature(gameFeatureFactory.SOUND))), this, "initConfigurable");
            this.mediaInit();
            changedGameFeatureListener.remove(gameFeatureFactory.SOUND);
        }
        SensorFeatureFactory sensorFeatureFactory = SensorFeatureFactory.getInstance();
        if (changedGameFeatureListener.isChangedFeature(sensorFeatureFactory.ORIENTATION_SENSORS) || changedGameFeatureListener.isChangedFeature(sensorFeatureFactory.NO_ORIENTATION) || changedGameFeatureListener.isChangedFeature(sensorFeatureFactory.SIMULATED_ORIENTATION_SENSORS)) {
            changedGameFeatureListener.remove(sensorFeatureFactory.NO_ORIENTATION);
            changedGameFeatureListener.remove(sensorFeatureFactory.ORIENTATION_SENSORS);
            changedGameFeatureListener.remove(sensorFeatureFactory.SIMULATED_ORIENTATION_SENSORS);
        }
        ResourceLoadingLevelFactory resourceLoadingLevelFactory = ResourceLoadingLevelFactory.getInstance();
        this.loadResourceLoadingLevel(resourceLoadingLevelFactory.LOAD_GAME);
    }
    

    void initApp(AbeClientInformationInterface abeClientInformation)
    {
        this.initConfigurable(abeClientInformation);
        this.processorInit();
        this.sensorGameUpdateProcessor.process(this.gameLayerManager);
        this.sensorGameUpdateProcessor.sendNotifications(this.gameLayerManager);
        this.initTouch();
    }
    

    void initTouch()
    {
        GameInitializedEvent gameInitializedEvent = GameInitializationUtil.getInstance().EVENT;
        ResourceLoadingLevelFactory resourceLoadingLevelFactory = ResourceLoadingLevelFactory.getInstance();
        gameInitializedEvent.setResourceLoadingLevel(resourceLoadingLevelFactory.LOAD_TOUCH);
        GameInitializedEventHandler.getInstance().fireEvent(gameInitializedEvent);
        this.touchButtonFactory.defaultList();
        this.updateTouch();
        this.postInitTouch();
    }
    

    void updateCurrentTouchInputFactory(BaseTouchInput nextTouchInput)
    {
        if (nextTouchInput !is this.currentTouchInputFactory) {
            this.currentTouchInputFactory = nextTouchInput;
            PreLogUtil.put(jstr(this.currentTouchInputFactory), this, this.gameInputStrings.UDPATE_CURRENT_TOUCH_INPUT_FACTORY);
            this.touchButtonFactory.toggle(this.isPaused(), this.currentTouchInputFactory.getList());
        }
    }
    

    void updateTouch()
    {
        this.gameBehavior.updateTouch(this);
    }
    

    void updateTouch2()
    {
        Features features = Features.getInstance();
        if (features.isFeature(this.touchFeatureFactory.AUTO_HIDE_SHOW_SCREEN_BUTTONS)) {
            if (this.gameLayerManager.getGameInfo().getCurrentLevel() - this.getStartLevel() == 1) {
                this.setTouchPaintableP(NullPaintable.getInstance());
            }
        }
    }
    

    void postInitTouch()
    {
        this.setTouchButtonsPaintable(TouchButtonsPaintableFactory.getInstance(this.gameLayerManager.getForegroundBasicColor()));
        this.updateScreenButtonPaintable();
    }
    

    override void initCommands(CommandListener cmdListener)
    {
        this.removeAllCommands();
        this.addCommands();
        this.setCommandListener(cmdListener);
    }
    

    void addCommands()
    {
        GameCommandsFactory gameCommandsFactory = GameCommandsFactory.getInstance();
        MyCommandsFactory myCommandsFactory = MyCommandsFactory.getInstance();
        if (DebugFactory.getInstance() != NoDebug.getInstance()) {
            this.addCommand(gameCommandsFactory.START_TRACE);
        }
        this.addCommand(gameCommandsFactory.RESTART_COMMAND);
        this.addCommand(myCommandsFactory.PAUSE_COMMAND);
        this.addCommand(gameCommandsFactory.QUIT_COMMAND);
        bool isOverScan = OperatingSystemFactory.getInstance().getOperatingSystemInstance().isOverScan();
        if (J2MEUtil.isHTML()) {
        } else if (SWTUtil.isSWT) {
        } else if (!isOverScan) {
            if (TouchScreenFactory.getInstance().isTouch() && new InGameFeatures().isAny()) {
                this.addCommand(InGameOptionsForm.DISPLAY);
            }
            this.addCommand(gameCommandsFactory.SAVE);
            this.addCommand(gameCommandsFactory.DISPLAY_LOAD_FORM);
        }
    }
    

    void itemStateChanged(Item item)
    {
        try {
            string itemLabel = item.getLabel();
            this.logUtil.putF(jstr(new StringMaker().append(this.commonLabels.ITEM_LABEL).append(itemLabel)), this, "itemStateChanged");
            if ((jcast!(ChoiceGroup)(item) !is null)) {
                GameFeatureUtil gameFeatureUtil = GameFeatureUtil.getInstance();
                if (gameFeatureUtil.isExclusive(itemLabel)) {
                    gameFeatureUtil.updateExclusiveForChoiceGroup(jcast!(ChoiceGroup)(item));
                } else {
                    gameFeatureUtil.updateMultiple(jcast!(ChoiceGroup)(item));
                }
            }
            this.sensorGameUpdateProcessor.process(this.gameLayerManager);
            this.updateTouch();
            this.updateScreenButtonPaintable();
            this.sensorGameUpdateProcessor.sendNotifications(this.gameLayerManager);
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "itemStateChanged", e);
        }
    }
    

    void updateScreenButtonPaintable()
    {
        this.gameBehavior.updateScreenButtonPaintable(this);
    }
    

    void updateScreenButtonPaintable2()
    {
        Features features = Features.getInstance();
        if (features.isFeature(this.touchFeatureFactory.AUTO_HIDE_SHOW_SCREEN_BUTTONS)) {
            this.setTouchPaintableP(this.getTouchButtonsPaintable());
            this.setStartLevel(this.gameLayerManager.getGameInfo().getCurrentLevel());
        } else if (features.isFeature(this.touchFeatureFactory.SHOW_SCREEN_BUTTONS)) {
            this.setTouchPaintableP(this.getTouchButtonsPaintable());
        } else if (features.isFeature(this.touchFeatureFactory.HIDE_SCREEN_BUTTONS)) {
            this.setTouchPaintableP(NullPaintable.getInstance());
        } else {
            this.setTouchPaintableP(NullPaintable.getInstance());
        }
    }
    

    AllBinaryGameLayerManager getLayerManager()
    {
        return this.gameLayerManager;
    }
    

    void setLayerManager(AllBinaryGameLayerManager layerManager)
    {
        this.gameLayerManager = layerManager;
    }
    

    bool isGameOver()
    {
        return this.gameOver;
    }
    

    void setGameOver(bool gameOver)
    {
        this.gameOver = gameOver;
    }
    

    void processGameOver()
    {
        PreLogUtil.put(this.commonStrings.START, this, this.gameStrings.SET_GAME_OVER);
        this.setGameOver(true);
        this.removePauseCommand();
        this.setGameState(this.gameStateFactory.SHOW_END_RESULT_GAME_STATE);
        this.setEndGamePaintable(this.getEndGameStatePaintable());
    }
    

    bool isHighScoreSubmitted()
    {
        return this.highScoreSubmitted;
    }
    

    void setHighScoreSubmitted(bool highScoreSubmitted)
    {
        this.highScoreSubmitted = highScoreSubmitted;
        if (highScoreSubmitted) {
            this.highScoresHelper.setSelectedHighScores(NullHighScoresSingletonFactory.getInstance());
        }
        this.logUtil.putF(jstr(new StringMaker().append("isHighScoreSubmitted: ").appendboolean(highScoreSubmitted)), this, "setHighScoreSubmitted");
    }
    

    GameState getGameState()
    {
        return this.gameState;
    }
    

    void setGameState(GameState gameState)
    {
        this.logUtil.putF(jstr(new StringMaker().append(this.gameStrings.GAME_STATE).append(this.stringUtil.toString(gameState))), this, this.gameStrings.SET_GAME_STATE);
        this.gameState = gameState;
        this.gameStateTimeHelper.setStartTimeTNT();
        this.updateEndGameProcessor();
        this.updateGameKeyEventProcessor();
        this.gameBehavior.setGameState(this);
    }
    

    void updateGameState()
    {
        GameAdState gameAdState = this.gameAdStateFactory.getCurrentInstance();
        gameAdState.processAdState(this.gameState, this.gameLayerManager.getGameInfo().getGameType());
        if (this.gameState !is this.gameStateFactory.PLAYING_GAME_STATE) {
            gameAdState.processPageAdState();
        }
    }
    

    private void updateGameKeyEventProcessor()
    {
        if (this.getGameState() !is this.gameStateFactory.PLAYING_GAME_STATE || this.isCheating) {
        } else {
        }
    }
    

    void removeAllGameKeyInputListenersOnBuild()
    {
        this.removeAllGameKeyInputListeners();
    }
    

    void removeAllGameKeyInputListeners()
    {
        this.gameBehavior.removeAllGameKeyInputListeners(this);
    }
    

    void removeAllGameKeyInputListeners2()
    {
        this.logUtil.putF("Remove PlayerInput Listeners", this, "removeAllGameKeyInputListeners");
        for (int index = this.localPlayerGameInputList.size() - 1; index >= 0; index--) {
            PlayerGameInput playerGameInput = jcast!(PlayerGameInput)(this.localPlayerGameInputList.get(index));
            this.removeKeyInputListener(playerGameInput);
            playerGameInput.removeNonAIInputGameKeyEvents();
        }
    }
    

    void removeKeyInputListener(PlayerGameInput playerGameInput)
    {
        this.gameKeyEventHandler.removeListener(playerGameInput);
    }
    

    void updateEndGameProcessor()
    {
        this.gameBehavior.updateEndGameProcessor(this);
    }
    

    void updateEndGameProcessor2()
    {
        if (this.getGameState() is this.gameStateFactory.SHOW_END_RESULT_GAME_STATE || this.getGameState() is this.gameStateFactory.SHOW_HIGH_SCORE_GAME_STATE) {
            this.setEndGameProcessor(this.realEndGameProcessor);
        } else {
            this.setEndGameProcessor(Processor.getInstance());
        }
    }
    

    void buildGameInit(bool isPortion)
    {
    }
    

    void cleanupGame()
    {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CLEANUP);
        ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
        progressCanvas.addNormalPortion(10, "Cleaning Up");
        this.primaryPlayerQueue.clear();
        this.secondaryPlayerQueue.clear();
        GameLevelDisplayChangeEventListenersFactory.getInstance().clear();
    }
    

    void loadResourceLoadingLevel(ResourceLoadingLevel resourceLoadingLevel)
    {
        GameInitializedEvent gameInitializedEvent = GameInitializationUtil.getInstance().EVENT;
        gameInitializedEvent.setResourceLoadingLevel(resourceLoadingLevel);
        GameInitializedEventHandler.getInstance().fireEvent(gameInitializedEvent);
    }
    

    void loadResources(int level)
    {
        GameInitializedEvent gameInitializedEvent = GameInitializationUtil.getInstance().EVENT;
        gameInitializedEvent.setLevel(level);
        GameInitializedEventHandler.getInstance().fireEvent(gameInitializedEvent);
    }
    

    void updateColor()
    {
    }
    

    void buildGame(int portion)
    {
        this.screenCapture.endRecording();
        this.screenCapture.startRecording();
        ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
        Features features = Features.getInstance();
        progressCanvas.addNormalPortion(portion, "Generic Build");
        this.removeAllGameKeyInputListenersOnBuild();
        this.updateTouch();
        progressCanvas.addNormalPortion(portion, "High Scores");
        this.highScoresFactoryInterface.fetchHighScores(this.gameLayerManager.getGameInfo(), this.highScoresHelper);
        this.setHighScoresPaintable(NullPaintable.getInstance());
        progressCanvas.addNormalPortion(portion, "Finishing.");
        this.getEndGameInfoP().update(this.getLayerManager().getGameInfo(), this);
        this.isSingleKeyRepeatableProcessing = features.isFeature(InputFeatureFactory.getInstance().SINGLE_KEY_REPEAT_PRESS);
        this.setGameOver(false);
        progressCanvas.addNormalPortion(portion, "Finishing..");
        this.updateColor();
        this.getStartIntermissionPaintable().update();
        if (!this.isRunningInAnotherThread()) {
            return;
        }
        progressCanvas.addNormalPortion(portion, "Finishing...");
        if (this.isMainCanvas() || !this.isInitialized()) {
            if (features.isFeature(MainFeatureFactory.getInstance().LOAD_ONDEMAND)) {
                if (this.getCustomCommandListener() !is null) {
                    progressCanvas.end();
                }
            } else {
                progressCanvas.end();
            }
            this.setInitialized(true);
        }
        if (this.getCustomCommandListener() is NullCommandListener.NULL_COMMAND_LISTENER) {
            this.logUtil.putF("Show Game Paintable in DemoCanvas Thread", this, this.BUILD_GAME);
            this.gameCanvasStartListener.showGamePaintable();
        } else {
            this.logUtil.putF("No GameCanvasStartListener", this, this.BUILD_GAME);
        }
        this.colorFillPaintable.setBasicColorP(this.gameLayerManager.getBackgroundBasicColor());
        this.gameBehavior.buildGame(this);
    }
    

    void buildGame2()
    {
        PreLogUtil.put(jstr(new StringMaker().append(this.gameInputStrings.ENABLE_PLAYER_GAME_INPUTS).appendint(this.localPlayerGameInputList.size())), this, this.BUILD_GAME);
        PlayerGameInput playerGameInput;
        for (int index = this.localPlayerGameInputList.size() - 1; index >= 0; index--) {
            playerGameInput = jcast!(PlayerGameInput)(this.localPlayerGameInputList.get(index));
            PreLogUtil.put(jstr(new StringMaker().append(this.gameInputStrings.ENABLE_PLAYER_GAME_INPUT).append(jstr(playerGameInput))), this, this.BUILD_GAME);
            playerGameInput.removeNonAIInputGameKeyEvents();
            this.addKeyInputListener(playerGameInput);
        }
    }
    

    void addKeyInputListener(PlayerGameInput playerGameInput)
    {
        GameKeyEventHandler.getInstance().addListenerForPlayer(playerGameInput, playerGameInput.getPlayerInputId());
    }
    

    void setGameCanvasStartListener(DemoPaintableInterface gameCanvasStartListener)
    {
        this.gameCanvasStartListener = gameCanvasStartListener;
    }
    

    void loadState()
    {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.LOAD);
        ABHashtable hashtable = this.getLoadStateHashtable();
        if (hashtable !is null && hashtable.size() > 0) {
            string levelAsString = jstringOf(hashtable.get(GameInfo.LEVEL_NAME));
            int level = Integer.valueOf(levelAsString).intValue();
            GameInfo gameInfo = this.gameLayerManager.getGameInfo();
            gameInfo.setCurrentLevel(level);
        }
    }
    

    ABHashtable getLoadStateHashtable()
    {
        this.logUtil.putF(jstr(new StringMaker().append(this.commonLabels.START_LABEL).append(this.stringUtil.toString(this.hashtable))), this, "getLoadStateHashtable");
        return this.hashtable;
    }
    

    void setLoadStateHashtable(ABHashtable hashtable)
    {
        this.logUtil.putF(jstr(new StringMaker().append(this.commonLabels.START_LABEL).append(this.stringUtil.toString(hashtable))), this, "setLoadStateHashtable");
        this.hashtable = hashtable;
    }
    

    ABHashtable getCurrentStateHashtable()
    {
        ABHashtable hashtable = this.stdUtil.createHashtable();
        int level = this.gameLayerManager.getGameInfo().getCurrentLevel();
        hashtable.put(jstr(GameInfo.LEVEL_NAME), Integer.toString(level));
        this.logUtil.putF(jstr(new StringMaker().append("End: ").append(this.stringUtil.toString(hashtable))), this, "getCurrentStateHashtable");
        return hashtable;
    }
    

    void paintGameOver(Graphics graphics)
    {
        ForcedLogUtil.log(this.commonStrings.NOT_IMPLEMENTED, this);
    }
    

    override void draw(Graphics graphics)
    {
        this.colorFillPaintable.paint(graphics);
        this.basicSetColorUtil.setBasicColorP(graphics, this.gameLayerManager.getForegroundBasicColor());
        this.gameSpecificPaintable.paint(graphics);
    }
    

    void clear(Graphics graphics)
    {
        this.colorFillPaintable.paint(graphics);
    }
    

    override void paint(Graphics graphics)
    {
        this.myFontProcessor.process(graphics);
        this.baseGameStatistics.nextRefresh();
        this.draw(graphics);
        this.menuPaintable.paint(graphics);
        this.progressPaintable.paint(graphics);
    }
    

    void paintThreed(Graphics graphics)
    {
    }
    

    void processEndLevelIntermissionGameState()
    {
    }
    

    void nonBotPaint(Graphics graphics)
    {
        this.endGamePaintable.paint(graphics);
        this.intermissionPaintable.paint(graphics);
        this.paintIntermission(graphics);
        this.touchPaintable.paint(graphics);
    }
    

    void paintIntermission(Graphics graphics)
    {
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
        this.inputProcessor.keyPressedByDevice(keyCode, deviceId);
    }
    

    override void keyRepeatedByDevice(int keyCode, int deviceId)
    {
        if (this.isSingleKeyRepeatableProcessing) {
            this.inputProcessor.keyPressedByDevice(keyCode, deviceId);
        }
    }
    

    override void keyReleasedByDevice(int keyCode, int deviceId)
    {
        this.inputProcessor.keyReleasedByDevice(this, keyCode, deviceId);
    }
    

    void handleRawKey(int keyCode, int deviceId, bool repeated)
    {
    }
    

    int endProgress(bool isProgress)
    {
        int portion = 30;
        if (isProgress && this.isMainCanvas()) {
            MyCommandsFactory myCommandsFactory = MyCommandsFactory.getInstance();
            ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
            progressCanvas.start();
            this.getCustomCommandListener().commandAction(myCommandsFactory.SET_DISPLAYABLE, progressCanvas);
            portion = 4;
        }
        return portion;
    }
    

    void processPlayingGame()
    {
        this.cheatProcessor.update();
        this.sensorGameUpdateProcessor.getInputSensor().update();
        this.gameInputProcessor.process();
        this.gameLayerManager.process();
        this.startIntermissionProcessor.process();
    }
    

    void threadInit()
    {
    }
    

    void processGame()
    {
        super.process();
        if (AllBinaryMediaManager.update()) {
            if (!this.primaryPlayerQueue.process()) {
                this.secondaryPlayerQueue.process();
            }
        }
        this.mainStateProcessor.process();
        this.menuInputProcessor.processInputList();
        this.endGameProcessor.process();
        this.baseGameStatistics.nextFrame();
    }
    

    void notifyDonePainting()
    {
        {
            this.threadObjectUtil.notifyObject(this);
        }
    }
    

    void shouldWait()
    {
        Features features = Features.getInstance();
        if (AndroidUtil.isAndroid()) {
        } else if (features.isFeature(this.openGLFeatureFactory.OPENGL_2D)) {
        } else {
            if (features.isDefault(this.openGLFeatureFactory.OPENGL)) {
                OpenGLImageSpecificFactory openGLImageSpecificFactory = OpenGLImageSpecificFactory.getInstance();
                while (openGLImageSpecificFactory.updating) {
                    Thread.sleep(this.YIELD_SLEEP);
                }
            }
        }
    }
    

    override void run()
    {
        try {
            this.logUtil.putF(this.commonStrings.START_RUNNABLE, this, this.commonStrings.RUN);
            ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
            progressCanvas.addNormalPortion(50, "Game Thread");
            this.setCurrentThread();
            this.setRunning(true);
            if (this.getCustomCommandListener() is NullCommandListener.NULL_COMMAND_LISTENER) {
                Thread.sleep(this.YIELD_SLEEP);
            }
            this.shouldWait();
            this.threadInit();
            if (this.getCustomCommandListener() is NullCommandListener.NULL_COMMAND_LISTENER) {
                Thread.sleep(this.YIELD_SLEEP);
            }
            this.open();
            GameAdState gameAdState = this.gameAdStateFactory.getCurrentInstance();
            gameAdState.init_();
            gameAdState.setGameIsReady(true);
            this.gameBehavior.run(this);
            this.logUtil.putF(this.commonStrings.END_RUNNABLE, this, this.commonStrings.RUN);
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.RUN, e);
        }
    }
    

    void run2()
    {
        Features features = Features.getInstance();
        if (features.isDefault(this.openGLFeatureFactory.OPENGL_AS_GAME_THREAD) || J2MEUtil.isHTML()) {
            if (features.isDefault(this.openGLFeatureFactory.OPENGL_AS_GAME_THREAD)) {
                this.logUtil.putF(this.openGLFeatureFactory.OPENGL_AS_GAME_THREAD.getName(), this, this.commonStrings.RUN);
            }
            if (J2MEUtil.isHTML()) {
                this.logUtil.putF(GraphicsStrings.getInstance().HTML, this, this.commonStrings.RUN);
            }
            CurrentDisplayableFactory currentDisplayableFactory = CurrentDisplayableFactory.getInstance();
            currentDisplayableFactory.setRunnable(this.gameRunnable);
            currentDisplayableFactory.setDisplayable(this);
            OpenGLThreadUtil.getInstance().onResume();
        } else if (features.isDefault(this.openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS)) {
            this.logUtil.putF(this.openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS.getName(), this, this.commonStrings.RUN);
            OpenGLThreadUtil.getInstance().onResume();
            while (this.isRunning()) {
                this.run3();
            }
            this.end();
        } else {
            this.logUtil.putF("this thread", this, this.commonStrings.RUN);
            while (this.isRunning()) {
                this.run3();
            }
            this.end();
        }
    }
    

    void run3()
    {
        this.loopTimeHelper.setStartTime(this.gameTickTimeDelayHelper.setStartTime());
        this.gameTickDisplayInfoSingleton.update();
        this.processGame();
        this.processLoopSleep();
    }
    

    override void setRunning(bool running)
    {
        super.setRunning(running);
        try {
            Features features = Features.getInstance();
            if (running) {
            } else {
                if (features.isDefault(this.openGLFeatureFactory.OPENGL) || SWTUtil.isSWT) {
                    if (this.gameLayerManager.getGameInfo().getGameType() !is this.gameTypeFactory.BOT) {
                        CurrentDisplayableFactory currentDisplayableFactory = CurrentDisplayableFactory.getInstance();
                        currentDisplayableFactory.clearRunnable();
                    }
                    this.end();
                }
            }
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.SET_RUNNING, e);
        }
    }
    

    void end()
    {
        this.screenCapture.endRecording();
        this.baseGameStatistics.add(jstr(new StringMaker().append(jstr(this.baseGameStatistics)).append(CommonSeps.getInstance().NEW_LINE)));
        this.baseGameStatistics.init_();
        this.gameKeyEventHandler.removeListener(this.cheatProcessor);
        this.close();
        this.removeAllGameKeyInputListeners();
        this.endGameThread();
    }
    

    void endGameThread()
    {
        DisplayChangeEventHandler.getInstance().removeListener(this);
        GameLevelDisplayChangeEventListenersFactory.getInstance().clear();
        GameAdState gameAdState = this.gameAdStateFactory.getCurrentInstance();
        gameAdState.notPlayingAdState();
    }
    

    HighScore createHighScore(long score)
    {
        GameInfo gameInfo = this.gameLayerManager.getGameInfo();
        return new HighScore(0, "NONE", new GameInfo(gameInfo.getGameType(), gameInfo.getGameMode(), PlayerTypesFactory.getInstance().PLAYER_TYPE_ONE, 0, 0), score);
    }
    

    void setHighScore(AbeClientInformationInterface abeClientInformation, string name, long score, bool autoSubmit, bool isLast)
    {
        this.gameBehavior.setHighScore(abeClientInformation, this, name, score, autoSubmit, isLast);
    }
    

    void setHighScore2(AbeClientInformationInterface abeClientInformation, string name, long score, bool autoSubmit, bool isLast)
    {
        HighScore highScore = this.createHighScore(score);
        HighScoreTextBox textBox = new HighScoreTextBox(this.highScoresFactoryInterface, this.highScoresHelper, abeClientInformation, this.gameLayerManager.getGameInfo(), this.getCustomCommandListener(), name, highScore, this.gameLayerManager.getBackgroundBasicColor(), this.gameLayerManager.getForegroundBasicColor());
        if (isLast) {
            this.getCustomCommandListener().commandAction(GameCommandsFactory.getInstance().SET_MENU_DISPLAYABLE, textBox);
        }
        if (autoSubmit) {
            SecondaryThreadPool.getInstance().runTask(new SaveHighScoreRunnable(isLast, textBox));
        }
    }
    

    TimeDelayHelper getGameStateTimeHelper()
    {
        return this.gameStateTimeHelper;
    }
    

    void setInitialized(bool initialized)
    {
        this.initialized = initialized;
    }
    

    bool isInitialized()
    {
        return this.initialized;
    }
    

    int getSourceId()
    {
        return AllBinaryGameCanvas.id;
    }
    

    void setProgressPaintable(PaintableInterface paintable)
    {
        this.progressPaintable = paintable;
    }
    

    IntermissionInterface getStartIntermissionInterface()
    {
        return this.startIntermissionInterface;
    }
    

    IntermissionInterface getEndLevelIntermissionInterface()
    {
        return this.endLevelIntermissionInterface;
    }
    

    void setTouchPaintableP(Paintable paintable)
    {
        this.touchPaintable = paintable;
    }
    

    Paintable getTouchPaintableP()
    {
        return this.touchPaintable;
    }
    

    void setEndGamePaintable(Paintable endGamePaintable)
    {
        this.endGamePaintable = endGamePaintable;
    }
    

    Paintable getEndGamePaintable()
    {
        return this.endGamePaintable;
    }
    

    void setIntermissionPaintable(Paintable intermissionPaintable)
    {
        this.intermissionPaintable = intermissionPaintable;
    }
    

    Paintable getIntermissionPaintable()
    {
        return this.intermissionPaintable;
    }
    

    EndGameInfo getEndGameInfoP()
    {
        return this.endGameInfo;
    }
    

    void setHighScoresPaintable(Paintable highScoresPaintable)
    {
        this.highScoresPaintable = highScoresPaintable;
    }
    

    Paintable getHighScoresPaintable()
    {
        return this.highScoresPaintable;
    }
    

    HighScoresPaintable getRealHighScoresPaintable()
    {
        return this.realHighScoresPaintable;
    }
    

    void clearPlayerGameInputList()
    {
        PlayerGameInput playerGameInput;
        for (int index = this.localPlayerGameInputList.size() - 1; index >= 0; index--) {
            playerGameInput = jcast!(PlayerGameInput)(this.localPlayerGameInputList.get(index));
            this.gameKeyEventHandler.removeListener(playerGameInput);
        }
        this.localPlayerGameInputList.clear();
    }
    

    void addPlayerGameInput(PlayerGameInput playerGameInput)
    {
        this.localPlayerGameInputList.add(playerGameInput);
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
    

    int getStartLevel()
    {
        return this.startLevel;
    }
    

    void setStartLevel(int startLevel)
    {
        this.startLevel = startLevel;
    }
    

    void setTouchButtonsPaintable(Paintable touchButtonsPaintable)
    {
        this.touchButtonsPaintable = touchButtonsPaintable;
    }
    

    Paintable getTouchButtonsPaintable()
    {
        return this.touchButtonsPaintable;
    }
    

    void setGameInputProcessor(Processor gameInputProcessor)
    {
        this.gameInputProcessor = gameInputProcessor;
    }
    

    Processor getGameInputProcessor()
    {
        return this.gameInputProcessor;
    }
    

    void setEndGameProcessor(Processor endGameProcessor)
    {
        this.endGameProcessor = endGameProcessor;
    }
    

    Processor getEndGameProcessor()
    {
        return this.endGameProcessor;
    }
    

    void setEndGameStatePaintable(Paintable endGameStatePaintable)
    {
        this.endGameStatePaintable = endGameStatePaintable;
    }
    

    Paintable getEndGameStatePaintable()
    {
        return this.endGameStatePaintable;
    }
    

    void setNonBotPaintableP(Paintable nonBotPaintable)
    {
        this.nonBotPaintable = nonBotPaintable;
    }
    

    Paintable getNonBotPaintableP()
    {
        return this.nonBotPaintable;
    }
    

    void setStartIntermissionPaintable(InitUpdatePaintable startIntermissionPaintable)
    {
        this.startIntermissionPaintable = startIntermissionPaintable;
    }
    

    InitUpdatePaintable getStartIntermissionPaintable()
    {
        return this.startIntermissionPaintable;
    }
    

    void setMainStateProcessor(Processor mainStateProcessor)
    {
        this.mainStateProcessor = mainStateProcessor;
    }
    

    Processor getMainStateProcessor()
    {
        return this.mainStateProcessor;
    }
    

    void setProcessGameProcessor(Processor processGameProcessor)
    {
        this.processGameProcessor = processGameProcessor;
    }
    

    Processor getProcessGameProcessor()
    {
        return this.processGameProcessor;
    }
    

    void setOpenMenuPaintable(Paintable openMenuPaintable)
    {
        this.openMenuPaintable = openMenuPaintable;
    }
    

    Paintable getOpenMenuPaintable()
    {
        return this.openMenuPaintable;
    }
    

    void setPopupMenuInputProcessor(BasicMenuInputProcessor popupMenuInputProcessor)
    {
        this.popupMenuInputProcessor = popupMenuInputProcessor;
    }
    

    BasicMenuInputProcessor getPopupMenuInputProcessor()
    {
        return this.popupMenuInputProcessor;
    }
    

    SensorGameUpdateProcessor getSensorGameUpdateProcessor()
    {
        return this.sensorGameUpdateProcessor;
    }
    

    InputProcessor getRawGameInputProcessor()
    {
        return this.rawGameInputProcessor;
    }
    

    InputProcessor getRawInputProcessor()
    {
        return this.rawInputProcessor;
    }
    

    void setInputProcessor(InputProcessor inputProcessor)
    {
        this.inputProcessor = inputProcessor;
    }
    

    InputProcessor getInputProcessor()
    {
        return this.inputProcessor;
    }
    

    void setMenuPaintable(Paintable menuPaintable)
    {
        this.menuPaintable = menuPaintable;
    }
    

    Paintable getMenuPaintable()
    {
        return this.menuPaintable;
    }
    

    private void setFormPaintable(Paintable formPaintable)
    {
        this.formPaintable = formPaintable;
    }
    

    Paintable getFormPaintable()
    {
        return this.formPaintable;
    }
    

    void setGameSpecificPaintableP(Paintable gameSpecificPaintable)
    {
        this.gameSpecificPaintable = gameSpecificPaintable;
    }
    

    Paintable getGameSpecificPaintableP()
    {
        return this.gameSpecificPaintable;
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
    

    override int getType()
    {
        return AllBinaryGameCanvas.TYPE;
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

