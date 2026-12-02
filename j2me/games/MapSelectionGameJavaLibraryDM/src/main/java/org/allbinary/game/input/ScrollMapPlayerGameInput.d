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
module org_allbinary_game_input_ScrollMapPlayerGameInput;

import jall;
static import javax_microedition_lcdui_Canvas;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_game_configuration_feature_InputFeatureFactory;
static import org_allbinary_game_input_event_GameKeyEvent;
static import org_allbinary_game_layer_AllBinaryGameLayerManager;
static import org_allbinary_game_layer_AllBinaryTiledLayer;
static import org_allbinary_graphics_displayable_DisplayInfoSingleton;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_layer_event_ScrollMapEvent;
static import org_allbinary_layer_event_ScrollMapEventHandler;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_game_input_PlayerGameInput;
static import org_allbinary_game_input_GameInputProcessor;
static import org_allbinary_game_input_InputFactory;
static import org_allbinary_game_input_ScrollMapUpGameInputProcessor;
static import org_allbinary_game_input_ScrollMapDownGameInputProcessor;
static import org_allbinary_game_input_ScrollMapRightGameInputProcessor;
static import org_allbinary_game_input_ScrollMapLeftGameInputProcessor;
static import org_allbinary_game_input_GameInputProcessorUtil;

class ScrollMapPlayerGameInput : org_allbinary_game_input_PlayerGameInput.PlayerGameInput
{
    alias Canvas = javax_microedition_lcdui_Canvas.Canvas;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias InputFeatureFactory = org_allbinary_game_configuration_feature_InputFeatureFactory.InputFeatureFactory;
    alias GameKeyEvent = org_allbinary_game_input_event_GameKeyEvent.GameKeyEvent;
    alias AllBinaryGameLayerManager = org_allbinary_game_layer_AllBinaryGameLayerManager.AllBinaryGameLayerManager;
    alias AllBinaryTiledLayer = org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer;
    alias DisplayInfoSingleton = org_allbinary_graphics_displayable_DisplayInfoSingleton.DisplayInfoSingleton;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias ScrollMapEvent = org_allbinary_layer_event_ScrollMapEvent.ScrollMapEvent;
    alias ScrollMapEventHandler = org_allbinary_layer_event_ScrollMapEventHandler.ScrollMapEventHandler;
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias PlayerGameInput = org_allbinary_game_input_PlayerGameInput.PlayerGameInput;
    alias GameInputProcessor = org_allbinary_game_input_GameInputProcessor.GameInputProcessor;
    alias InputFactory = org_allbinary_game_input_InputFactory.InputFactory;
    alias ScrollMapUpGameInputProcessor = org_allbinary_game_input_ScrollMapUpGameInputProcessor.ScrollMapUpGameInputProcessor;
    alias ScrollMapDownGameInputProcessor = org_allbinary_game_input_ScrollMapDownGameInputProcessor.ScrollMapDownGameInputProcessor;
    alias ScrollMapRightGameInputProcessor = org_allbinary_game_input_ScrollMapRightGameInputProcessor.ScrollMapRightGameInputProcessor;
    alias ScrollMapLeftGameInputProcessor = org_allbinary_game_input_ScrollMapLeftGameInputProcessor.ScrollMapLeftGameInputProcessor;
    alias GameInputProcessorUtil = org_allbinary_game_input_GameInputProcessorUtil.GameInputProcessorUtil;
    GameInputProcessor[] inputProcessorArray;
    private int border = 150;
    private BasicArrayList inputList;
    bool isSingleKeyProcessing;
    private BasicGeographicMap geographicMapInterface;
    private int maxBottom;
    private int maxRight;
    private ScrollMapEvent scrollMapEvent;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ScrollMapPlayerGameInput()
{
    this.inputProcessorArray = new GameInputProcessor[](InputFactory.getInstance().MAX);
    this.isSingleKeyProcessing = Features.getInstance().isFeature(InputFeatureFactory.getInstance().SINGLE_KEY_REPEAT_PRESS) || Features.getInstance().isFeature(InputFeatureFactory.getInstance().SINGLE_KEY_PRESS);
    this.scrollMapEvent = new ScrollMapEvent(this);
}
    

    this(BasicGeographicMap geographicMapInterface, BasicArrayList list, int playerInputId)
    {
        super(list, new BasicArrayListD(), playerInputId);
        this.jfields_ScrollMapPlayerGameInput();
        this.initInputProcessors();
        this.geographicMapInterface = geographicMapInterface;
        this.inputList = list;
        this.init_();
    }
    

    private void move(int dx, int dy)
    {
        AllBinaryTiledLayer terrainTiledLayer = this.geographicMapInterface.getAllBinaryTiledLayer();
        terrainTiledLayer.moveDXY(-dx, -dy);
        this.scrollMapEvent.setDxDy(-dx, -dy);
        ScrollMapEventHandler.getInstance().fireEvent(this.scrollMapEvent);
    }
    

    void init_()
    {
        this.maxBottom = this.getSpecialHeight();
        this.maxRight = this.getSpecialWidth();
    }
    

    void scrollMiddleX()
    {
        AllBinaryTiledLayer terrainTiledLayer = this.geographicMapInterface.getAllBinaryTiledLayer();
        DisplayInfoSingleton displayInfo = DisplayInfoSingleton.getInstance();
        this.move(-terrainTiledLayer.getXP(), 0);
        if (terrainTiledLayer.getWidth() < displayInfo.getLastWidth()) {
            int diffX = ((displayInfo.getLastWidth() - terrainTiledLayer.getWidth()) >> 1);
            this.move(-diffX, 0);
        } else {
            int diffX = ((terrainTiledLayer.getWidth() - displayInfo.getLastWidth()) >> 1);
            this.move(diffX, 0);
        }
    }
    

    void scrollY(int anchor)
    {
        AllBinaryTiledLayer terrainTiledLayer = this.geographicMapInterface.getAllBinaryTiledLayer();
        DisplayInfoSingleton displayInfo = DisplayInfoSingleton.getInstance();
        if (anchor == Graphics.TOP) {
            this.logUtil.putF("Top", this, "scrollY");
        } else if (anchor == Graphics.BOTTOM) {
            this.logUtil.putF("Bottom", this, "scrollY");
            int diffY = (terrainTiledLayer.getHeight() - displayInfo.getLastHeight());
            this.move(0, diffY);
        } else if (anchor == Graphics.VCENTER) {
            this.logUtil.putF("Center", this, "scrollY");
            int diffY = (terrainTiledLayer.getHeight() - displayInfo.getLastHeight()) / 2;
            this.move(0, diffY);
        } else {
            throw jthrowable(new JException("No Such Anchor Supported"));
        }
    }
    

    void up()
    {
        int y = this.geographicMapInterface.getAllBinaryTiledLayer().getYP() - 10;
        if (this.keepOnMapMinY(y)) {
            this.move(0, -10);
        }
    }
    

    void down()
    {
        int y = -this.geographicMapInterface.getAllBinaryTiledLayer().getYP() + 10;
        if (this.keepOnMapMaxY(y)) {
            this.move(0, 10);
        }
    }
    

    void right()
    {
        int x = this.geographicMapInterface.getAllBinaryTiledLayer().getYP() + 10;
        if (this.keepOnMapMinX(x)) {
            this.move(10, 0);
        }
    }
    

    void left()
    {
        int x = -this.geographicMapInterface.getAllBinaryTiledLayer().getYP() - 10;
        if (this.keepOnMapMaxX(x)) {
            this.move(-10, 0);
        }
    }
    

    void initInputProcessors()
    {
        this.inputProcessorArray[Canvas.UP] = new ScrollMapUpGameInputProcessor(this);
        this.inputProcessorArray[Canvas.DOWN] = new ScrollMapDownGameInputProcessor(this);
        this.inputProcessorArray[Canvas.KEY_NUM9] = new ScrollMapRightGameInputProcessor(this);
        this.inputProcessorArray[Canvas.KEY_NUM7] = new ScrollMapLeftGameInputProcessor(this);
        GameInputProcessorUtil.init_(this.inputProcessorArray);
    }
    

    void processInputKey(int key)
    {
        this.inputProcessorArray[key].processEvent(AllBinaryGameLayerManager.getNullInstance(), GameKeyEvent.NONE);
    }
    

    void processInput(AllBinaryLayerManager layerManager)
    {
        try {
            int size = this.inputList.size();
            int key = 0;
            for (int index = 0; index < size; index++) {
                GameKeyEvent gameKeyEvent = jcast!(GameKeyEvent)(this.inputList.get(index));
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
    

    private int getSpecialHeight()
    {
        AllBinaryTiledLayer terrainTiledLayer = this.geographicMapInterface.getAllBinaryTiledLayer();
        DisplayInfoSingleton displayInfo = DisplayInfoSingleton.getInstance();
        if (terrainTiledLayer.getHeight() > displayInfo.getLastHeight()) {
            return terrainTiledLayer.getHeight() - displayInfo.getLastHeight();
        } else {
            return displayInfo.getLastHeight() - terrainTiledLayer.getHeight() + terrainTiledLayer.getCellHeight();
        }
        return 0;
    }
    

    private int getSpecialWidth()
    {
        AllBinaryTiledLayer terrainTiledLayer = this.geographicMapInterface.getAllBinaryTiledLayer();
        DisplayInfoSingleton displayInfo = DisplayInfoSingleton.getInstance();
        if (terrainTiledLayer.getWidth() > displayInfo.getLastWidth()) {
            return terrainTiledLayer.getWidth() - displayInfo.getLastWidth();
        } else {
            return displayInfo.getLastWidth() - terrainTiledLayer.getWidth() + terrainTiledLayer.getCellWidth();
        }
        return 0;
    }
    

    bool keepOnMapMaxY(int newY)
    {
        int y = this.geographicMapInterface.getAllBinaryTiledLayer().getYP();
        if (y > this.maxBottom + this.border) {
            return false;
        } else {
            return true;
        }
        return false;
    }
    

    bool keepOnMapMinY(int newY)
    {
        int y = this.geographicMapInterface.getAllBinaryTiledLayer().getYP();
        if (y < -this.border) {
            return false;
        } else {
            return true;
        }
        return false;
    }
    

    bool keepOnMapMaxX(int newX)
    {
        int x = this.geographicMapInterface.getAllBinaryTiledLayer().getXP();
        if (x < -this.maxRight - this.border) {
            return false;
        } else {
            return true;
        }
        return false;
    }
    

    bool keepOnMapMinX(int newX)
    {
        int x = this.geographicMapInterface.getAllBinaryTiledLayer().getXP();
        if (x > this.border) {
            return false;
        } else {
            return true;
        }
        return false;
    }
}

