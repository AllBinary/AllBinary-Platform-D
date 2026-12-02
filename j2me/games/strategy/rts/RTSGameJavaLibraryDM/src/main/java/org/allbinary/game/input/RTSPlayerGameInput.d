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
module org_allbinary_game_input_RTSPlayerGameInput;

import jall;
static import javax_microedition_lcdui_Canvas;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_game_input_form_RTSFormInput;
static import org_allbinary_game_layer_RTSLayer;
static import org_allbinary_game_layer_RTSLayerInfoPaintable;
static import org_allbinary_game_layer_RTSPlayerLayerInterface;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_game_configuration_feature_InputFeatureFactory;
static import org_allbinary_game_displayable_canvas_AllBinaryGameCanvas;
static import org_allbinary_game_input_event_GameKeyEvent;
static import org_allbinary_game_input_form_NullRTSFormInputFactory;
static import org_allbinary_game_layer_AllBinaryGameLayerManager;
static import org_allbinary_game_layer_AllBinaryTiledLayer;
static import org_allbinary_game_layer_NullRTSLayer;
static import org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer;
static import org_allbinary_graphics_GPoint;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_graphics_displayable_event_DisplayChangeEvent;
static import org_allbinary_input_motion_gesture_observer_MotionGestureEvent;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_media_audio_SecondaryPlayerQueueFactory;
static import org_allbinary_media_audio_SelectSound;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_media_graphics_geography_map_GeographicMapCompositeInterface;
static import org_allbinary_media_graphics_geography_map_SimpleGeographicMapCellPositionFactory;
static import org_allbinary_string_CommonLabels;
static import org_allbinary_game_input_PlayerGameInput;
static import org_allbinary_game_input_GameInputProcessor;
static import org_allbinary_game_input_InputFactory;
static import org_allbinary_game_input_ScrollMapPlayerGameInput;
static import org_allbinary_game_input_SelectedRTSLayersPlayerGameInput;
static import org_allbinary_game_input_LayerPositionFinderInterface;
static import org_allbinary_game_input_SelectRTSLayerVisitorFactoryInterface;
static import org_allbinary_game_input_RTSPlayerLeftGameInputProcessor;
static import org_allbinary_game_input_RTSPlayerRightGameInputProcessor;
static import org_allbinary_game_input_RTSPlayerFireGameInputProcessor;
static import org_allbinary_game_input_GameInputProcessorUtil;

class RTSPlayerGameInput : org_allbinary_game_input_PlayerGameInput.PlayerGameInput
{
    alias Canvas = javax_microedition_lcdui_Canvas.Canvas;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias RTSFormInput = org_allbinary_game_input_form_RTSFormInput.RTSFormInput;
    alias RTSLayer = org_allbinary_game_layer_RTSLayer.RTSLayer;
    alias RTSLayerInfoPaintable = org_allbinary_game_layer_RTSLayerInfoPaintable.RTSLayerInfoPaintable;
    alias RTSPlayerLayerInterface = org_allbinary_game_layer_RTSPlayerLayerInterface.RTSPlayerLayerInterface;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias InputFeatureFactory = org_allbinary_game_configuration_feature_InputFeatureFactory.InputFeatureFactory;
    alias AllBinaryGameCanvas = org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas;
    alias GameKeyEvent = org_allbinary_game_input_event_GameKeyEvent.GameKeyEvent;
    alias NullRTSFormInputFactory = org_allbinary_game_input_form_NullRTSFormInputFactory.NullRTSFormInputFactory;
    alias AllBinaryGameLayerManager = org_allbinary_game_layer_AllBinaryGameLayerManager.AllBinaryGameLayerManager;
    alias AllBinaryTiledLayer = org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer;
    alias NullRTSLayer = org_allbinary_game_layer_NullRTSLayer.NullRTSLayer;
    alias CollidableDestroyableDamageableLayer = org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer;
    alias GPoint = org_allbinary_graphics_GPoint.GPoint;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias DisplayChangeEvent = org_allbinary_graphics_displayable_event_DisplayChangeEvent.DisplayChangeEvent;
    alias MotionGestureEvent = org_allbinary_input_motion_gesture_observer_MotionGestureEvent.MotionGestureEvent;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias SecondaryPlayerQueueFactory = org_allbinary_media_audio_SecondaryPlayerQueueFactory.SecondaryPlayerQueueFactory;
    alias SelectSound = org_allbinary_media_audio_SelectSound.SelectSound;
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias GeographicMapCompositeInterface = org_allbinary_media_graphics_geography_map_GeographicMapCompositeInterface.GeographicMapCompositeInterface;
    alias SimpleGeographicMapCellPositionFactory = org_allbinary_media_graphics_geography_map_SimpleGeographicMapCellPositionFactory.SimpleGeographicMapCellPositionFactory;
    alias CommonLabels = org_allbinary_string_CommonLabels.CommonLabels;
    alias PlayerGameInput = org_allbinary_game_input_PlayerGameInput.PlayerGameInput;
    alias GameInputProcessor = org_allbinary_game_input_GameInputProcessor.GameInputProcessor;
    alias InputFactory = org_allbinary_game_input_InputFactory.InputFactory;
    alias ScrollMapPlayerGameInput = org_allbinary_game_input_ScrollMapPlayerGameInput.ScrollMapPlayerGameInput;
    alias SelectedRTSLayersPlayerGameInput = org_allbinary_game_input_SelectedRTSLayersPlayerGameInput.SelectedRTSLayersPlayerGameInput;
    alias LayerPositionFinderInterface = org_allbinary_game_input_LayerPositionFinderInterface.LayerPositionFinderInterface;
    alias SelectRTSLayerVisitorFactoryInterface = org_allbinary_game_input_SelectRTSLayerVisitorFactoryInterface.SelectRTSLayerVisitorFactoryInterface;
    alias RTSPlayerLeftGameInputProcessor = org_allbinary_game_input_RTSPlayerLeftGameInputProcessor.RTSPlayerLeftGameInputProcessor;
    alias RTSPlayerRightGameInputProcessor = org_allbinary_game_input_RTSPlayerRightGameInputProcessor.RTSPlayerRightGameInputProcessor;
    alias RTSPlayerFireGameInputProcessor = org_allbinary_game_input_RTSPlayerFireGameInputProcessor.RTSPlayerFireGameInputProcessor;
    alias GameInputProcessorUtil = org_allbinary_game_input_GameInputProcessorUtil.GameInputProcessorUtil;
    GameInputProcessor[] inputProcessorArray;
    GameInputProcessor[] removeInputProcessorArray;
    private BasicArrayList inputList;
    private bool isSingleKeyProcessing;
    private AllBinaryGameCanvas gameCanvas;
    private BasicArrayList motionGestureInputList;
    private ScrollMapPlayerGameInput scrollPlayerGameInput;
    private SelectedRTSLayersPlayerGameInput selectedRTSLayerPlayerGameInput;
    private RTSLayerInfoPaintable towerInfoPaintable;
    private RTSPlayerLayerInterface rtsPlayerLayerInterface;
    private LayerPositionFinderInterface layerPositionFinderInterface;
    private RTSFormInput selectedRtsFormInput;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_RTSPlayerGameInput()
{
    this.inputProcessorArray = new GameInputProcessor[](InputFactory.getInstance().MAX);
    this.removeInputProcessorArray = new GameInputProcessor[](InputFactory.getInstance().MAX);
    this.isSingleKeyProcessing = Features.getInstance().isFeature(InputFeatureFactory.getInstance().SINGLE_KEY_REPEAT_PRESS) || Features.getInstance().isFeature(InputFeatureFactory.getInstance().SINGLE_KEY_PRESS);
    this.motionGestureInputList = new BasicArrayListD();
    this.selectedRtsFormInput = NullRTSFormInputFactory.getInstance();
}
    

    this(AllBinaryGameCanvas gameCanvas, BasicArrayList inputList, int playerInputId, RTSLayerInfoPaintable towerInfoPaintable, RTSPlayerLayerInterface rtsPlayerLayerInterface, LayerPositionFinderInterface layerPositionFinderInterface, SelectRTSLayerVisitorFactoryInterface selectRTSLayerVisitorFactoryInterface)
    {
        super(inputList, new BasicArrayListD(), playerInputId);
        this.jfields_RTSPlayerGameInput();
        this.initInputProcessors();
        this.gameCanvas = gameCanvas;
        this.inputList = inputList;
        this.towerInfoPaintable = towerInfoPaintable;
        this.rtsPlayerLayerInterface = rtsPlayerLayerInterface;
        this.selectedRTSLayerPlayerGameInput = new SelectedRTSLayersPlayerGameInput(this.getRTSLayerInfoPaintable(), this.getRtsPlayerLayerInterface(), this.inputList, playerInputId, selectRTSLayerVisitorFactoryInterface);
        if (this.rtsPlayerLayerInterface !is NullRTSLayer.NULL_RTS_LAYER) {
            this.setSelectedRtsFormInput(this.rtsPlayerLayerInterface.getRTSFormInput());
        }
        GeographicMapCompositeInterface geographicMapCompositeInterface = jcast!(GeographicMapCompositeInterface)(this.gameCanvas.getLayerManager());
        BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        this.scrollPlayerGameInput = new ScrollMapPlayerGameInput(geographicMapInterface, this.inputList, playerInputId);
        this.layerPositionFinderInterface = layerPositionFinderInterface;
    }
    

    void setAllBinaryGameLayerManager(AllBinaryGameLayerManager allBinaryGameLayerManager)
    {
        this.selectedRTSLayerPlayerGameInput.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        if (this.selectedRtsFormInput !is NullRTSFormInputFactory.getInstance()) {
            this.selectedRtsFormInput.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        }
    }
    

    void onDisplayChangeEvent(DisplayChangeEvent displayChangeEvent)
    {
        try {
            this.logUtil.putF(this.commonStrings.START, this, "onDisplayChangeEvent");
            this.getRTSLayerInfoPaintable().update();
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "onDisplayChangeEvent", e);
        }
    }
    

    void left()
    {
        this.rtsPlayerLayerInterface.getCurrentScrollSelectionForm().processInputKey(Canvas.LEFT);
    }
    

    void right()
    {
        this.rtsPlayerLayerInterface.getCurrentScrollSelectionForm().processInputKey(Canvas.RIGHT);
    }
    

    void initInputProcessors()
    {
        this.inputProcessorArray[Canvas.LEFT] = new RTSPlayerLeftGameInputProcessor(this);
        this.inputProcessorArray[Canvas.KEY_NUM0] = this.inputProcessorArray[Canvas.LEFT];
        this.inputProcessorArray[Canvas.RIGHT] = new RTSPlayerRightGameInputProcessor(this);
        this.inputProcessorArray[Canvas.KEY_POUND] = this.inputProcessorArray[Canvas.RIGHT];
        this.removeInputProcessorArray[Canvas.KEY_NUM1] = new RTSPlayerFireGameInputProcessor(this);
        this.removeInputProcessorArray[Canvas.KEY_NUM3] = this.removeInputProcessorArray[Canvas.KEY_NUM1];
        this.removeInputProcessorArray[Canvas.KEY_NUM3] = this.removeInputProcessorArray[Canvas.KEY_NUM1];
        this.removeInputProcessorArray[Canvas.LEFT] = this.removeInputProcessorArray[Canvas.KEY_NUM1];
        this.removeInputProcessorArray[Canvas.RIGHT] = this.removeInputProcessorArray[Canvas.KEY_NUM1];
        this.removeInputProcessorArray[Canvas.KEY_NUM0] = this.removeInputProcessorArray[Canvas.KEY_NUM1];
        this.removeInputProcessorArray[Canvas.KEY_POUND] = this.removeInputProcessorArray[Canvas.KEY_NUM1];
        GameInputProcessorUtil.init_(this.inputProcessorArray);
        GameInputProcessorUtil.init_(this.removeInputProcessorArray);
    }
    

    void processInput(AllBinaryLayerManager layerManager)
    {
        try {
            this.processMotionInput(layerManager);
            int size = this.inputList.size();
            int key = 0;
            for (int index = 0; index < size; index++) {
                GameKeyEvent gameKeyEvent = jcast!(GameKeyEvent)(this.inputList.get(index));
                key = gameKeyEvent.getKey();
                this.getScrollPlayerGameInput().processInputKey(key);
                this.getSelectedBuildingPlayerGameInput().processInputKey(key);
                this.inputProcessorArray[key].processEvent(layerManager, gameKeyEvent);
                this.removeInputProcessorArray[key].processEvent(layerManager, gameKeyEvent);
            }
            if (this.isIsSingleKeyProcessing()) {
                this.clear();
            } else {
                this.update();
            }
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.gameInputStrings.PROCESS_INPUT, e);
        }
    }
    

    void processMotionInput(AllBinaryLayerManager layerManager)
    {
    }
    

    void select(MotionGestureEvent motionGestureEvent)
    {
        GPoint point = motionGestureEvent.getCurrentPoint();
        GeographicMapCompositeInterface geographicMapCompositeInterface = jcast!(GeographicMapCompositeInterface)(this.gameCanvas.getLayerManager());
        BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        AllBinaryTiledLayer allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        int x = point.getX() + allBinaryTiledLayer.getXP();
        int y = point.getY() + allBinaryTiledLayer.getYP();
        GeographicMapCellPosition geographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow(x, y);
        if (geographicMapCellPosition !is SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            SecondaryPlayerQueueFactory.getInstance().add(SelectSound.getInstance());
            AllBinaryLayer layer = this.layerPositionFinderInterface.getLayerInterface(geographicMapCellPosition);
            if (layer is AllBinaryLayer.NULL_ALLBINARY_LAYER) {
                layer = CollidableDestroyableDamageableLayer.getNullInstance();
            } else {
                geographicMapCellPosition = geographicMapInterface.getCellPositionAtXY(layer.getXP(), layer.getYP());
            }
            CollidableDestroyableDamageableLayer foundRTSLayer = jcast!(CollidableDestroyableDamageableLayer)(layer);
            this.setSelectedRTSLayer(foundRTSLayer, geographicMapCellPosition);
        } else {
            CommonLabels commonLabels = CommonLabels.getInstance();
            this.logUtil.putF(jstr(new StringMaker().append("Off Of Map -").append(commonLabels.WIDTH_LABEL).appendint(allBinaryTiledLayer.getWidth()).append(commonLabels.HEIGHT_LABEL).appendint(allBinaryTiledLayer.getHeight())), this, "select");
        }
    }
    

    void setSelectedRTSLayer(CollidableDestroyableDamageableLayer rtsLayer, GeographicMapCellPosition geographicMapCellPosition)
    {
        this.getSelectedBuildingPlayerGameInput().setSelectedRTSLayer(rtsLayer);
    }
    

    void paint(Graphics graphics)
    {
        GeographicMapCellPosition geographicMapCellPosition = this.getSelectedRtsFormInput().getSelectedGeographicCellPosition();
        GeographicMapCompositeInterface geographicMapCompositeInterface = jcast!(GeographicMapCompositeInterface)(this.gameCanvas.getLayerManager());
        BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        AllBinaryTiledLayer allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        graphics.setColor(BasicColorFactory.getInstance().GREEN.intValue());
        BasicArrayList list = this.getSelectedBuildingPlayerGameInput().getPaintSelectedRTSLayersList();
        int width = 0;
        int height = 0;
        if (list.size() > 0) {
            for (int index = list.size() - 1; index >= 0; index--) {
                RTSLayer rtsLayer = jcast!(RTSLayer)(list.get(index));
                width = rtsLayer.getWidth();
                height = rtsLayer.getHeight();
                graphics.drawRect(rtsLayer.getXP() - allBinaryTiledLayer.getXP(), rtsLayer.getYP() - allBinaryTiledLayer.getYP(), width, height);
            }
        } else if (geographicMapCellPosition !is SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            GPoint point = geographicMapCellPosition.getPoint();
            width = allBinaryTiledLayer.getCellWidth();
            height = allBinaryTiledLayer.getCellHeight();
            graphics.drawRect(point.getX() - allBinaryTiledLayer.getXP(), point.getY() - allBinaryTiledLayer.getYP(), width, height);
        }
    }
    

    void updatePaintable()
    {
    }
    

    SelectedRTSLayersPlayerGameInput getSelectedBuildingPlayerGameInput()
    {
        return this.selectedRTSLayerPlayerGameInput;
    }
    

    RTSFormInput getSelectedRtsFormInput()
    {
        return this.selectedRtsFormInput;
    }
    

    void setSelectedRtsFormInput(RTSFormInput selectedRtsFormInput)
    {
        this.logUtil.putF(jstr(new StringMaker().append("RTSFormInput: ").append(StringUtil.getInstance().toString(selectedRtsFormInput))), this, "setSelectedRtsFormInput");
        this.selectedRtsFormInput = selectedRtsFormInput;
    }
    

    RTSPlayerLayerInterface getRtsPlayerLayerInterface()
    {
        return this.rtsPlayerLayerInterface;
    }
    

    RTSLayerInfoPaintable getRTSLayerInfoPaintable()
    {
        return this.towerInfoPaintable;
    }
    

    BasicArrayList getMotionGestureInputList()
    {
        return this.motionGestureInputList;
    }
    

    AllBinaryGameCanvas getGameCanvas()
    {
        return this.gameCanvas;
    }
    

    bool isIsSingleKeyProcessing()
    {
        return this.isSingleKeyProcessing;
    }
    

    ScrollMapPlayerGameInput getScrollPlayerGameInput()
    {
        return this.scrollPlayerGameInput;
    }
}

