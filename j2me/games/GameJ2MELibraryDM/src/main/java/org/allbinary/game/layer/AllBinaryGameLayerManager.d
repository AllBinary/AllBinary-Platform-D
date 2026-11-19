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
module org_allbinary_game_layer_AllBinaryGameLayerManager;

import jall;
static import org_allbinary_game_GameInfo;
static import org_allbinary_game_input_NullPlayerGameInputComposite;
static import org_allbinary_game_input_PlayerGameInputCompositeInterface;
static import org_allbinary_graphics_ItemColorFactory;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_layer_LayerProcessor;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_math_SmallIntegerSingletonFactory;
static import org_allbinary_util_BasicArrayList;

class AllBinaryGameLayerManager : org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager
{
    alias GameInfo = org_allbinary_game_GameInfo.GameInfo;
    alias NullPlayerGameInputComposite = org_allbinary_game_input_NullPlayerGameInputComposite.NullPlayerGameInputComposite;
    alias PlayerGameInputCompositeInterface = org_allbinary_game_input_PlayerGameInputCompositeInterface.PlayerGameInputCompositeInterface;
    alias ItemColorFactory = org_allbinary_graphics_ItemColorFactory.ItemColorFactory;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias LayerProcessor = org_allbinary_layer_LayerProcessor.LayerProcessor;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias SmallIntegerSingletonFactory = org_allbinary_logic_math_SmallIntegerSingletonFactory.SmallIntegerSingletonFactory;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    private BasicColor backgroundBasicColor;
    private BasicColor foregroundBasicColor;
    private GameInfo gameInfo;
    private PlayerGameInputCompositeInterface playerGameInputCompositeInterface;
    private static __gshared JObject jcell_NULL_ALLBINARY_LAYER_MANAGER;
    private static ref JObject NULL_ALLBINARY_LAYER_MANAGER() { jclinit(); return jcell_NULL_ALLBINARY_LAYER_MANAGER; }
    private static __gshared Integer jcell_ID;
    static ref Integer ID() { jclinit(); return jcell_ID; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_ALLBINARY_LAYER_MANAGER = NullUtil.getInstance().NULL_OBJECT;
    jcell_ID = SmallIntegerSingletonFactory.getInstance().getAt(22);
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_AllBinaryGameLayerManager()
{
    this.playerGameInputCompositeInterface = NullPlayerGameInputComposite.NULL_PLAYER_GAME_INPUT_COMPOSITE;
}
    

    static AllBinaryGameLayerManager getNullInstance()
    {
        if (AllBinaryGameLayerManager.NULL_ALLBINARY_LAYER_MANAGER is NullUtil.getInstance().NULL_OBJECT) {
            AllBinaryGameLayerManager.NULL_ALLBINARY_LAYER_MANAGER = new AllBinaryGameLayerManager(BasicColorFactory.getInstance().BLACK, BasicColorFactory.getInstance().WHITE, GameInfo.NONE);
        }
        return jcast!(AllBinaryGameLayerManager)(AllBinaryGameLayerManager.NULL_ALLBINARY_LAYER_MANAGER);
    }
    

    this(BasicColor backgroundBasicColor, BasicColor foregroundBasicColor, GameInfo gameInfo)
    {
        this.jfields_AllBinaryGameLayerManager();
        this.backgroundBasicColor = backgroundBasicColor;
        this.foregroundBasicColor = foregroundBasicColor;
        ItemColorFactory itemColorFactory = ItemColorFactory.getInstance();
        itemColorFactory.INVERT_PAINT = this.backgroundBasicColor.intValue();
        itemColorFactory.PAINT = this.foregroundBasicColor.intValue();
        this.gameInfo = gameInfo;
    }
    

    AllBinaryLayerManager getLayerManager()
    {
        return this;
    }
    

    void init_()
    {
    }
    

    BasicColor getBackgroundBasicColor()
    {
        return this.backgroundBasicColor;
    }
    

    void setBackgroundBasicColor(BasicColor backgroundBasicColor)
    {
        this.backgroundBasicColor = backgroundBasicColor;
        ItemColorFactory.getInstance().INVERT_PAINT = this.backgroundBasicColor.intValue();
    }
    

    BasicColor getForegroundBasicColor()
    {
        return this.foregroundBasicColor;
    }
    

    void setForegroundBasicColor(BasicColor foregroundBasicColor)
    {
        this.foregroundBasicColor = foregroundBasicColor;
        ItemColorFactory.getInstance().PAINT = this.foregroundBasicColor.intValue();
    }
    

    GameInfo getGameInfo()
    {
        return this.gameInfo;
    }
    

    void setGameInfo(GameInfo gameInfo)
    {
        this.gameInfo = gameInfo;
    }
    

    void setLayerProcessorList(BasicArrayList list)
    {
        LayerProcessor[] layerProcessorInterfaceArray = new LayerProcessor[](list.size());
        int size = cast(int) layerProcessorInterfaceArray.length;
        for (int index = 0; index < size; index++) {
            layerProcessorInterfaceArray[index] = jcast!(LayerProcessor)(list.objectArray[index]);
        }
        this.setLayerProcessorArray(layerProcessorInterfaceArray);
    }
    

    void setPlayerGameInputCompositeInterface(PlayerGameInputCompositeInterface playerGameInputCompositeInterface)
    {
        this.playerGameInputCompositeInterface = playerGameInputCompositeInterface;
    }
    

    PlayerGameInputCompositeInterface getPlayerGameInputCompositeInterface()
    {
        return this.playerGameInputCompositeInterface;
    }
}

