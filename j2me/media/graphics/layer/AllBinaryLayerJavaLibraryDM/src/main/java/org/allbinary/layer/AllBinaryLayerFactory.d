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
module org_allbinary_layer_AllBinaryLayerFactory;

import jall;
static import org_allbinary_graphics_Rectangle;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_view_ViewPosition;
static import org_allbinary_layer_AllBinaryLayerFactoryInterface;
static import org_allbinary_layer_AllBinaryLayer;

class AllBinaryLayerFactory : JObjectBase, org_allbinary_layer_AllBinaryLayerFactoryInterface.AllBinaryLayerFactoryInterface
{
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias ViewPosition = org_allbinary_view_ViewPosition.ViewPosition;
    alias AllBinaryLayerFactoryInterface = org_allbinary_layer_AllBinaryLayerFactoryInterface.AllBinaryLayerFactoryInterface;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    private Rectangle rectangle;
    

    this(Rectangle rectangle)
    {
        this.rectangle = rectangle;
    }
    

    AllBinaryLayer getInstance()
    {
        return new AllBinaryLayer(StringUtil.getInstance().EMPTY_STRING, this.rectangle, ViewPosition.getInstanceD());
    }
}

