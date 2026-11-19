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
module org_allbinary_math_RectangleCollisionPointUtil;

import jall;
static import org_allbinary_graphics_GPoint;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_math_RectangleCollisionUtil;

class RectangleCollisionPointUtil : JObjectBase
{
    alias GPoint = org_allbinary_graphics_GPoint.GPoint;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias RectangleCollisionUtil = org_allbinary_math_RectangleCollisionUtil.RectangleCollisionUtil;
    

    this()
    {
    }
    

    static bool allPointsInside(int rectX1, int rectY1, int rectX2, int rectY2, BasicArrayList list)
    {
        RectangleCollisionUtil rectangleCollisionUtil = RectangleCollisionUtil.getInstance();
        GPoint point;
        for (int index = list.size(); --index >= 0; ) {
            point = jcast!(GPoint)(list.objectArray[index]);
            if (!rectangleCollisionUtil.isInside(rectX1, rectY1, rectX2, rectY2, point.getX(), point.getY())) {
                return false;
            }
        }
        return true;
    }
    

    static bool allPointsInsideCell(int rectX1, int rectY1, int rectX2, int rectY2, BasicArrayList list, int xCellSize, int yCellSize)
    {
        RectangleCollisionUtil rectangleCollisionUtil = RectangleCollisionUtil.getInstance();
        GPoint point;
        for (int index = list.size(); --index >= 0; ) {
            point = jcast!(GPoint)(list.objectArray[index]);
            if (!rectangleCollisionUtil.isInside(rectX1, rectY1, rectX2, rectY2, point.getX() * xCellSize, point.getY() * yCellSize)) {
                return false;
            }
        }
        return true;
    }
}

