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
module org_allbinary_game_ag_life_HealthIncludingLifeBar;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_game_health_Health;
static import org_allbinary_game_health_HealthBarAnimation;
static import org_allbinary_game_health_HealthBarTwodAnimation;
static import org_allbinary_game_health_HealthInterface;
static import org_allbinary_game_health_HealthListenerInterface;
static import org_allbinary_graphics_paint_Paintable;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_game_ag_life_Life;

class HealthIncludingLifeBar : org_allbinary_graphics_paint_Paintable.Paintable, org_allbinary_game_health_HealthListenerInterface.HealthListenerInterface
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Health = org_allbinary_game_health_Health.Health;
    alias HealthBarAnimation = org_allbinary_game_health_HealthBarAnimation.HealthBarAnimation;
    alias HealthBarTwodAnimation = org_allbinary_game_health_HealthBarTwodAnimation.HealthBarTwodAnimation;
    alias HealthInterface = org_allbinary_game_health_HealthInterface.HealthInterface;
    alias HealthListenerInterface = org_allbinary_game_health_HealthListenerInterface.HealthListenerInterface;
    alias Paintable = org_allbinary_graphics_paint_Paintable.Paintable;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias Life = org_allbinary_game_ag_life_Life.Life;
    private HealthBarAnimation animationInterface;
    private Life life;
    private HealthInterface healthInterface;
    AllBinaryLayer allbinaryLayer;
    static if (__traits(hasMember, org_allbinary_graphics_paint_Paintable.Paintable, "paint") && __traits(getOverloads, org_allbinary_graphics_paint_Paintable.Paintable, "paint").length > 0) alias paint = org_allbinary_graphics_paint_Paintable.Paintable.paint;
    static if (__traits(hasMember, org_allbinary_graphics_paint_Paintable.Paintable, "paintThreed") && __traits(getOverloads, org_allbinary_graphics_paint_Paintable.Paintable, "paintThreed").length > 0) alias paintThreed = org_allbinary_graphics_paint_Paintable.Paintable.paintThreed;
    

    static HealthIncludingLifeBar createHealthIncludingLifeBar(AllBinaryLayer layerInterface, Life life, Health healthInterface, int location, int direction)
    {
        return new HealthIncludingLifeBar(layerInterface, life, healthInterface, new HealthBarTwodAnimation(layerInterface, location), direction);
    }
    

    this(AllBinaryLayer layerInterface, Life life, Health healthInterface, HealthBarAnimation animationInterface, int direction)
    {
        this.allbinaryLayer = layerInterface;
        this.animationInterface = animationInterface;
        this.life = life;
        this.healthInterface = healthInterface;
        this.healthInterface.addListener(this);
        this.onHealthChange();
    }
    

    void onHealthChange()
    {
        this.animationInterface.onHealthChange(((this.healthInterface.getHealth() + (this.healthInterface.getMaxHealth() * cast(int) (this.life.get()))) * this.allbinaryLayer.getWidth()) / (this.healthInterface.getMaxHealth() + (this.healthInterface.getMaxHealth() * cast(int) (this.life.getStartLives()))));
    }
    

    override void paint(Graphics graphics)
    {
        this.animationInterface.paintXY(graphics, 0, 0);
    }
    

    override void paintThreed(Graphics graphics)
    {
        this.animationInterface.paintThreedXYZ(graphics, 0, 0, 0);
    }
}

