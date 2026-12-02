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
module org_allbinary_game_input_HumanRTSPlayerGameInput;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_game_input_form_RTSFormInput;
static import org_allbinary_game_layer_MultiSelectPaintable;
static import org_allbinary_game_layer_RTSGameStrings;
static import org_allbinary_game_layer_RTSLayer;
static import org_allbinary_game_layer_RTSLayerInfoPaintable;
static import org_allbinary_game_layer_RTSPlayerLayerInterface;
static import org_allbinary_game_state_GameStateFactory;
static import org_allbinary_input_motion_button_EndLevelNoBuildingSelectedTouchButtonsBuilder;
static import org_allbinary_input_motion_button_EndLevelTouchButtonsBuilder;
static import org_allbinary_input_motion_button_NoBuildingSelectedTouchButtonsBuilder;
static import org_allbinary_input_motion_button_RTSTouchButtonsBuilder;
static import org_allbinary_media_audio_SelectBuildingSound;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_java_bool_BooleanFactory;
static import org_allbinary_game_displayable_canvas_AllBinaryGameCanvas;
static import org_allbinary_game_layer_AllBinaryGameLayerManager;
static import org_allbinary_game_layer_hud_event_GameNotificationEvent;
static import org_allbinary_game_layer_hud_event_GameNotificationEventHandler;
static import org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer;
static import org_allbinary_graphics_GPoint;
static import org_allbinary_graphics_PointFactory;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_graphics_form_ScrollSelectionForm;
static import org_allbinary_graphics_form_item_ABCustomItem;
static import org_allbinary_graphics_paint_NullInitUpdatePaintable;
static import org_allbinary_input_motion_button_TouchButtonsBuilderFactory;
static import org_allbinary_input_motion_gesture_MotionGestureInput;
static import org_allbinary_input_motion_gesture_TouchMotionGestureFactory;
static import org_allbinary_input_motion_gesture_observer_BaseMotionGestureEventListener;
static import org_allbinary_input_motion_gesture_observer_BasicMotionGesturesHandler;
static import org_allbinary_input_motion_gesture_observer_MotionGestureEvent;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_logic_math_SmallIntegerSingletonFactory;
static import org_allbinary_string_CommonLabels;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_math_RectangleCollisionUtil;
static import org_allbinary_media_audio_ErrorSound;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_media_graphics_geography_map_GeographicMapCompositeInterface;
static import org_allbinary_view_ViewPositionBase;
static import org_allbinary_game_input_RTSPlayerGameInput;
static import org_allbinary_game_input_LayerPositionFinderInterface;
static import org_allbinary_game_input_SelectRTSLayerVisitorFactoryInterface;

class HumanRTSPlayerGameInput : org_allbinary_game_input_RTSPlayerGameInput.RTSPlayerGameInput, org_allbinary_input_motion_gesture_observer_BaseMotionGestureEventListener.BaseMotionGestureEventListener
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias RTSFormInput = org_allbinary_game_input_form_RTSFormInput.RTSFormInput;
    alias MultiSelectPaintable = org_allbinary_game_layer_MultiSelectPaintable.MultiSelectPaintable;
    alias RTSGameStrings = org_allbinary_game_layer_RTSGameStrings.RTSGameStrings;
    alias RTSLayer = org_allbinary_game_layer_RTSLayer.RTSLayer;
    alias RTSLayerInfoPaintable = org_allbinary_game_layer_RTSLayerInfoPaintable.RTSLayerInfoPaintable;
    alias RTSPlayerLayerInterface = org_allbinary_game_layer_RTSPlayerLayerInterface.RTSPlayerLayerInterface;
    alias GameStateFactory = org_allbinary_game_state_GameStateFactory.GameStateFactory;
    alias EndLevelNoBuildingSelectedTouchButtonsBuilder = org_allbinary_input_motion_button_EndLevelNoBuildingSelectedTouchButtonsBuilder.EndLevelNoBuildingSelectedTouchButtonsBuilder;
    alias EndLevelTouchButtonsBuilder = org_allbinary_input_motion_button_EndLevelTouchButtonsBuilder.EndLevelTouchButtonsBuilder;
    alias NoBuildingSelectedTouchButtonsBuilder = org_allbinary_input_motion_button_NoBuildingSelectedTouchButtonsBuilder.NoBuildingSelectedTouchButtonsBuilder;
    alias RTSTouchButtonsBuilder = org_allbinary_input_motion_button_RTSTouchButtonsBuilder.RTSTouchButtonsBuilder;
    alias SelectBuildingSound = org_allbinary_media_audio_SelectBuildingSound.SelectBuildingSound;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias BooleanFactory = org_allbinary_logic_java_bool_BooleanFactory.BooleanFactory;
    alias AllBinaryGameCanvas = org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas;
    alias AllBinaryGameLayerManager = org_allbinary_game_layer_AllBinaryGameLayerManager.AllBinaryGameLayerManager;
    alias GameNotificationEvent = org_allbinary_game_layer_hud_event_GameNotificationEvent.GameNotificationEvent;
    alias GameNotificationEventHandler = org_allbinary_game_layer_hud_event_GameNotificationEventHandler.GameNotificationEventHandler;
    alias CollidableDestroyableDamageableLayer = org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer;
    alias GPoint = org_allbinary_graphics_GPoint.GPoint;
    alias PointFactory = org_allbinary_graphics_PointFactory.PointFactory;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias ScrollSelectionForm = org_allbinary_graphics_form_ScrollSelectionForm.ScrollSelectionForm;
    alias ABCustomItem = org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem;
    alias NullInitUpdatePaintable = org_allbinary_graphics_paint_NullInitUpdatePaintable.NullInitUpdatePaintable;
    alias TouchButtonsBuilderFactory = org_allbinary_input_motion_button_TouchButtonsBuilderFactory.TouchButtonsBuilderFactory;
    alias MotionGestureInput = org_allbinary_input_motion_gesture_MotionGestureInput.MotionGestureInput;
    alias TouchMotionGestureFactory = org_allbinary_input_motion_gesture_TouchMotionGestureFactory.TouchMotionGestureFactory;
    alias BaseMotionGestureEventListener = org_allbinary_input_motion_gesture_observer_BaseMotionGestureEventListener.BaseMotionGestureEventListener;
    alias BasicMotionGesturesHandler = org_allbinary_input_motion_gesture_observer_BasicMotionGesturesHandler.BasicMotionGesturesHandler;
    alias MotionGestureEvent = org_allbinary_input_motion_gesture_observer_MotionGestureEvent.MotionGestureEvent;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias SmallIntegerSingletonFactory = org_allbinary_logic_math_SmallIntegerSingletonFactory.SmallIntegerSingletonFactory;
    alias CommonLabels = org_allbinary_string_CommonLabels.CommonLabels;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias RectangleCollisionUtil = org_allbinary_math_RectangleCollisionUtil.RectangleCollisionUtil;
    alias ErrorSound = org_allbinary_media_audio_ErrorSound.ErrorSound;
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias GeographicMapCompositeInterface = org_allbinary_media_graphics_geography_map_GeographicMapCompositeInterface.GeographicMapCompositeInterface;
    alias ViewPositionBase = org_allbinary_view_ViewPositionBase.ViewPositionBase;
    alias RTSPlayerGameInput = org_allbinary_game_input_RTSPlayerGameInput.RTSPlayerGameInput;
    alias LayerPositionFinderInterface = org_allbinary_game_input_LayerPositionFinderInterface.LayerPositionFinderInterface;
    alias SelectRTSLayerVisitorFactoryInterface = org_allbinary_game_input_SelectRTSLayerVisitorFactoryInterface.SelectRTSLayerVisitorFactoryInterface;
    private bool isDragging = false;
    GameStateFactory gameStateFactory;
    private RectangleCollisionUtil rectangleCollisionUtil;
    private TouchMotionGestureFactory touchMotionGestureFactory;
    private MotionGestureInput PRESSED;
    private MotionGestureInput RELEASED;
    private TouchButtonsBuilderFactory touchButtonsBuilderFactory;
    private GameNotificationEvent notYoursGameNotificationEvent;
    private CollidableDestroyableDamageableLayer selectedRtsLayer;
    private GPoint startPoint;
    private GPoint endPoint;
    string POSSIBLE = "Possible: ";
    string AT = "At: ";
    string METHOD = "makeSelection";
    string ADDING = "Adding: ";
    string SPACE;
    private MultiSelectPaintable multiSelectPaintable;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_HumanRTSPlayerGameInput()
{
    this.gameStateFactory = GameStateFactory.getInstance();
    this.rectangleCollisionUtil = RectangleCollisionUtil.getInstance();
    this.touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();
    this.PRESSED = this.touchMotionGestureFactory.PRESSED;
    this.RELEASED = this.touchMotionGestureFactory.RELEASED;
    this.selectedRtsLayer = CollidableDestroyableDamageableLayer.getNullInstance();
    this.startPoint = PointFactory.getInstance().ZERO_ZERO;
    this.endPoint = PointFactory.getInstance().ZERO_ZERO;
    this.SPACE = CommonSeps.getInstance().SPACE;
    this.multiSelectPaintable = new MultiSelectPaintable();
}
    static if (__traits(hasMember, org_allbinary_game_input_RTSPlayerGameInput.RTSPlayerGameInput, "setAllBinaryGameLayerManager") && __traits(getOverloads, org_allbinary_game_input_RTSPlayerGameInput.RTSPlayerGameInput, "setAllBinaryGameLayerManager").length > 0) alias setAllBinaryGameLayerManager = org_allbinary_game_input_RTSPlayerGameInput.RTSPlayerGameInput.setAllBinaryGameLayerManager;
    static if (__traits(hasMember, org_allbinary_game_input_RTSPlayerGameInput.RTSPlayerGameInput, "processMotionInput") && __traits(getOverloads, org_allbinary_game_input_RTSPlayerGameInput.RTSPlayerGameInput, "processMotionInput").length > 0) alias processMotionInput = org_allbinary_game_input_RTSPlayerGameInput.RTSPlayerGameInput.processMotionInput;
    static if (__traits(hasMember, org_allbinary_game_input_RTSPlayerGameInput.RTSPlayerGameInput, "setSelectedRtsFormInput") && __traits(getOverloads, org_allbinary_game_input_RTSPlayerGameInput.RTSPlayerGameInput, "setSelectedRtsFormInput").length > 0) alias setSelectedRtsFormInput = org_allbinary_game_input_RTSPlayerGameInput.RTSPlayerGameInput.setSelectedRtsFormInput;
    static if (__traits(hasMember, org_allbinary_game_input_RTSPlayerGameInput.RTSPlayerGameInput, "setSelectedRTSLayer") && __traits(getOverloads, org_allbinary_game_input_RTSPlayerGameInput.RTSPlayerGameInput, "setSelectedRTSLayer").length > 0) alias setSelectedRTSLayer = org_allbinary_game_input_RTSPlayerGameInput.RTSPlayerGameInput.setSelectedRTSLayer;
    static if (__traits(hasMember, org_allbinary_game_input_RTSPlayerGameInput.RTSPlayerGameInput, "updatePaintable") && __traits(getOverloads, org_allbinary_game_input_RTSPlayerGameInput.RTSPlayerGameInput, "updatePaintable").length > 0) alias updatePaintable = org_allbinary_game_input_RTSPlayerGameInput.RTSPlayerGameInput.updatePaintable;
    static if (__traits(hasMember, org_allbinary_game_input_RTSPlayerGameInput.RTSPlayerGameInput, "paint") && __traits(getOverloads, org_allbinary_game_input_RTSPlayerGameInput.RTSPlayerGameInput, "paint").length > 0) alias paint = org_allbinary_game_input_RTSPlayerGameInput.RTSPlayerGameInput.paint;
    

    this(AllBinaryGameCanvas gameCanvas, BasicArrayList inputList, int playerInputId, RTSLayerInfoPaintable towerInfoPaintable, RTSPlayerLayerInterface rtsPlayerLayerInterface, LayerPositionFinderInterface layerPositionFinderInterface, SelectRTSLayerVisitorFactoryInterface selectRTSLayerVisitorFactoryInterface, TouchButtonsBuilderFactory touchButtonsBuilderFactory)
    {
        super(gameCanvas, inputList, playerInputId, towerInfoPaintable, rtsPlayerLayerInterface, layerPositionFinderInterface, selectRTSLayerVisitorFactoryInterface);
        this.jfields_HumanRTSPlayerGameInput();
        this.touchButtonsBuilderFactory = touchButtonsBuilderFactory;
        BasicColorFactory basicColorFactory = BasicColorFactory.getInstance();
        this.notYoursGameNotificationEvent = new GameNotificationEvent(this, RTSGameStrings.getInstance().NOT_YOURS, SmallIntegerSingletonFactory.getInstance().getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE);
        BasicMotionGesturesHandler.getInstance().addListenerInterface(this);
    }
    

    override void setAllBinaryGameLayerManager(AllBinaryGameLayerManager allBinaryGameLayerManager)
    {
        GeographicMapCompositeInterface geographicMapCompositeInterface = jcast!(GeographicMapCompositeInterface)(allBinaryGameLayerManager);
        BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        this.notYoursGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
    }
    

    private bool processDraggingMotionInput(AllBinaryLayerManager layerManager)
    {
        MotionGestureEvent motionGestureEvent = jcast!(MotionGestureEvent)(this.getMotionGestureInputList().get(this.getMotionGestureInputList().size() - 1));
        MotionGestureInput motionGestureInput = motionGestureEvent.getMotionGesture();
        RTSFormInput rtsFormInput = this.getSelectedRtsFormInput();
        if (motionGestureInput is this.PRESSED) {
            GPoint point = motionGestureEvent.getCurrentPoint();
            if (this.getRtsPlayerLayerInterface().getCurrentScrollSelectionForm().isInForm(point)) {
                this.isDragging = rtsFormInput.processSticky(this.getSelectedRtsLayer(), this.getRtsPlayerLayerInterface(), layerManager, point);
            }
        } else if (motionGestureInput is this.RELEASED) {
            GPoint point = motionGestureEvent.getCurrentPoint();
            if (this.getRtsPlayerLayerInterface().getCurrentScrollSelectionForm().isInForm(point)) {
                rtsFormInput.processAtPoint(this.getSelectedRtsLayer(), this.getRtsPlayerLayerInterface(), layerManager, point);
            } else if (rtsFormInput.isStickyItemSelected()) {
                RTSFormInput previousRtsFormInput = rtsFormInput;
                this.select(motionGestureEvent);
                this.getSelectedBuildingPlayerGameInput().selectAllPreselected();
                previousRtsFormInput.processAtPoint(this.getSelectedRtsLayer(), this.getRtsPlayerLayerInterface(), layerManager, point);
                this.getSelectedBuildingPlayerGameInput().deselectAllPreselected();
            } else {
                this.select(motionGestureEvent);
            }
            rtsFormInput.setStickyItemSelected(false);
            rtsFormInput.setSelectedStickyItem(ABCustomItem.getNullInstance());
            rtsFormInput.setSelectedStickyItemIndex(-1);
            return true;
        }
        return false;
    }
    

    private void makeSelection()
    {
        BasicArrayList rtsLayerList = this.getRtsPlayerLayerInterface().getPlayerOwnedRTSLayers().rtsLayerList;
        int rectX1 = this.startPoint.getX();
        int rectY1 = this.startPoint.getY();
        int rectX2 = this.endPoint.getX();
        int rectY2 = this.endPoint.getY();
        if (rectX1 > rectX2) {
            rectX2 = rectX1;
            rectX1 = this.endPoint.getX();
        }
        if (rectY1 > rectY2) {
            rectY2 = rectY1;
            rectY1 = this.endPoint.getY();
        }
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append(this.AT);
        stringBuffer.appendint(rectX1);
        stringBuffer.append(this.SPACE);
        stringBuffer.appendint(rectY1);
        stringBuffer.append(this.SPACE);
        stringBuffer.appendint(rectX2);
        stringBuffer.append(this.SPACE);
        stringBuffer.appendint(rectY2);
        this.logUtil.putF(jstr(stringBuffer), this, this.METHOD);
        RTSLayer rtsLayer;
        for (int index = rtsLayerList.size() - 1; index >= 0; index--) {
            rtsLayer = jcast!(RTSLayer)(rtsLayerList.get(index));
            stringBuffer.delete_(0, stringBuffer.length());
            ViewPositionBase viewPosition = rtsLayer.getViewPosition();
            stringBuffer.append(this.POSSIBLE);
            stringBuffer.append(rtsLayer.getName());
            stringBuffer.append(this.SPACE);
            stringBuffer.append(this.AT);
            stringBuffer.appendint((viewPosition.getX() + rtsLayer.getHalfWidth()));
            stringBuffer.append(this.SPACE);
            stringBuffer.appendint((viewPosition.getY() + rtsLayer.getHalfHeight()));
            this.logUtil.putF(jstr(stringBuffer), this, this.METHOD);
            if (this.rectangleCollisionUtil.isInside(rectX1, rectY1, rectX2, rectY2, viewPosition.getX() + rtsLayer.getHalfWidth(), viewPosition.getY() + rtsLayer.getHalfHeight())) {
                this.logUtil.putF(jstr(new StringMaker().append(this.ADDING).append(rtsLayer.getName())), this, this.METHOD);
                rtsLayer.select();
                this.getSelectedBuildingPlayerGameInput().addSelectedRTSLayer(rtsLayer);
            }
        }
        CollidableDestroyableDamageableLayer gameLayer = this.getSelectedBuildingPlayerGameInput().getLastSelectedRtsLayer();
        if (gameLayer !is CollidableDestroyableDamageableLayer.getNullInstance()) {
            RTSLayer lastRTSLayer = jcast!(RTSLayer)(gameLayer);
            if (lastRTSLayer.getScrollSelectionForm() !is ScrollSelectionForm.getNullScrollSelectionForm()) {
                this.updateForm(lastRTSLayer.getScrollSelectionForm(), lastRTSLayer.getRTSFormInput());
                this.setSelectedRtsLayer(lastRTSLayer);
            }
        }
        this.updatePaintable();
    }
    

    private void processSelectionBoxMotionInput(AllBinaryLayerManager layerManager)
    {
        for (int index = this.getMotionGestureInputList().size() - 1; index >= 0; index--) {
            MotionGestureEvent motionGestureEvent = jcast!(MotionGestureEvent)(this.getMotionGestureInputList().get(index));
            MotionGestureInput motionGestureInput = motionGestureEvent.getMotionGesture();
            GPoint point = motionGestureEvent.getCurrentPoint();
            if (motionGestureInput is this.touchMotionGestureFactory.PRESSED) {
                this.startPoint = point;
                this.endPoint = point;
            } else if (motionGestureInput is this.touchMotionGestureFactory.RELEASED) {
                this.endPoint = point;
                this.makeSelection();
                this.startPoint = PointFactory.getInstance().ZERO_ZERO;
                this.endPoint = PointFactory.getInstance().ZERO_ZERO;
            } else {
                this.endPoint = point;
            }
        }
    }
    

    override void processMotionInput(AllBinaryLayerManager layerManager)
    {
        if (this.getMotionGestureInputList().size() > 0) {
            bool endDrag = this.processDraggingMotionInput(layerManager);
            if (!this.isDragging) {
                this.processSelectionBoxMotionInput(layerManager);
            }
            if (endDrag) {
                this.isDragging = false;
            }
        }
        this.getMotionGestureInputList().clear();
    }
    

    override void setSelectedRtsFormInput(RTSFormInput selectedRtsFormInput)
    {
        LogUtil logUtil = LogUtil.getInstance();
        this.logUtil.putF(jstr(new StringMaker().append(CommonLabels.getInstance().START).append(StringUtil.getInstance().toString(selectedRtsFormInput))), this, "setSelectedRtsFormInput");
        super.setSelectedRtsFormInput(selectedRtsFormInput);
        this.setSelectedRtsLayer(CollidableDestroyableDamageableLayer.getNullInstance());
    }
    

    private void updateFormForLayer(RTSLayer rtsLayer)
    {
        ScrollSelectionForm scrollSelectionForm = rtsLayer.getScrollSelectionForm();
        if (scrollSelectionForm !is ScrollSelectionForm.getNullScrollSelectionForm() && this.getRtsPlayerLayerInterface().getGroupInterface()[0] == rtsLayer.getGroupInterface()[0]) {
            this.updateForm(scrollSelectionForm, rtsLayer.getRTSFormInput());
            this.getSelectedBuildingPlayerGameInput().setSelectedRTSLayer(CollidableDestroyableDamageableLayer.getNullInstance());
            this.setSelectedRtsLayer(rtsLayer);
        } else {
            this.getRtsPlayerLayerInterface().setCurrentScrollSelectionForm(this.getRtsPlayerLayerInterface().getBuildingScrollSelectionForm());
            this.setSelectedRtsFormInput(this.getRtsPlayerLayerInterface().getRTSFormInput());
            this.getSelectedBuildingPlayerGameInput().setSelectedRTSLayer(CollidableDestroyableDamageableLayer.getNullInstance());
        }
    }
    

    private void updateForm(ScrollSelectionForm scrollSelectionForm, RTSFormInput rtfFormInput)
    {
        this.getRtsPlayerLayerInterface().setCurrentScrollSelectionForm(scrollSelectionForm);
        this.setSelectedRtsFormInput(rtfFormInput);
    }
    

    override void setSelectedRTSLayer(CollidableDestroyableDamageableLayer rtSLayer, GeographicMapCellPosition geographicMapCellPosition)
    {
        if (rtSLayer !is CollidableDestroyableDamageableLayer.getNullInstance() && this.getRtsPlayerLayerInterface().getGroupInterface()[0] != rtSLayer.getGroupInterface()[0]) {
            this.getRtsPlayerLayerInterface().add(ErrorSound.getInstance());
            GameNotificationEventHandler.getInstance().fireEvent(this.notYoursGameNotificationEvent);
            return;
        }
        AllBinaryGameCanvas gameCanvas = this.getGameCanvas();
        if (rtSLayer !is CollidableDestroyableDamageableLayer.getNullInstance()) {
            this.getRtsPlayerLayerInterface().add(SelectBuildingSound.getInstance());
            RTSLayer rtsLayer = jcast!(RTSLayer)(rtSLayer);
            rtsLayer.select();
            this.updateFormForLayer(rtsLayer);
            if (gameCanvas.getGameState() is this.gameStateFactory.PLAYING_GAME_STATE) {
                if (rtsLayer.isSelfUpgradeable()) {
                    gameCanvas.updateCurrentTouchInputFactory(new RTSTouchButtonsBuilder());
                } else {
                    gameCanvas.updateCurrentTouchInputFactory(new NoBuildingSelectedTouchButtonsBuilder());
                }
            } else {
                EndLevelTouchButtonsBuilder endLevelTouchButtonsBuilder = new EndLevelTouchButtonsBuilder();
                if (this.touchButtonsBuilderFactory !is null) {
                    endLevelTouchButtonsBuilder.add(this.touchButtonsBuilderFactory.getInstance());
                }
                gameCanvas.updateCurrentTouchInputFactory(endLevelTouchButtonsBuilder);
            }
        } else {
            this.logUtil.putF("Set Player Default Form", this, "setSelectedRTSLayer");
            this.getRtsPlayerLayerInterface().setCurrentScrollSelectionForm(this.getRtsPlayerLayerInterface().getBuildingScrollSelectionForm());
            this.setSelectedRtsFormInput(this.getRtsPlayerLayerInterface().getRTSFormInput());
            this.getSelectedBuildingPlayerGameInput().setSelectedRTSLayer(CollidableDestroyableDamageableLayer.getNullInstance());
            if (gameCanvas.getGameState() is this.gameStateFactory.PLAYING_GAME_STATE) {
                gameCanvas.updateCurrentTouchInputFactory(new NoBuildingSelectedTouchButtonsBuilder());
            } else {
                EndLevelNoBuildingSelectedTouchButtonsBuilder endLevelNoBuildingSelectedTouchButtonsBuilder = new EndLevelNoBuildingSelectedTouchButtonsBuilder();
                if (this.touchButtonsBuilderFactory !is null) {
                    endLevelNoBuildingSelectedTouchButtonsBuilder.add(this.touchButtonsBuilderFactory.getInstance());
                }
                gameCanvas.updateCurrentTouchInputFactory(endLevelNoBuildingSelectedTouchButtonsBuilder);
            }
        }
        this.getSelectedRtsFormInput().setSelectedGeographicCellPosition(geographicMapCellPosition);
        this.getSelectedBuildingPlayerGameInput().setSelectedRTSLayer(rtSLayer);
        this.updatePaintable();
    }
    

    override void updatePaintable()
    {
        BasicArrayList list = this.getSelectedBuildingPlayerGameInput().getSelectedBasicArrayList();
        if (list.size() > 1) {
            GeographicMapCompositeInterface geographicMapCompositeInterface = jcast!(GeographicMapCompositeInterface)(this.getGameCanvas());
            BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
            this.multiSelectPaintable.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
            this.multiSelectPaintable.update(list);
            this.getRTSLayerInfoPaintable().updateRTSLayerInfoSelection(this.multiSelectPaintable);
        } else if (list.size() == 1) {
            RTSLayer rtsLayer = jcast!(RTSLayer)(list.get(0));
            this.getRTSLayerInfoPaintable().updateRTSLayerInfoSelection(rtsLayer.createHudPaintable());
        } else {
            this.getRTSLayerInfoPaintable().updateRTSLayerInfoInit(NullInitUpdatePaintable.getInstance());
        }
    }
    

    override void paint(Graphics graphics)
    {
        super.paint(graphics);
        if (this.startPoint !is PointFactory.getInstance().ZERO_ZERO && this.endPoint !is PointFactory.getInstance().ZERO_ZERO) {
            graphics.setColor(BasicColorFactory.getInstance().RED.intValue());
            int rectX1 = this.startPoint.getX();
            int rectY1 = this.startPoint.getY();
            int rectX2 = this.endPoint.getX();
            int rectY2 = this.endPoint.getY();
            if (rectX1 > rectX2) {
                rectX2 = rectX1;
                rectX1 = this.endPoint.getX();
            }
            if (rectY1 > rectY2) {
                rectY2 = rectY1;
                rectY1 = this.endPoint.getY();
            }
            graphics.drawRect(rectX1, rectY1, rectX2 - rectX1, rectY2 - rectY1);
        }
    }
    

    void onMotionGestureEvent(MotionGestureEvent motionGestureEvent)
    {
        this.getMotionGestureInputList().add(motionGestureEvent);
    }
    

    void onScrolledMotionGestureEvent(MotionGestureEvent motionGestureEvent)
    {
    }
    

    private CollidableDestroyableDamageableLayer getSelectedRtsLayer()
    {
        return this.selectedRtsLayer;
    }
    

    private void setSelectedRtsLayer(CollidableDestroyableDamageableLayer selectedRtsLayer)
    {
        this.selectedRtsLayer = selectedRtsLayer;
    }
}

