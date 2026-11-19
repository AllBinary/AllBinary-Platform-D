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
module org_allbinary_math_LayerDistanceUtil;

import jall;
static import org_allbinary_graphics_GPoint;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_logic_math_MathUtil;

class LayerDistanceUtil : JObjectBase
{
    alias GPoint = org_allbinary_graphics_GPoint.GPoint;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias MathUtil = org_allbinary_logic_math_MathUtil.MathUtil;
    private MathUtil mathUtil;
    private static __gshared LayerDistanceUtil jcell_instance;
    private static ref LayerDistanceUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new LayerDistanceUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_LayerDistanceUtil()
{
    this.mathUtil = MathUtil.getInstance();
}

this()
{
    this.jfields_LayerDistanceUtil();
}
    

    static LayerDistanceUtil getInstance()
    {
        return LayerDistanceUtil.instance;
    }
    

    int getDistance(AllBinaryLayer layerInterface, AllBinaryLayer layerInterface2)
    {
        int dx = (layerInterface.getXP() + layerInterface.getHalfWidth()) - (layerInterface2.getXP() + layerInterface2.getHalfWidth());
        int dy = (layerInterface.getYP() + layerInterface.getHalfHeight()) - (layerInterface2.getYP() + layerInterface2.getHalfHeight());
        return this.mathUtil.sqrt((dx * dx) + (dy * dy));
    }
    

    int getDistance3D(AllBinaryLayer layerInterface, AllBinaryLayer layerInterface2)
    {
        int dx = (layerInterface.getXP() + layerInterface.getHalfWidth()) - (layerInterface2.getXP() + layerInterface2.getHalfWidth());
        int dy = (layerInterface.getYP() + layerInterface.getHalfHeight()) - (layerInterface2.getYP() + layerInterface2.getHalfHeight());
        int dz = (layerInterface.getZP() + layerInterface.getHalfDepth()) - (layerInterface2.getZP() + layerInterface2.getHalfDepth());
        return this.mathUtil.sqrt((dx * dx) + (dy * dy) + (dz * dz));
    }
    

    int getDistanceAt(AllBinaryLayer layerInterface, GPoint point)
    {
        int dx = layerInterface.getXP() - point.getX();
        int dy = layerInterface.getYP() - point.getY();
        return this.mathUtil.sqrt((dx * dx) + (dy * dy));
    }
}

