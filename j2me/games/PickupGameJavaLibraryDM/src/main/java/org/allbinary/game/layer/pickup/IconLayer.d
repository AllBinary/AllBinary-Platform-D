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
module org_allbinary_game_layer_pickup_IconLayer;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_animation_Animation;
static import org_allbinary_animation_NullAnimationFactory;
static import org_allbinary_graphics_PointFactory;
static import org_allbinary_graphics_Rectangle;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_view_ViewPosition;

class IconLayer : org_allbinary_layer_AllBinaryLayer.AllBinaryLayer
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias NullAnimationFactory = org_allbinary_animation_NullAnimationFactory.NullAnimationFactory;
    alias PointFactory = org_allbinary_graphics_PointFactory.PointFactory;
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias ViewPosition = org_allbinary_view_ViewPosition.ViewPosition;
    private Animation animationInterface;
    private static __gshared IconLayer jcell_NULL_ICON_LAYER;
    static ref IconLayer NULL_ICON_LAYER() { jclinit(); return jcell_NULL_ICON_LAYER; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_ICON_LAYER = new IconLayer(NullAnimationFactory.getFactoryInstance().getInstance(0), 0, 0);
}
    static if (__traits(hasMember, org_allbinary_layer_AllBinaryLayer.AllBinaryLayer, "paint") && __traits(getOverloads, org_allbinary_layer_AllBinaryLayer.AllBinaryLayer, "paint").length > 0) alias paint = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer.paint;
    static if (__traits(hasMember, org_allbinary_layer_AllBinaryLayer.AllBinaryLayer, "paintThreed") && __traits(getOverloads, org_allbinary_layer_AllBinaryLayer.AllBinaryLayer, "paintThreed").length > 0) alias paintThreed = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer.paintThreed;
    

    this(Animation animationInterface, int width, int height)
    {
        super(StringUtil.getInstance().EMPTY_STRING, new Rectangle(PointFactory.getInstance().ZERO_ZERO, width, height), ViewPosition.getInstanceD());
        this.animationInterface = animationInterface;
    }
    

    override void paint(Graphics graphics)
    {
        this.animationInterface.paintXY(graphics, this.x, this.y);
    }
    

    override void paintThreed(Graphics graphics)
    {
        this.animationInterface.paintThreedXYZ(graphics, this.x, this.y, this.z);
    }
    

    Animation getAnimationInterface()
    {
        return this.animationInterface;
    }
}

