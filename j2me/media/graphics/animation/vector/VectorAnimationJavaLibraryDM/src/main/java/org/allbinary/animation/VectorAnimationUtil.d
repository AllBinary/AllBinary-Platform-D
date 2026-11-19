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
module org_allbinary_animation_VectorAnimationUtil;

import jall;
static import org_allbinary_graphics_GPoint;
static import org_allbinary_util_BasicArrayList;

class VectorAnimationUtil : JObjectBase
{
    alias GPoint = org_allbinary_graphics_GPoint.GPoint;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    private static __gshared VectorAnimationUtil jcell_instance;
    private static ref VectorAnimationUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new VectorAnimationUtil();
}
    

    static VectorAnimationUtil getInstance()
    {
        return VectorAnimationUtil.instance;
    }
    

    this()
    {
    }
    

    int[][][] toAnimationArrayFromListOfPointListWithPointsPerFrame(BasicArrayList vector, int pointsPerFrame)
    {
        int size = vector.size();
        int[][][] points = new int[][][](size, pointsPerFrame, 2);
        BasicArrayList nextBasicArrayList;
        int[][] framePoints;
        for (int index = 0; index < size; index++) {
            nextBasicArrayList = jcast!(BasicArrayList)(vector.objectArray[index]);
            framePoints = this.toFrameArrayFromPointBasicArrayList(nextBasicArrayList);
            for (int pointIndex = 0; pointIndex < cast(int) framePoints.length; pointIndex++) {
                points[index][pointIndex][0] = framePoints[pointIndex][0];
                points[index][pointIndex][1] = framePoints[pointIndex][1];
            }
        }
        return points;
    }
    

    int[][][] toAnimationArrayFromListOfPointList(BasicArrayList vector)
    {
        int size = vector.size();
        int[][][] points = new int[][][](size, 0, 0);
        BasicArrayList nextBasicArrayList;
        int[][] framePoints;
        for (int index = 0; index < size; index++) {
            nextBasicArrayList = jcast!(BasicArrayList)(vector.objectArray[index]);
            framePoints = this.toFrameArrayFromPointBasicArrayList(nextBasicArrayList);
            points[index] = new int[][](cast(int) framePoints.length, 2);
            for (int pointIndex = 0; pointIndex < cast(int) framePoints.length; pointIndex++) {
                points[index][pointIndex][0] = framePoints[pointIndex][0];
                points[index][pointIndex][1] = framePoints[pointIndex][1];
            }
        }
        return points;
    }
    

    int[][] toFrameArrayFromPointBasicArrayList(BasicArrayList list)
    {
        int[][] points = new int[][](list.size(), 2);
        int size = list.size();
        for (int index = 0; index < size; index++) {
            GPoint nextPoint = jcast!(GPoint)(list.objectArray[index]);
            points[index][0] = nextPoint.getX();
            points[index][1] = nextPoint.getY();
        }
        return points;
    }
}

