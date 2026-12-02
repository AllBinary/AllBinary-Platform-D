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
module org_allbinary_game_paint_BasicGameDemoPaintable;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_graphics_paint_NullPaintable;
static import org_allbinary_graphics_paint_Paintable;
static import org_allbinary_graphics_paint_StatePaintable;

class BasicGameDemoPaintable : org_allbinary_graphics_paint_StatePaintable.StatePaintable
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias NullPaintable = org_allbinary_graphics_paint_NullPaintable.NullPaintable;
    alias Paintable = org_allbinary_graphics_paint_Paintable.Paintable;
    alias StatePaintable = org_allbinary_graphics_paint_StatePaintable.StatePaintable;
    private Paintable mainDemoStatePaintable;
    private Paintable ownershipPaintable;
    private Paintable helpPaintableInterface;
    private Paintable currentStatePaintable;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_BasicGameDemoPaintable()
{
    this.currentStatePaintable = NullPaintable.getInstance();
}
    static if (__traits(hasMember, org_allbinary_graphics_paint_StatePaintable.StatePaintable, "setState") && __traits(getOverloads, org_allbinary_graphics_paint_StatePaintable.StatePaintable, "setState").length > 0) alias setState = org_allbinary_graphics_paint_StatePaintable.StatePaintable.setState;
    static if (__traits(hasMember, org_allbinary_graphics_paint_StatePaintable.StatePaintable, "paint") && __traits(getOverloads, org_allbinary_graphics_paint_StatePaintable.StatePaintable, "paint").length > 0) alias paint = org_allbinary_graphics_paint_StatePaintable.StatePaintable.paint;
    

    this(Paintable mainDemoStatePaintable, Paintable ownershipPaintable, Paintable helpPaintableInterface)
    {
        this.jfields_BasicGameDemoPaintable();
        this.mainDemoStatePaintable = mainDemoStatePaintable;
        this.setCurrentStatePaintable(NullPaintable.getInstance());
        this.ownershipPaintable = ownershipPaintable;
        this.helpPaintableInterface = helpPaintableInterface;
    }
    

    override void setState(int state)
    {
        if (state == 0) {
            this.setCurrentStatePaintable(this.getMainDemoStatePaintable());
        } else if (state == 1) {
            this.setCurrentStatePaintable(this.helpPaintableInterface);
        } else {
            this.setCurrentStatePaintable(this.ownershipPaintable);
        }
    }
    

    override void paint(Graphics graphics)
    {
        this.getCurrentStatePaintable().paint(graphics);
    }
    

    Paintable getHelpPaintableInterface()
    {
        return this.helpPaintableInterface;
    }
    

    void setCurrentStatePaintable(Paintable currentStatePaintable)
    {
        this.currentStatePaintable = currentStatePaintable;
    }
    

    Paintable getCurrentStatePaintable()
    {
        return this.currentStatePaintable;
    }
    

    Paintable getMainDemoStatePaintable()
    {
        return this.mainDemoStatePaintable;
    }
}

