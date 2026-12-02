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
module org_allbinary_bounds_RectangleLayerBounds;

import jall;
static import org_allbinary_graphics_Rectangle;
static import org_allbinary_bounds_LayerBounds;
static import org_allbinary_bounds_BoundsVisitorInterface;

class RectangleLayerBounds : org_allbinary_bounds_LayerBounds.LayerBounds
{
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    alias LayerBounds = org_allbinary_bounds_LayerBounds.LayerBounds;
    alias BoundsVisitorInterface = org_allbinary_bounds_BoundsVisitorInterface.BoundsVisitorInterface;
    static if (__traits(hasMember, org_allbinary_bounds_LayerBounds.LayerBounds, "visit") && __traits(getOverloads, org_allbinary_bounds_LayerBounds.LayerBounds, "visit").length > 0) alias visit = org_allbinary_bounds_LayerBounds.LayerBounds.visit;
    

    this(Rectangle rectangle)
    {
        super(rectangle);
    }
    

    override void visit(BoundsVisitorInterface boundsVisitorInterface)
    {
        if (boundsVisitorInterface.getX() > this.rectangle.getMaxX()) {
            boundsVisitorInterface.maxX();
        }
        if (boundsVisitorInterface.getY() > this.rectangle.getMaxY()) {
            boundsVisitorInterface.maxY();
        }
        if (boundsVisitorInterface.getX() < this.rectangle.getPoint().getX()) {
            boundsVisitorInterface.minX();
        }
        if (boundsVisitorInterface.getY() < this.rectangle.getPoint().getY()) {
            boundsVisitorInterface.minY();
        }
    }
}

