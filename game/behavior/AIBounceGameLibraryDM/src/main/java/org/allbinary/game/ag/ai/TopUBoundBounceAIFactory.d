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
module org_allbinary_game_ag_ai_TopUBoundBounceAIFactory;

import jall;
static import org_allbinary_ai_ArtificialIntelligenceInterface;
static import org_allbinary_bounds_TopULayerBounds;
static import org_allbinary_game_ai_ArtificialIntelligenceInterfaceFactoryInterface;
static import org_allbinary_game_input_GameInput;
static import org_allbinary_game_physics_velocity_VelocityInterface;
static import org_allbinary_game_physics_velocity_VelocityInterfaceCompositeInterface;
static import org_allbinary_graphics_GPoint;
static import org_allbinary_graphics_PointFactory;
static import org_allbinary_graphics_Rectangle;
static import org_allbinary_graphics_displayable_DisplayInfoSingleton;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_game_ag_ai_BoundBounceAI;
static import org_allbinary_game_ag_ai_ReverseVelocityBoundsVisitor;

class TopUBoundBounceAIFactory : JObjectBase, org_allbinary_game_ai_ArtificialIntelligenceInterfaceFactoryInterface.ArtificialIntelligenceInterfaceFactoryInterface
{
    alias ArtificialIntelligenceInterface = org_allbinary_ai_ArtificialIntelligenceInterface.ArtificialIntelligenceInterface;
    alias TopULayerBounds = org_allbinary_bounds_TopULayerBounds.TopULayerBounds;
    alias ArtificialIntelligenceInterfaceFactoryInterface = org_allbinary_game_ai_ArtificialIntelligenceInterfaceFactoryInterface.ArtificialIntelligenceInterfaceFactoryInterface;
    alias GameInput = org_allbinary_game_input_GameInput.GameInput;
    alias VelocityInterface = org_allbinary_game_physics_velocity_VelocityInterface.VelocityInterface;
    alias VelocityInterfaceCompositeInterface = org_allbinary_game_physics_velocity_VelocityInterfaceCompositeInterface.VelocityInterfaceCompositeInterface;
    alias GPoint = org_allbinary_graphics_GPoint.GPoint;
    alias PointFactory = org_allbinary_graphics_PointFactory.PointFactory;
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    alias DisplayInfoSingleton = org_allbinary_graphics_displayable_DisplayInfoSingleton.DisplayInfoSingleton;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias BoundBounceAI = org_allbinary_game_ag_ai_BoundBounceAI.BoundBounceAI;
    alias ReverseVelocityBoundsVisitor = org_allbinary_game_ag_ai_ReverseVelocityBoundsVisitor.ReverseVelocityBoundsVisitor;
    

    ArtificialIntelligenceInterface getInstance(ABHashtable hashtable, AllBinaryLayer ownerLayerInterface, GameInput gameInput)
    {
        VelocityInterfaceCompositeInterface velocityInterfaceCompositeInterface = jcast!(VelocityInterfaceCompositeInterface)(ownerLayerInterface);
        VelocityInterface velocityInterface = jcast!(VelocityInterface)(velocityInterfaceCompositeInterface.getVelocityProperties());
        int maxDistancePerTick = (velocityInterface.getMaxForwardVelocity() >> velocityInterface.getVelocityXBasicDecimalP().getScaledFactor());
        int halfWidth = ownerLayerInterface.getWidth() * 2 + maxDistancePerTick + 1;
        int halfHeight = ownerLayerInterface.getHeight() * 2 + maxDistancePerTick + 1;
        GPoint point = PointFactory.getInstance().createXY(halfWidth, halfHeight + 60);
        DisplayInfoSingleton displayInfo = DisplayInfoSingleton.getInstance();
        Rectangle rectangle = new Rectangle(point, (displayInfo.getLastWidth() - halfWidth - point.getX()), (displayInfo.getLastHeight() - halfHeight - point.getY()));
        return new BoundBounceAI(ownerLayerInterface, gameInput, new TopULayerBounds(rectangle), new ReverseVelocityBoundsVisitor(ownerLayerInterface));
    }
}

