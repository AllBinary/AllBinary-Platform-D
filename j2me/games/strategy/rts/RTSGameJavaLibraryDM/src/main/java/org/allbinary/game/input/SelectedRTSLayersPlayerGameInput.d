/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
module org_allbinary_game_input_SelectedRTSLayersPlayerGameInput;

import jall;
static import javax_microedition_lcdui_Canvas;
static import org_allbinary_game_layer_RTSGameStrings;
static import org_allbinary_game_layer_RTSLayer;
static import org_allbinary_game_layer_RTSLayerInfoPaintable;
static import org_allbinary_game_layer_RTSPlayerLayerInterface;
static import org_allbinary_game_layer_capital_Capital;
static import org_allbinary_media_audio_DowngradeSound;
static import org_allbinary_media_audio_UpgradeSound;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_util_BasicArrayListUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_java_bool_BooleanFactory;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_game_configuration_feature_InputFeatureFactory;
static import org_allbinary_game_input_event_GameKeyEvent;
static import org_allbinary_game_layer_AllBinaryGameLayerManager;
static import org_allbinary_game_layer_hud_event_GameNotificationEvent;
static import org_allbinary_game_layer_hud_event_GameNotificationEventHandler;
static import org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_logic_util_visitor_Visitor;
static import org_allbinary_logic_math_SmallIntegerSingletonFactory;
static import org_allbinary_media_audio_ErrorSound;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;
static import org_allbinary_media_graphics_geography_map_GeographicMapCompositeInterface;
static import org_allbinary_game_input_PlayerGameInput;
static import org_allbinary_game_input_GameInputProcessor;
static import org_allbinary_game_input_InputFactory;
static import org_allbinary_game_input_SelectRTSLayerVisitorFactoryInterface;
static import org_allbinary_game_input_RTSPlayerGameInput;
static import org_allbinary_game_input_SelectedRTSLayersPlayerUpgradeGameInputProcessor;
static import org_allbinary_game_input_SelectedRTSLayersPlayerDowngradeGameInputProcessor;
static import org_allbinary_game_input_GameInputProcessorUtil;

class SelectedRTSLayersPlayerGameInput : org_allbinary_game_input_PlayerGameInput.PlayerGameInput
{
    alias Canvas = javax_microedition_lcdui_Canvas.Canvas;
    alias RTSGameStrings = org_allbinary_game_layer_RTSGameStrings.RTSGameStrings;
    alias RTSLayer = org_allbinary_game_layer_RTSLayer.RTSLayer;
    alias RTSLayerInfoPaintable = org_allbinary_game_layer_RTSLayerInfoPaintable.RTSLayerInfoPaintable;
    alias RTSPlayerLayerInterface = org_allbinary_game_layer_RTSPlayerLayerInterface.RTSPlayerLayerInterface;
    alias Capital = org_allbinary_game_layer_capital_Capital.Capital;
    alias DowngradeSound = org_allbinary_media_audio_DowngradeSound.DowngradeSound;
    alias UpgradeSound = org_allbinary_media_audio_UpgradeSound.UpgradeSound;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias BasicArrayListUtil = org_allbinary_util_BasicArrayListUtil.BasicArrayListUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias BooleanFactory = org_allbinary_logic_java_bool_BooleanFactory.BooleanFactory;
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias InputFeatureFactory = org_allbinary_game_configuration_feature_InputFeatureFactory.InputFeatureFactory;
    alias GameKeyEvent = org_allbinary_game_input_event_GameKeyEvent.GameKeyEvent;
    alias AllBinaryGameLayerManager = org_allbinary_game_layer_AllBinaryGameLayerManager.AllBinaryGameLayerManager;
    alias GameNotificationEvent = org_allbinary_game_layer_hud_event_GameNotificationEvent.GameNotificationEvent;
    alias GameNotificationEventHandler = org_allbinary_game_layer_hud_event_GameNotificationEventHandler.GameNotificationEventHandler;
    alias CollidableDestroyableDamageableLayer = org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias Visitor = org_allbinary_logic_util_visitor_Visitor.Visitor;
    alias SmallIntegerSingletonFactory = org_allbinary_logic_math_SmallIntegerSingletonFactory.SmallIntegerSingletonFactory;
    alias ErrorSound = org_allbinary_media_audio_ErrorSound.ErrorSound;
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    alias GeographicMapCompositeInterface = org_allbinary_media_graphics_geography_map_GeographicMapCompositeInterface.GeographicMapCompositeInterface;
    alias PlayerGameInput = org_allbinary_game_input_PlayerGameInput.PlayerGameInput;
    alias GameInputProcessor = org_allbinary_game_input_GameInputProcessor.GameInputProcessor;
    alias InputFactory = org_allbinary_game_input_InputFactory.InputFactory;
    alias SelectRTSLayerVisitorFactoryInterface = org_allbinary_game_input_SelectRTSLayerVisitorFactoryInterface.SelectRTSLayerVisitorFactoryInterface;
    alias RTSPlayerGameInput = org_allbinary_game_input_RTSPlayerGameInput.RTSPlayerGameInput;
    alias SelectedRTSLayersPlayerUpgradeGameInputProcessor = org_allbinary_game_input_SelectedRTSLayersPlayerUpgradeGameInputProcessor.SelectedRTSLayersPlayerUpgradeGameInputProcessor;
    alias SelectedRTSLayersPlayerDowngradeGameInputProcessor = org_allbinary_game_input_SelectedRTSLayersPlayerDowngradeGameInputProcessor.SelectedRTSLayersPlayerDowngradeGameInputProcessor;
    alias GameInputProcessorUtil = org_allbinary_game_input_GameInputProcessorUtil.GameInputProcessorUtil;
    GameInputProcessor[] inputProcessorArray;
    private BasicArrayList list;
    bool isSingleKeyProcessing;
    private BasicArrayList selectedRTSLayersList;
    private BasicArrayList preSelectedRTSLayersList;
    private BasicArrayList paintSelectedRTSLayersList;
    private RTSPlayerLayerInterface rtsPlayerLayerInterface;
    private Visitor selectRTSLayerVisitorInterface;
    private GameNotificationEvent upgradeGameNotificationEvent;
    private GameNotificationEvent noMoneyGameNotificationEvent;
    private GameNotificationEvent downgradeGameNotificationEvent;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_SelectedRTSLayersPlayerGameInput()
{
    this.inputProcessorArray = new GameInputProcessor[](InputFactory.getInstance().MAX);
    this.isSingleKeyProcessing = Features.getInstance().isFeature(InputFeatureFactory.getInstance().SINGLE_KEY_REPEAT_PRESS) || Features.getInstance().isFeature(InputFeatureFactory.getInstance().SINGLE_KEY_PRESS);
    this.selectedRTSLayersList = new BasicArrayListD();
    this.preSelectedRTSLayersList = new BasicArrayListD();
    this.paintSelectedRTSLayersList = BasicArrayListUtil.getInstance().getImmutableInstance();
}
    

    this(RTSLayerInfoPaintable towerInfoPaintable, RTSPlayerLayerInterface rtsPlayerLayerInterface, BasicArrayList list, int playerInputId, SelectRTSLayerVisitorFactoryInterface selectRTSLayerVisitorFactoryInterface)
    {
        super(list, new BasicArrayListD(), playerInputId);
        this.jfields_SelectedRTSLayersPlayerGameInput();
        this.initInputProcessors();
        this.rtsPlayerLayerInterface = rtsPlayerLayerInterface;
        this.list = list;
        this.selectRTSLayerVisitorInterface = selectRTSLayerVisitorFactoryInterface.create(this);
        SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
        BasicColorFactory basicColorFactory = BasicColorFactory.getInstance();
        this.upgradeGameNotificationEvent = new GameNotificationEvent(this, RTSGameStrings.getInstance().UPGRADE, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE);
        this.noMoneyGameNotificationEvent = new GameNotificationEvent(this, RTSGameStrings.getInstance().NO_MONEY, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE);
        this.downgradeGameNotificationEvent = new GameNotificationEvent(this, RTSGameStrings.getInstance().DOWNGRADE, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE);
    }
    

    void setAllBinaryGameLayerManager(AllBinaryGameLayerManager allBinaryGameLayerManager)
    {
        GeographicMapCompositeInterface geographicMapCompositeInterface = jcast!(GeographicMapCompositeInterface)(allBinaryGameLayerManager);
        BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        this.upgradeGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.noMoneyGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.downgradeGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
    }
    

    bool isSelected(RTSLayer rtsLayer)
    {
        if (this.selectedRTSLayersList.contains(rtsLayer)) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    void upgrade()
    {
        bool anyChanged = false;
        for (int index = this.selectedRTSLayersList.size() - 1; index >= 0; index--) {
            RTSLayer rtsLayer = jcast!(RTSLayer)(this.selectedRTSLayersList.get(index));
            if (rtsLayer.isUpgradeable()) {
                Capital capital = this.rtsPlayerLayerInterface.getCapital();
                int upgradeCost = rtsLayer.getUpgradeCost();
                if (upgradeCost <= capital.getTotalMoney()) {
                    anyChanged = true;
                    this.rtsPlayerLayerInterface.add(UpgradeSound.getInstance());
                    rtsLayer.upgrade();
                    capital.removeMoney(upgradeCost);
                    if (!this.rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                        GameNotificationEventHandler.getInstance().fireEvent(this.upgradeGameNotificationEvent);
                    }
                } else {
                    this.rtsPlayerLayerInterface.add(ErrorSound.getInstance());
                    if (!this.rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                        GameNotificationEventHandler.getInstance().fireEvent(this.noMoneyGameNotificationEvent);
                    }
                }
            }
        }
        if (anyChanged) {
            RTSPlayerGameInput rtsPlayerGameInput = (jcast!(RTSPlayerGameInput)(this.rtsPlayerLayerInterface.getPlayerGameInput()));
            rtsPlayerGameInput.updatePaintable();
        }
    }
    

    void downgrade()
    {
        bool anyChanged = false;
        for (int index = this.selectedRTSLayersList.size(); --index >= 0; ) {
            RTSLayer rtsLayer = jcast!(RTSLayer)(this.selectedRTSLayersList.get(index));
            if (rtsLayer.isDowngradeable()) {
                anyChanged = true;
                this.rtsPlayerLayerInterface.add(DowngradeSound.getInstance());
                int downgradeCost = rtsLayer.getDowngradeCost();
                rtsLayer.downgrade();
                Capital capital = this.rtsPlayerLayerInterface.getCapital();
                capital.addMoney(downgradeCost);
                if (!this.rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                    GameNotificationEventHandler.getInstance().fireEvent(this.downgradeGameNotificationEvent);
                }
            }
        }
        if (anyChanged) {
            RTSPlayerGameInput rtsPlayerGameInput = (jcast!(RTSPlayerGameInput)(this.rtsPlayerLayerInterface.getPlayerGameInput()));
            rtsPlayerGameInput.updatePaintable();
        }
    }
    

    void initInputProcessors()
    {
        this.inputProcessorArray[Canvas.KEY_NUM1] = new SelectedRTSLayersPlayerUpgradeGameInputProcessor(this);
        this.inputProcessorArray[Canvas.KEY_NUM3] = new SelectedRTSLayersPlayerDowngradeGameInputProcessor(this);
        GameInputProcessorUtil.init_(this.inputProcessorArray);
    }
    

    void processInputKey(int key)
    {
        if (this.selectedRTSLayersList !is null) {
            this.inputProcessorArray[key].processEvent(AllBinaryGameLayerManager.getNullInstance(), GameKeyEvent.NONE);
        }
    }
    

    void processInput(AllBinaryLayerManager layerManager)
    {
        try {
            int size = this.list.size();
            int key = 0;
            for (int index = 0; index < size; index++) {
                GameKeyEvent gameKeyEvent = jcast!(GameKeyEvent)(this.list.get(index));
                key = gameKeyEvent.getKey();
                this.processInputKey(key);
            }
            if (this.isSingleKeyProcessing) {
                this.clear();
            } else {
                this.update();
            }
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.gameInputStrings.PROCESS_INPUT, e);
        }
    }
    

    BasicArrayList getSelectedBasicArrayList()
    {
        return this.selectedRTSLayersList;
    }
    

    void addSelectedRTSLayer(RTSLayer selectedLayer)
    {
        this.paintSelectedRTSLayersList = BasicArrayListUtil.getInstance().getImmutableInstance();
        if (selectedLayer is CollidableDestroyableDamageableLayer.getNullInstance()) {
            this.deselectAll();
            this.selectedRTSLayersList.clear();
        } else {
            if (!this.selectedRTSLayersList.contains(selectedLayer)) {
                this.selectedRTSLayersList.add(selectedLayer);
            }
        }
        this.paintSelectedRTSLayersList = this.selectedRTSLayersList;
    }
    

    void setSelectedRTSLayer(CollidableDestroyableDamageableLayer selectedLayer)
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append("Selected Layer: ");
        if (selectedLayer !is null) {
            stringBuffer.append(selectedLayer.getName());
        }
        this.logUtil.putF(jstr(stringBuffer), this, "setSelectedRTSLayer");
        this.paintSelectedRTSLayersList = BasicArrayListUtil.getInstance().getImmutableInstance();
        this.selectRTSLayerVisitorInterface.visit(selectedLayer);
        this.deselectAll();
        if (this.selectedRTSLayersList.size() > 0) {
            this.getPreSelectedRTSLayersList().clear();
            BasicArrayList tempList = this.getPreSelectedRTSLayersList();
            this.preSelectedRTSLayersList = this.selectedRTSLayersList;
            this.selectedRTSLayersList = tempList;
            this.logUtil.putF(jstr(new StringMaker().append("Preselected: ").append(jstr(this.preSelectedRTSLayersList))), this, "setSelectedRTSLayer");
        }
        if (selectedLayer !is CollidableDestroyableDamageableLayer.getNullInstance()) {
            this.selectedRTSLayersList.add(selectedLayer);
        }
        this.paintSelectedRTSLayersList = this.selectedRTSLayersList;
    }
    

    CollidableDestroyableDamageableLayer getLastSelectedRtsLayer()
    {
        if (this.isAnyRTSLayerSelected()) {
            return jcast!(CollidableDestroyableDamageableLayer)(this.selectedRTSLayersList.get(this.selectedRTSLayersList.size() - 1));
        } else {
            return CollidableDestroyableDamageableLayer.getNullInstance();
        }
        return null;
    }
    

    void selectAllPreselected()
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append("Select all Preselected: ");
        stringBuffer.append(jstr(this.preSelectedRTSLayersList));
        this.logUtil.putF(jstr(stringBuffer), this, "selectAllPreselected");
        for (int index = this.preSelectedRTSLayersList.size() - 1; index >= 0; index--) {
            RTSLayer rtsLayer = jcast!(RTSLayer)(this.preSelectedRTSLayersList.get(index));
            rtsLayer.select();
        }
    }
    

    void deselectAllPreselected()
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append("Deselect all Preselected: ");
        stringBuffer.append(jstr(this.preSelectedRTSLayersList));
        this.logUtil.putF(jstr(stringBuffer), this, "deselectAllPreselected");
        for (int index = this.preSelectedRTSLayersList.size() - 1; index >= 0; index--) {
            RTSLayer rtsLayer = jcast!(RTSLayer)(this.preSelectedRTSLayersList.get(index));
            rtsLayer.deselect();
        }
        this.preSelectedRTSLayersList.clear();
    }
    

    void deselectAll()
    {
        for (int index = this.selectedRTSLayersList.size() - 1; index >= 0; index--) {
            RTSLayer rtsLayer = jcast!(RTSLayer)(this.selectedRTSLayersList.get(index));
            rtsLayer.deselect();
        }
    }
    

    bool isAnyRTSLayerSelected()
    {
        if (this.selectedRTSLayersList.size() == 0) {
            return false;
        }
        return true;
    }
    

    BasicArrayList getPaintSelectedRTSLayersList()
    {
        return this.paintSelectedRTSLayersList;
    }
    

    BasicArrayList getPreSelectedRTSLayersList()
    {
        return this.preSelectedRTSLayersList;
    }
}

