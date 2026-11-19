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
module org_allbinary_game_layer_LayerPlacer;

import jall;
static import java_util_Enumeration;
static import org_allbinary_graphics_GPoint;
static import org_allbinary_graphics_PointFactory;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_layer_LayerInterfaceFactory;
static import org_allbinary_layer_LayerInterfaceVisitor;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_EnumerationUtil;
static import org_allbinary_game_layer_LayerPlacementInterface;
static import org_allbinary_game_layer_LayerPlacementType;
static import org_allbinary_game_layer_LayerPlacementTypeFactory;

class LayerPlacer : JObjectBase
{
    alias Enumeration = java_util_Enumeration.Enumeration;
    alias GPoint = org_allbinary_graphics_GPoint.GPoint;
    alias PointFactory = org_allbinary_graphics_PointFactory.PointFactory;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias LayerInterfaceFactory = org_allbinary_layer_LayerInterfaceFactory.LayerInterfaceFactory;
    alias LayerInterfaceVisitor = org_allbinary_layer_LayerInterfaceVisitor.LayerInterfaceVisitor;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias EnumerationUtil = org_allbinary_util_EnumerationUtil.EnumerationUtil;
    alias LayerPlacementInterface = org_allbinary_game_layer_LayerPlacementInterface.LayerPlacementInterface;
    alias LayerPlacementType = org_allbinary_game_layer_LayerPlacementType.LayerPlacementType;
    alias LayerPlacementTypeFactory = org_allbinary_game_layer_LayerPlacementTypeFactory.LayerPlacementTypeFactory;
    private EnumerationUtil enumerationUtil;
    LayerInterfaceVisitor layerInterfaceVisitor;
    private GPoint dimension;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_LayerPlacer()
{
    this.enumerationUtil = EnumerationUtil.getInstance();
}
    

    this(LayerInterfaceVisitor layerInterfaceVisitor, GPoint dimension)
    {
        this.jfields_LayerPlacer();
        this.layerInterfaceVisitor = layerInterfaceVisitor;
        this.dimension = dimension;
    }
    

    void processList(BasicArrayList list)
    {
        int size = list.size();
        LayerPlacementInterface layerPlacementInterface;
        for (int index = 0; index < size; index++) {
            layerPlacementInterface = jcast!(LayerPlacementInterface)(list.objectArray[index]);
            this.process(layerPlacementInterface);
        }
    }
    

    void process(LayerPlacementInterface layerPlacementInterface)
    {
        GPoint relativePoint = this.getPoint(layerPlacementInterface);
        LayerInterfaceFactory layerInterfaceFactory = LayerInterfaceFactory.getInstance();
        ABHashtable hashtable = layerPlacementInterface.getInstance();
        Enumeration enumeration = hashtable.keys();
        GPoint point;
        ABHashtable layerHashtable;
        int x;
        int y;
        int z;
        AllBinaryLayer layerInterface;
        while (this.enumerationUtil.hasMoreElements(enumeration)) {
            point = jcast!(GPoint)(this.enumerationUtil.nextElement(enumeration));
            layerHashtable = jcast!(ABHashtable)(hashtable.get(point));
            x = point.getX() + relativePoint.getX();
            y = point.getY() + relativePoint.getY();
            z = point.getZ() + relativePoint.getZ();
            layerInterface = layerInterfaceFactory.getNexInstance(layerHashtable, x, y, z);
            this.layerInterfaceVisitor.visit(layerInterface);
        }
    }
    

    GPoint getPoint(LayerPlacementInterface layerPlacementInterface)
    {
        PointFactory pointFactory = PointFactory.getInstance();
        LayerPlacementType layerPlacementType = layerPlacementInterface.getLayerType();
        if (layerPlacementType is LayerPlacementTypeFactory.getInstance().MAP) {
            int width = layerPlacementInterface.getWidth();
            int height = layerPlacementInterface.getHeight();
            int x = ((this.dimension.getX() - width) / 2);
            int y = ((this.dimension.getY() - height) / 2);
            return pointFactory.createXY(x, y);
        } else if (layerPlacementType is LayerPlacementTypeFactory.getInstance().UP) {
            int width = layerPlacementInterface.getWidth();
            int height = layerPlacementInterface.getHeight();
            int x = ((this.dimension.getX() - width) / 2);
            int y = -height;
            return pointFactory.createXY(x, y);
        } else {
            throw jthrowable(new JException("PlacementType Not Recognized"));
        }
        return null;
    }
}

