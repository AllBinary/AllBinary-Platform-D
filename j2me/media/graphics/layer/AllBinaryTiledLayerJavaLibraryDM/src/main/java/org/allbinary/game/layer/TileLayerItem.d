/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
module org_allbinary_game_layer_TileLayerItem;

import jall;
static import javax_microedition_lcdui_Graphics;
static import javax_microedition_lcdui_Screen;
static import org_allbinary_graphics_form_item_ABCustomItem;
static import org_allbinary_graphics_form_item_ABCustomItemInterface;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_game_layer_AllBinaryTiledLayer;

class TileLayerItem : org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem, org_allbinary_graphics_form_item_ABCustomItemInterface.ABCustomItemInterface
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Screen = javax_microedition_lcdui_Screen.Screen;
    alias ABCustomItem = org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem;
    alias ABCustomItemInterface = org_allbinary_graphics_form_item_ABCustomItemInterface.ABCustomItemInterface;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias AllBinaryTiledLayer = org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer;
    private AllBinaryTiledLayer tiledLayer;
    static if (__traits(hasMember, org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem, "setOwner") && __traits(getOverloads, org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem, "setOwner").length > 0) alias setOwner = org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem.setOwner;
    static if (__traits(hasMember, org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem, "getMinimumWidth") && __traits(getOverloads, org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem, "getMinimumWidth").length > 0) alias getMinimumWidth = org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem.getMinimumWidth;
    static if (__traits(hasMember, org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem, "getMinimumHeight") && __traits(getOverloads, org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem, "getMinimumHeight").length > 0) alias getMinimumHeight = org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem.getMinimumHeight;
    static if (__traits(hasMember, org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem, "getMinContentHeight") && __traits(getOverloads, org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem, "getMinContentHeight").length > 0) alias getMinContentHeight = org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem.getMinContentHeight;
    static if (__traits(hasMember, org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem, "getMinContentWidth") && __traits(getOverloads, org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem, "getMinContentWidth").length > 0) alias getMinContentWidth = org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem.getMinContentWidth;
    static if (__traits(hasMember, org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem, "getPrefContentHeight") && __traits(getOverloads, org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem, "getPrefContentHeight").length > 0) alias getPrefContentHeight = org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem.getPrefContentHeight;
    static if (__traits(hasMember, org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem, "getPrefContentWidth") && __traits(getOverloads, org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem, "getPrefContentWidth").length > 0) alias getPrefContentWidth = org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem.getPrefContentWidth;
    static if (__traits(hasMember, org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem, "paintXY") && __traits(getOverloads, org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem, "paintXY").length > 0) alias paintXY = org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem.paintXY;
    static if (__traits(hasMember, org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem, "paintUnselected") && __traits(getOverloads, org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem, "paintUnselected").length > 0) alias paintUnselected = org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem.paintUnselected;
    static if (__traits(hasMember, org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem, "getLabel") && __traits(getOverloads, org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem, "getLabel").length > 0) alias getLabel = org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem.getLabel;
    

    this(string label, AllBinaryTiledLayer tiledLayer, int layout, string altText, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
    {
        super(label, backgroundBasicColor, foregroundBasicColor);
        this.tiledLayer = tiledLayer;
    }
    

    override void setOwner(Screen owner)
    {
    }
    

    override int getMinimumWidth()
    {
        return this.tiledLayer.getWidth();
    }
    

    override int getMinimumHeight()
    {
        return this.tiledLayer.getHeight();
    }
    

    mixin((__traits(hasMember, org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem, "getMinContentHeight") ? "override " : "") ~ q{int getMinContentHeight()
    {
        return this.tiledLayer.getHeight();
    }});
    

    mixin((__traits(hasMember, org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem, "getMinContentWidth") ? "override " : "") ~ q{int getMinContentWidth()
    {
        return this.tiledLayer.getWidth();
    }});
    

    mixin((__traits(hasMember, org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem, "getPrefContentHeight") ? "override " : "") ~ q{int getPrefContentHeight(int width)
    {
        return this.tiledLayer.getHeight();
    }});
    

    mixin((__traits(hasMember, org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem, "getPrefContentWidth") ? "override " : "") ~ q{int getPrefContentWidth(int height)
    {
        return this.tiledLayer.getWidth();
    }});
    

    override void paintXY(Graphics graphics, int x, int y)
    {
        this.tiledLayer.setPosition(x, y, this.tiledLayer.getZP());
        this.tiledLayer.paint(graphics);
    }
    

    override void paintUnselected(Graphics graphics, int x, int y)
    {
    }
    

    override string getLabel()
    {
        return super.getLabel();
    }
}

