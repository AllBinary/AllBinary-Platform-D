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
module org_allbinary_graphics_Rectangle;

import jall;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_string_CommonLabels;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_graphics_GPoint;

class Rectangle : JObjectBase
{
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias CommonLabels = org_allbinary_string_CommonLabels.CommonLabels;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias GPoint = org_allbinary_graphics_GPoint.GPoint;
    private GPoint point;
    private int width;
    private int height;
    

    this(GPoint point, int width, int height)
    {
        this.point = point;
        this.width = width;
        this.height = height;
    }
    

    GPoint getPoint()
    {
        return this.point;
    }
    

    void setPoint(GPoint point)
    {
        this.point = point;
    }
    

    int getMaxX()
    {
        return this.point.getX() + this.width;
    }
    

    int getMaxY()
    {
        return this.point.getY() + this.height;
    }
    

    int getWidth()
    {
        return this.width;
    }
    

    void setWidth(int width)
    {
        this.width = width;
    }
    

    int getHeight()
    {
        return this.height;
    }
    

    void setHeight(int height)
    {
        this.height = height;
    }
    

    override string toString()
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append(jstr(this.getPoint()));
        stringBuffer.append(CommonSeps.getInstance().SPACE);
        stringBuffer.append(CommonLabels.getInstance().WIDTH_LABEL);
        stringBuffer.appendint(this.getWidth());
        stringBuffer.append(CommonSeps.getInstance().SPACE);
        stringBuffer.append(CommonLabels.getInstance().HEIGHT_LABEL);
        stringBuffer.appendint(this.getHeight());
        stringBuffer.append(" MaxX: ");
        stringBuffer.appendint(this.getMaxX());
        stringBuffer.append(" MaxY: ");
        stringBuffer.appendint(this.getMaxY());
        return jstr(stringBuffer);
    }
}

