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
module org_allbinary_game_graphics_hud_HudGraphicsPosition;

import jall;
static import org_allbinary_graphics_GPoint;
static import org_allbinary_graphics_PointFactory;

class HudGraphicsPosition : JObjectBase
{
    alias GPoint = org_allbinary_graphics_GPoint.GPoint;
    alias PointFactory = org_allbinary_graphics_PointFactory.PointFactory;
    private int anchor;
    private GPoint point;
    private static __gshared HudGraphicsPosition jcell_NULL_HUD_GRAPHICS_POSITION;
    static ref HudGraphicsPosition NULL_HUD_GRAPHICS_POSITION() { jclinit(); return jcell_NULL_HUD_GRAPHICS_POSITION; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_HUD_GRAPHICS_POSITION = new HudGraphicsPosition(PointFactory.getInstance().ZERO_ZERO, 9);
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_HudGraphicsPosition()
{
    this.point = PointFactory.getInstance().ZERO_ZERO;
}
    

    this(GPoint point, int anchor)
    {
        this.jfields_HudGraphicsPosition();
        this.setAnchor(anchor);
        this.setPoint(point);
    }
    

    int getAnchor()
    {
        return this.anchor;
    }
    

    private void setAnchor(int anchor)
    {
        this.anchor = anchor;
    }
    

    GPoint getPoint()
    {
        return this.point;
    }
    

    void setPoint(GPoint point)
    {
        this.point = point;
    }
}

