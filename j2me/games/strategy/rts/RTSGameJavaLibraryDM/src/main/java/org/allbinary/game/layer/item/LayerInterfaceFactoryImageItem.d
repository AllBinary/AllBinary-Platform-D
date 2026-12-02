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
module org_allbinary_game_layer_item_LayerInterfaceFactoryImageItem;

import jall;
static import javax_microedition_lcdui_Graphics;
static import javax_microedition_lcdui_Image;
static import org_allbinary_graphics_form_item_ABCustomImageItem;
static import org_allbinary_animation_Animation;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_layer_LayerInterfaceFactoryInterface;

class LayerInterfaceFactoryImageItem : org_allbinary_graphics_form_item_ABCustomImageItem.ABCustomImageItem
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Image = javax_microedition_lcdui_Image.Image;
    alias ABCustomImageItem = org_allbinary_graphics_form_item_ABCustomImageItem.ABCustomImageItem;
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias LayerInterfaceFactoryInterface = org_allbinary_layer_LayerInterfaceFactoryInterface.LayerInterfaceFactoryInterface;
    private Animation[] animationArray;
    private LayerInterfaceFactoryInterface layerInterfaceFactoryInterface;
    static if (__traits(hasMember, org_allbinary_graphics_form_item_ABCustomImageItem.ABCustomImageItem, "paintXY") && __traits(getOverloads, org_allbinary_graphics_form_item_ABCustomImageItem.ABCustomImageItem, "paintXY").length > 0) alias paintXY = org_allbinary_graphics_form_item_ABCustomImageItem.ABCustomImageItem.paintXY;
    

    this(string label, Image img, int layout, string altText, BasicColor basicColor, Animation[] animationArray, LayerInterfaceFactoryInterface layerInterfaceFactoryInterface)
    {
        super(label, img, layout, altText, basicColor, 0);
        this.animationArray = animationArray;
        this.layerInterfaceFactoryInterface = layerInterfaceFactoryInterface;
    }
    

    LayerInterfaceFactoryInterface getLayerInterfaceFactoryInterface()
    {
        return this.layerInterfaceFactoryInterface;
    }
    

    override void paintXY(Graphics graphics, int x, int y)
    {
        super.paintXY(graphics, x, y);
        for (int index = cast(int) this.animationArray.length; --index >= 0; ) {
            this.animationArray[index].paintXY(graphics, x, y);
        }
    }
}

