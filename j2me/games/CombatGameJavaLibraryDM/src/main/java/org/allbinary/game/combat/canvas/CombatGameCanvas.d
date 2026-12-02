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
module org_allbinary_game_combat_canvas_CombatGameCanvas;

import jall;
static import javax_microedition_lcdui_CommandListener;
static import org_allbinary_game_combat_destroy_DestroyedLayerProcessor;
static import org_allbinary_game_combat_destroy_event_DestroyEventCircularStaticPool;
static import org_allbinary_game_combat_destroy_event_DestroyedEventHandler;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_game_configuration_feature_GameFeatureFactory;
static import org_allbinary_game_displayable_canvas_AllBinaryGameCanvas;
static import org_allbinary_game_init_BasicBuildGameInitializerFactory;
static import org_allbinary_game_layer_AllBinaryGameLayerManager;
static import org_allbinary_game_layer_drop_DropLayerProcessor;
static import org_allbinary_game_layer_identification_GroupLayerManagerListener;
static import org_allbinary_game_score_HighScoresFactoryInterface;
static import org_allbinary_graphics_canvas_transition_progress_ProgressCanvasFactory;
static import org_allbinary_layer_BasicLayerProcessor;
static import org_allbinary_logic_system_security_licensing_AbeClientInformationInterface;

class CombatGameCanvas : org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas
{
    alias CommandListener = javax_microedition_lcdui_CommandListener.CommandListener;
    alias DestroyedLayerProcessor = org_allbinary_game_combat_destroy_DestroyedLayerProcessor.DestroyedLayerProcessor;
    alias DestroyEventCircularStaticPool = org_allbinary_game_combat_destroy_event_DestroyEventCircularStaticPool.DestroyEventCircularStaticPool;
    alias DestroyedEventHandler = org_allbinary_game_combat_destroy_event_DestroyedEventHandler.DestroyedEventHandler;
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias GameFeatureFactory = org_allbinary_game_configuration_feature_GameFeatureFactory.GameFeatureFactory;
    alias AllBinaryGameCanvas = org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas;
    alias BasicBuildGameInitializerFactory = org_allbinary_game_init_BasicBuildGameInitializerFactory.BasicBuildGameInitializerFactory;
    alias AllBinaryGameLayerManager = org_allbinary_game_layer_AllBinaryGameLayerManager.AllBinaryGameLayerManager;
    alias DropLayerProcessor = org_allbinary_game_layer_drop_DropLayerProcessor.DropLayerProcessor;
    alias GroupLayerManagerListener = org_allbinary_game_layer_identification_GroupLayerManagerListener.GroupLayerManagerListener;
    alias HighScoresFactoryInterface = org_allbinary_game_score_HighScoresFactoryInterface.HighScoresFactoryInterface;
    alias ProgressCanvasFactory = org_allbinary_graphics_canvas_transition_progress_ProgressCanvasFactory.ProgressCanvasFactory;
    alias BasicLayerProcessor = org_allbinary_layer_BasicLayerProcessor.BasicLayerProcessor;
    alias AbeClientInformationInterface = org_allbinary_logic_system_security_licensing_AbeClientInformationInterface.AbeClientInformationInterface;
    private static __gshared BasicLayerProcessor[] jcell_basicLayerProcessor;
    static ref BasicLayerProcessor[] basicLayerProcessor() { jclinit(); return jcell_basicLayerProcessor; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_basicLayerProcessor = new BasicLayerProcessor[](0);
}
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas, "initApp") && __traits(getOverloads, org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas, "initApp").length > 0) alias initApp = org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas.initApp;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas, "processPlayingGame") && __traits(getOverloads, org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas, "processPlayingGame").length > 0) alias processPlayingGame = org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas.processPlayingGame;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas, "cleanupGame") && __traits(getOverloads, org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas, "cleanupGame").length > 0) alias cleanupGame = org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas.cleanupGame;
    

    this(CommandListener cmdListener, AllBinaryGameLayerManager gameLayerManager, HighScoresFactoryInterface highScoresFactoryInterface, BasicBuildGameInitializerFactory gameInitializationInterfaceFactoryInterface, bool buffered)
    {
        super(cmdListener, gameLayerManager, highScoresFactoryInterface, gameInitializationInterfaceFactoryInterface, buffered);
    }
    

    private void CombatGameCanvas_init()
    {
        DestroyEventCircularStaticPool.getInstance().init_(this);
        ProgressCanvasFactory.getInstance().addNormalPortion(50, "Destroy Events");
    }
    

    override void initApp(AbeClientInformationInterface abeClientInformation)
    {
        this.CombatGameCanvas_init();
        super.initApp(abeClientInformation);
    }
    

    void initConfigurablePortion(int portion)
    {
        DestroyedLayerProcessor.init_();
        ProgressCanvasFactory.getInstance().addNormalPortion(portion, "Basic Processors");
        Features features = Features.getInstance();
        GameFeatureFactory gameFeatureFactory = GameFeatureFactory.getInstance();
        if (features.isFeature(gameFeatureFactory.DROPPED_ITEMS) && features.isFeature(gameFeatureFactory.DROPPED_ITEMS_FROM_DEATH)) {
            CombatGameCanvas.basicLayerProcessor = new BasicLayerProcessor[](2);
            CombatGameCanvas.basicLayerProcessor[0] = DestroyedLayerProcessor.getInstance();
            CombatGameCanvas.basicLayerProcessor[1] = DropLayerProcessor.getInstance();
        } else {
            CombatGameCanvas.basicLayerProcessor = new BasicLayerProcessor[](1);
            CombatGameCanvas.basicLayerProcessor[0] = DestroyedLayerProcessor.getInstance();
        }
    }
    

    override void processPlayingGame()
    {
        super.processPlayingGame();
        for (int index = cast(int) CombatGameCanvas.basicLayerProcessor.length; --index >= 0; ) {
            CombatGameCanvas.basicLayerProcessor[index].process(this.gameLayerManager);
        }
    }
    

    override void cleanupGame()
    {
        super.cleanupGame();
        for (int index = cast(int) CombatGameCanvas.basicLayerProcessor.length; --index >= 0; ) {
            CombatGameCanvas.basicLayerProcessor[index].getList().clear();
        }
        GroupLayerManagerListener.getInstance().clear();
        GroupLayerManagerListener.getInstance().log();
        DestroyedEventHandler.getInstance().removeAllListeners();
        this.cleanupManager();
    }
    

    void cleanupManager()
    {
        this.gameLayerManager.cleanup();
    }
}

