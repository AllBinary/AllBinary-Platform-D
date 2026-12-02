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
module org_allbinary_game_ag_layer_pickup_health_HealLayer;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_game_health_HealthInterface;
static import org_allbinary_game_health_HealthVisitorInterface;
static import org_allbinary_graphics_PointFactory;
static import org_allbinary_graphics_Rectangle;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_view_ViewPosition;

class HealLayer : org_allbinary_layer_AllBinaryLayer.AllBinaryLayer, org_allbinary_game_health_HealthVisitorInterface.HealthVisitorInterface
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias HealthInterface = org_allbinary_game_health_HealthInterface.HealthInterface;
    alias HealthVisitorInterface = org_allbinary_game_health_HealthVisitorInterface.HealthVisitorInterface;
    alias PointFactory = org_allbinary_graphics_PointFactory.PointFactory;
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias ViewPosition = org_allbinary_view_ViewPosition.ViewPosition;
    static if (__traits(hasMember, org_allbinary_layer_AllBinaryLayer.AllBinaryLayer, "paint") && __traits(getOverloads, org_allbinary_layer_AllBinaryLayer.AllBinaryLayer, "paint").length > 0) alias paint = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer.paint;
    

    this()
    {
        super(StringUtil.getInstance().EMPTY_STRING, new Rectangle(PointFactory.getInstance().ZERO_ZERO, 0, 0), ViewPosition.getInstanceD());
    }
    

    override void paint(Graphics graphics)
    {
    }
    

    void visit(HealthInterface healthInterface)
    {
        if (healthInterface.isAlive()) {
            healthInterface.healMax();
        } else {
            this.logUtil.putF("Heal attempt on dead: Does not currently occur", this, "visit");
        }
    }
}

