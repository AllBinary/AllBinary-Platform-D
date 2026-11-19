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
module org_allbinary_graphics_GPoint;

import jall;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_math_PositionStrings;
static import org_allbinary_string_CommonSeps;

class GPoint : JObjectBase
{
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias PositionStrings = org_allbinary_math_PositionStrings.PositionStrings;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    private int x;
    private int y;
    private int z;
    enum string POINT_LABEL = "Point: ";
    

    static GPoint getInstance(GPoint point)
    {
        return new GPoint(point.getX(), point.getY(), point.getZ());
    }
    

    this(int x, int y, int z)
    {
        this.x = x;
        this.y = y;
        this.z = z;
    }
    

    int getX()
    {
        return this.x;
    }
    

    int getY()
    {
        return this.y;
    }
    

    int getZ()
    {
        return this.z;
    }
    

    int getRawX()
    {
        return this.x;
    }
    

    int getRawY()
    {
        return this.y;
    }
    

    int getRawZ()
    {
        return this.z;
    }
    

    override string toString()
    {
        return GPoint.toStringStatic(this.getX(), this.getY(), this.getZ());
    }
    

    static string toStringStatic(int x, int y, int z)
    {
        StringMaker stringBuffer = new StringMaker();
        PositionStrings positionStrings = PositionStrings.getInstance();
        stringBuffer.append(GPoint.POINT_LABEL);
        stringBuffer.append(positionStrings.X_LABEL);
        stringBuffer.appendint(x);
        stringBuffer.append(CommonSeps.getInstance().SPACE);
        stringBuffer.append(positionStrings.Y_LABEL);
        stringBuffer.appendint(y);
        stringBuffer.append(CommonSeps.getInstance().SPACE);
        stringBuffer.append(positionStrings.Z_LABEL);
        stringBuffer.appendint(z);
        return jstr(stringBuffer);
    }
}

