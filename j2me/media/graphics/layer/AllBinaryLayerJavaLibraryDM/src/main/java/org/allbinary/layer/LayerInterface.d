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
module org_allbinary_layer_LayerInterface;

import jall;
static import org_allbinary_game_identification_GroupInterfaceCompositeInterface;
static import org_allbinary_graphics_paint_PaintableInterface;
static import org_allbinary_layer_NamedInterface;
static import org_allbinary_layer_PositionInterface;

interface LayerInterface : JObject, org_allbinary_layer_NamedInterface.NamedInterface, org_allbinary_graphics_paint_PaintableInterface.PaintableInterface, org_allbinary_game_identification_GroupInterfaceCompositeInterface.GroupInterfaceCompositeInterface, org_allbinary_layer_PositionInterface.PositionInterface
{
    alias GroupInterfaceCompositeInterface = org_allbinary_game_identification_GroupInterfaceCompositeInterface.GroupInterfaceCompositeInterface;
    alias PaintableInterface = org_allbinary_graphics_paint_PaintableInterface.PaintableInterface;
    alias NamedInterface = org_allbinary_layer_NamedInterface.NamedInterface;
    alias PositionInterface = org_allbinary_layer_PositionInterface.PositionInterface;
    int getHeight();
    int getWidth();
    int getHalfHeight();
    int getHalfWidth();
    int getXP();
    int getYP();
    int getZP();
    int getX2();
    int getY2();
    int getZ2();
    bool isVisible();
    void moveDXYZ(int dx, int dy, int dz);
    void setVisible(bool visible);
    bool implmentsTickableInterface();
    bool implmentsCollidableInterface();
    bool implmentsGameInputInterface();
    bool implmentsArtificialIntelligenceCompositeInterface();
    int getType();
}

