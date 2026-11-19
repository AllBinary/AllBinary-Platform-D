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
module org_allbinary_graphics_Line;

import jall;
static import org_allbinary_graphics_GPoint;
static import org_allbinary_graphics_PointFactory;

class Line : JObjectBase
{
    alias GPoint = org_allbinary_graphics_GPoint.GPoint;
    alias PointFactory = org_allbinary_graphics_PointFactory.PointFactory;
    private GPoint p1;
    private GPoint p2;
    private double deltaX = 0;
    private double deltaY = 0;
    

    this(GPoint p1, GPoint p2)
    {
        this.p1 = PointFactory.getInstance().ZERO_ZERO;
        this.p2 = this.p1;
        this.setP1(p1);
        this.setP2(p2);
    }
    

    double getGradient()
    {
        return this.getDeltaY() / this.getDeltaX();
    }
    

    private void update()
    {
        this.deltaX = cast(double) (this.getP1().getX()) - cast(double) (this.getP2().getX());
        this.deltaY = cast(double) (this.getP1().getY()) - cast(double) (this.getP2().getY());
    }
    

    double getDeltaX()
    {
        return this.deltaX;
    }
    

    double getDeltaY()
    {
        return this.deltaY;
    }
    

    GPoint getP1()
    {
        return this.p1;
    }
    

    GPoint getP2()
    {
        return this.p2;
    }
    

    void setP1(GPoint p1)
    {
        this.p1 = p1;
        this.update();
    }
    

    void setP2(GPoint p2)
    {
        this.p2 = p2;
        this.update();
    }
}

