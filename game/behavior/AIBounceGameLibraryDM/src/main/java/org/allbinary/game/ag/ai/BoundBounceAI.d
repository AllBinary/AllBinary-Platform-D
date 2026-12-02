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
module org_allbinary_game_ag_ai_BoundBounceAI;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_bounds_BoundsVisitorInterface;
static import org_allbinary_bounds_LayerBounds;
static import org_allbinary_game_ai_BasicAI;
static import org_allbinary_game_input_GameInput;
static import org_allbinary_graphics_Rectangle;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_layer_AllBinaryLayerManager;

class BoundBounceAI : org_allbinary_game_ai_BasicAI.BasicAI
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias BoundsVisitorInterface = org_allbinary_bounds_BoundsVisitorInterface.BoundsVisitorInterface;
    alias LayerBounds = org_allbinary_bounds_LayerBounds.LayerBounds;
    alias BasicAI = org_allbinary_game_ai_BasicAI.BasicAI;
    alias GameInput = org_allbinary_game_input_GameInput.GameInput;
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    int currentRelativeAngle = 0;
    private LayerBounds layerBounds;
    private BoundsVisitorInterface boundsVisitorInterface;
    static if (__traits(hasMember, org_allbinary_game_ai_BasicAI.BasicAI, "processAI") && __traits(getOverloads, org_allbinary_game_ai_BasicAI.BasicAI, "processAI").length > 0) alias processAI = org_allbinary_game_ai_BasicAI.BasicAI.processAI;
    

    this(AllBinaryLayer ownerLayerInterface, GameInput gameInput, LayerBounds layerBounds, BoundsVisitorInterface boundsVisitorInterface)
    {
        super(ownerLayerInterface, gameInput);
        this.layerBounds = layerBounds;
        this.boundsVisitorInterface = boundsVisitorInterface;
    }
    

    void paint(Graphics graphics)
    {
        Rectangle rectange = this.layerBounds.getRectangleP();
        graphics.drawRect(rectange.getPoint().getX(), rectange.getPoint().getY(), rectange.getWidth(), rectange.getHeight());
    }
    

    override void processAI(AllBinaryLayerManager allBinaryLayerManager)
    {
        this.layerBounds.visit(this.boundsVisitorInterface);
    }
}

