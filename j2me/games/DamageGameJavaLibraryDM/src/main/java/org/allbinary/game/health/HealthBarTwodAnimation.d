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
module org_allbinary_game_health_HealthBarTwodAnimation;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_game_health_HealthBarAnimation;

class HealthBarTwodAnimation : org_allbinary_game_health_HealthBarAnimation.HealthBarAnimation
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias HealthBarAnimation = org_allbinary_game_health_HealthBarAnimation.HealthBarAnimation;
    static if (__traits(hasMember, org_allbinary_game_health_HealthBarAnimation.HealthBarAnimation, "paintXY") && __traits(getOverloads, org_allbinary_game_health_HealthBarAnimation.HealthBarAnimation, "paintXY").length > 0) alias paintXY = org_allbinary_game_health_HealthBarAnimation.HealthBarAnimation.paintXY;
    

    this(AllBinaryLayer layerInterface, int location)
    {
        super(layerInterface, location);
    }
    

    override void paintXY(Graphics graphics, int x, int y)
    {
        int ax = this.allbinaryLayer.getViewPosition().getX();
        this.basicSetColorUtil.setBasicColorP3(graphics, this.basicColor, this.colorP);
        graphics.fillRect(ax, this.getY() - 1, this.x2, this.thickness);
    }
}

