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
module org_allbinary_graphics_pipeline_BasicGraphicsPipeline;

import jall;
static import org_allbinary_graphics_GPoint;
static import org_allbinary_graphics_PointFactory;
static import org_allbinary_math_Angle;
static import org_allbinary_math_NoDecimalTrigTable;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;

class BasicGraphicsPipeline : JObjectBase
{
    alias GPoint = org_allbinary_graphics_GPoint.GPoint;
    alias PointFactory = org_allbinary_graphics_PointFactory.PointFactory;
    alias Angle = org_allbinary_math_Angle.Angle;
    alias NoDecimalTrigTable = org_allbinary_math_NoDecimalTrigTable.NoDecimalTrigTable;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    BasicArrayList pointBasicArrayList;
    private NoDecimalTrigTable noDecimalTrigTable;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_BasicGraphicsPipeline()
{
    this.noDecimalTrigTable = NoDecimalTrigTable.getInstance();
}
    

    this(BasicArrayList points)
    {
        this.jfields_BasicGraphicsPipeline();
        this.pointBasicArrayList = points;
    }
    

    void setInitMatrix(BasicArrayList points)
    {
        this.pointBasicArrayList = points;
    }
    

    void createMatrix()
    {
    }
    

    void translate(int x, int y)
    {
        BasicArrayList newBasicArrayList = new BasicArrayListD();
        int size = this.pointBasicArrayList.size();
        PointFactory pointFactory = PointFactory.getInstance();
        GPoint secondPoint;
        for (int index = 0; index < size; index++) {
            secondPoint = jcast!(GPoint)(this.pointBasicArrayList.objectArray[index]);
            if (secondPoint.getX() != 1000) {
                newBasicArrayList.add(pointFactory.createXY(secondPoint.getX() + x, secondPoint.getY() + y));
            } else {
                newBasicArrayList.add(secondPoint);
            }
        }
        this.pointBasicArrayList = newBasicArrayList;
    }
    

    void rotateToAngle(Angle angle)
    {
        this.rotate(cast(int) (angle.getValue()));
    }
    

    private void rotate(int angle)
    {
        BasicArrayList newBasicArrayList = new BasicArrayListD();
        GPoint secondPoint;
        long y;
        long secondX;
        long secondY;
        GPoint point;
        PointFactory pointFactory = PointFactory.getInstance();
        int size = this.pointBasicArrayList.size();
        long sin;
        long cos;
        for (int index = 0; index < size; index++) {
            secondPoint = jcast!(GPoint)(this.pointBasicArrayList.objectArray[index]);
            if (secondPoint.getX() != 1000) {
                sin = this.noDecimalTrigTable.sin(angle);
                cos = this.noDecimalTrigTable.cos(angle);
                y = cast(long) (secondPoint.getY()) * sin;
                secondX = (cast(long) (secondPoint.getX()) * cos) - y;
                secondY = (cast(long) (secondPoint.getX()) * sin) + (cast(long) (secondPoint.getY()) * cos);
                point = pointFactory.createXY(cast(int) (secondX) / 10000, cast(int) (secondY) / 10000);
                newBasicArrayList.add(point);
            } else {
                newBasicArrayList.add(secondPoint);
            }
        }
        this.pointBasicArrayList = newBasicArrayList;
    }
    

    void mirror(int width)
    {
        PointFactory pointFactory = PointFactory.getInstance();
        int halfWidth = (width >> 1);
        BasicArrayList newBasicArrayList = new BasicArrayListD();
        GPoint secondPoint;
        int newX;
        GPoint point;
        int size = this.pointBasicArrayList.size();
        for (int index = 0; index < size; index++) {
            secondPoint = jcast!(GPoint)(this.pointBasicArrayList.objectArray[index]);
            if (secondPoint.getX() != 1000) {
                newX = 0;
                if (secondPoint.getX() > halfWidth) {
                    newX = halfWidth - (secondPoint.getX() - halfWidth);
                } else {
                    newX = halfWidth + (halfWidth - secondPoint.getX());
                }
                point = pointFactory.createXY(newX, secondPoint.getY());
                newBasicArrayList.add(point);
            } else {
                newBasicArrayList.add(secondPoint);
            }
        }
        this.pointBasicArrayList = newBasicArrayList;
    }
    

    BasicArrayList getMatrix()
    {
        return this.pointBasicArrayList;
    }
}

