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
module org_allbinary_game_layer_geographic_map_ImageMiniMapLayer;

import jall;
static import javax_microedition_lcdui_Graphics;
static import javax_microedition_lcdui_Image;
static import javax_microedition_lcdui_NullImage;
static import org_allbinary_graphics_Anchor;
static import org_allbinary_image_PaintableToImageUtil;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;
static import org_allbinary_view_ViewPositionBase;
static import org_allbinary_game_layer_geographic_map_MiniMapLayer;

class ImageMiniMapLayer : org_allbinary_game_layer_geographic_map_MiniMapLayer.MiniMapLayer
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Image = javax_microedition_lcdui_Image.Image;
    alias NullImage = javax_microedition_lcdui_NullImage.NullImage;
    alias Anchor = org_allbinary_graphics_Anchor.Anchor;
    alias PaintableToImageUtil = org_allbinary_image_PaintableToImageUtil.PaintableToImageUtil;
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    alias ViewPositionBase = org_allbinary_view_ViewPositionBase.ViewPositionBase;
    alias MiniMapLayer = org_allbinary_game_layer_geographic_map_MiniMapLayer.MiniMapLayer;
    private Image image;
    private int anchor;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ImageMiniMapLayer()
{
    this.image = NullImage.NULL_IMAGE;
    this.anchor = Anchor.TOP_LEFT;
}
    static if (__traits(hasMember, org_allbinary_game_layer_geographic_map_MiniMapLayer.MiniMapLayer, "init_") && __traits(getOverloads, org_allbinary_game_layer_geographic_map_MiniMapLayer.MiniMapLayer, "init_").length > 0) alias init_ = org_allbinary_game_layer_geographic_map_MiniMapLayer.MiniMapLayer.init_;
    static if (__traits(hasMember, org_allbinary_game_layer_geographic_map_MiniMapLayer.MiniMapLayer, "paint") && __traits(getOverloads, org_allbinary_game_layer_geographic_map_MiniMapLayer.MiniMapLayer, "paint").length > 0) alias paint = org_allbinary_game_layer_geographic_map_MiniMapLayer.MiniMapLayer.paint;
    

    this(BasicGeographicMap geographicMapInterface, ViewPositionBase viewPosition)
    {
        super(geographicMapInterface, viewPosition);
        this.jfields_ImageMiniMapLayer();
    }
    

    override void init_()
    {
        int aWidth = this.allBinaryTiledLayer.getWidth();
        int aHeight = this.allBinaryTiledLayer.getHeight();
        this.image = PaintableToImageUtil.getImage(this.allBinaryTiledLayer, aWidth, aHeight);
    }
    

    override void paint(Graphics graphics)
    {
        graphics.drawImage(this.image, this.x, this.y, this.anchor);
        this.paintDots(graphics);
    }
}

