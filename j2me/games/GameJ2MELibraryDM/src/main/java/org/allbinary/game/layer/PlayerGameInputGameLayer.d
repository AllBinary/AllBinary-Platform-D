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
module org_allbinary_game_layer_PlayerGameInputGameLayer;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_game_input_PlayerGameInput;
static import org_allbinary_game_input_PlayerGameInputCompositeInterface;
static import org_allbinary_graphics_PointFactory;
static import org_allbinary_graphics_Rectangle;
static import org_allbinary_graphics_displayable_CanvasStrings;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_view_StaticViewPosition;
static import org_allbinary_game_layer_AllBinaryGameLayer;

class PlayerGameInputGameLayer : org_allbinary_game_layer_AllBinaryGameLayer.AllBinaryGameLayer, org_allbinary_game_input_PlayerGameInputCompositeInterface.PlayerGameInputCompositeInterface
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias PlayerGameInput = org_allbinary_game_input_PlayerGameInput.PlayerGameInput;
    alias PlayerGameInputCompositeInterface = org_allbinary_game_input_PlayerGameInputCompositeInterface.PlayerGameInputCompositeInterface;
    alias PointFactory = org_allbinary_graphics_PointFactory.PointFactory;
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    alias CanvasStrings = org_allbinary_graphics_displayable_CanvasStrings.CanvasStrings;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias StaticViewPosition = org_allbinary_view_StaticViewPosition.StaticViewPosition;
    alias AllBinaryGameLayer = org_allbinary_game_layer_AllBinaryGameLayer.AllBinaryGameLayer;
    private PlayerGameInput playerGameInput;
    static if (__traits(hasMember, org_allbinary_game_layer_AllBinaryGameLayer.AllBinaryGameLayer, "processInput") && __traits(getOverloads, org_allbinary_game_layer_AllBinaryGameLayer.AllBinaryGameLayer, "processInput").length > 0) alias processInput = org_allbinary_game_layer_AllBinaryGameLayer.AllBinaryGameLayer.processInput;
    static if (__traits(hasMember, org_allbinary_game_layer_AllBinaryGameLayer.AllBinaryGameLayer, "paint") && __traits(getOverloads, org_allbinary_game_layer_AllBinaryGameLayer.AllBinaryGameLayer, "paint").length > 0) alias paint = org_allbinary_game_layer_AllBinaryGameLayer.AllBinaryGameLayer.paint;
    

    this(int playerInputId)
    {
        super(StringUtil.getInstance().EMPTY_STRING, new Rectangle(PointFactory.getInstance().ZERO_ZERO, 0, 0), new StaticViewPosition(0, 0, 0));
        this.playerGameInput = new PlayerGameInput(this.getGameKeyEventList(), new BasicArrayListD(), playerInputId);
        CanvasStrings canvasStrings = CanvasStrings.getInstance();
        this.logUtil.putF("Danger Danger Danger: Should Not Be Called Except For Testing Input", this, canvasStrings.PAINT);
    }
    

    PlayerGameInput getPlayerGameInput()
    {
        return this.playerGameInput;
    }
    

    void initInputProcessors()
    {
    }
    

    override void processInput(AllBinaryLayerManager myManager)
    {
    }
    

    override void paint(Graphics graphics)
    {
    }
}

