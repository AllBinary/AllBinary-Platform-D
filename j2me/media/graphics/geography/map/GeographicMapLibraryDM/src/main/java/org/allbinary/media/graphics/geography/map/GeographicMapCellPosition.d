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
module org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;

import jall;
static import org_allbinary_graphics_CellPosition;
static import org_allbinary_graphics_GPoint;
static import org_allbinary_graphics_PointFactory;

class GeographicMapCellPosition : org_allbinary_graphics_CellPosition.CellPosition
{
    alias CellPosition = org_allbinary_graphics_CellPosition.CellPosition;
    alias GPoint = org_allbinary_graphics_GPoint.GPoint;
    alias PointFactory = org_allbinary_graphics_PointFactory.PointFactory;
    private GPoint point;
    private GPoint midPoint;
    

    this(int column, int row, int columns, int rows, int width, int height)
    {
        super(column, row, columns, rows);
        int x = this.getColumn() * width;
        int y = this.getRow() * height;
        PointFactory pointFactory = PointFactory.getInstance();
        this.point = pointFactory.createXY(x, y);
        this.midPoint = pointFactory.createXY(x + (width >> 1), y + (height >> 1));
    }
    

    GPoint getPoint()
    {
        return this.point;
    }
    

    GPoint getMidPoint()
    {
        return this.midPoint;
    }
    

    void setMidPoint(GPoint midPoint)
    {
        this.midPoint = midPoint;
    }
}

