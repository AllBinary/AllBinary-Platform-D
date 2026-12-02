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
module org_allbinary_game_ag_layer_hud_basic_life_LivesHudWidget;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_animation_Animation;
static import org_allbinary_game_ag_life_Life;
static import org_allbinary_game_graphics_hud_BasicHud;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_graphics_displayable_event_DisplayChangeEvent;
static import org_allbinary_graphics_paint_PaintableInterface;

class LivesHudWidget : org_allbinary_game_graphics_hud_BasicHud.BasicHud, org_allbinary_graphics_paint_PaintableInterface.PaintableInterface
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias Life = org_allbinary_game_ag_life_Life.Life;
    alias BasicHud = org_allbinary_game_graphics_hud_BasicHud.BasicHud;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias DisplayChangeEvent = org_allbinary_graphics_displayable_event_DisplayChangeEvent.DisplayChangeEvent;
    alias PaintableInterface = org_allbinary_graphics_paint_PaintableInterface.PaintableInterface;
    private Life lifeInterface;
    private int[] xArray;
    private Animation animationInterface;
    static if (__traits(hasMember, org_allbinary_game_graphics_hud_BasicHud.BasicHud, "updateMeasurement") && __traits(getOverloads, org_allbinary_game_graphics_hud_BasicHud.BasicHud, "updateMeasurement").length > 0) alias updateMeasurement = org_allbinary_game_graphics_hud_BasicHud.BasicHud.updateMeasurement;
    static if (__traits(hasMember, org_allbinary_game_graphics_hud_BasicHud.BasicHud, "onDisplayChangeEvent") && __traits(getOverloads, org_allbinary_game_graphics_hud_BasicHud.BasicHud, "onDisplayChangeEvent").length > 0) alias onDisplayChangeEvent = org_allbinary_game_graphics_hud_BasicHud.BasicHud.onDisplayChangeEvent;
    static if (__traits(hasMember, org_allbinary_game_graphics_hud_BasicHud.BasicHud, "setX") && __traits(getOverloads, org_allbinary_game_graphics_hud_BasicHud.BasicHud, "setX").length > 0) alias setX = org_allbinary_game_graphics_hud_BasicHud.BasicHud.setX;
    

    this(Animation animationInterface, Life lifeInterface, int location, int direction)
    {
        super(location, direction, 2, BasicColorFactory.getInstance().WHITE);
        this.lifeInterface = lifeInterface;
        int size = cast(int) (this.getLifeInterface().getMaxlives());
        this.xArray = new int[](size);
        this.animationInterface = animationInterface;
        this.updateMaxWidth = cast(int) (this.lifeInterface.getMaxlives()) * 16;
        this.updateMaxHeight = 16;
    }
    

    override void updateMeasurement(Graphics graphics)
    {
        super.updateMeasurement(graphics);
        int maxLives = cast(int) (this.getLifeInterface().getMaxlives());
        for (int index = 0; index < maxLives; index++) {
            this.xArray[index] = this.getX() + (index * 16);
        }
    }
    

    override void onDisplayChangeEvent(DisplayChangeEvent displayChangeEvent)
    {
        super.onDisplayChangeEvent(displayChangeEvent);
        this.myFontProcessor = this.updateMyFontProcessor;
    }
    

    override void setX(int x)
    {
        super.setX(x);
        this.myFontProcessor = this.updateMyFontProcessor;
    }
    

    void paint(Graphics graphics)
    {
        this.myFontProcessor.process(graphics);
        for (int index = cast(int) (this.getLifeInterface().get()); --index >= 0; ) {
            this.animationInterface.paintXY(graphics, this.xArray[index], this.getY());
        }
    }
    

    void paintThreed(Graphics graphics)
    {
    }
    

    Life getLifeInterface()
    {
        return this.lifeInterface;
    }
}

