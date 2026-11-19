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
module org_allbinary_animation_VectorExplosionGenerator;

import jall;
static import org_allbinary_graphics_GPoint;
static import org_allbinary_graphics_PointFactory;
static import org_allbinary_graphics_pipeline_RandomRotationFactory;
static import org_allbinary_graphics_pipeline_RandomTranslation;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_util_BasicArrayListS;
static import org_allbinary_animation_VectorExplosionType;
static import org_allbinary_animation_VectorAnimationUtil;

class VectorExplosionGenerator : JObjectBase
{
    alias GPoint = org_allbinary_graphics_GPoint.GPoint;
    alias PointFactory = org_allbinary_graphics_PointFactory.PointFactory;
    alias RandomRotationFactory = org_allbinary_graphics_pipeline_RandomRotationFactory.RandomRotationFactory;
    alias RandomTranslation = org_allbinary_graphics_pipeline_RandomTranslation.RandomTranslation;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias BasicArrayListS = org_allbinary_util_BasicArrayListS.BasicArrayListS;
    alias VectorExplosionType = org_allbinary_animation_VectorExplosionType.VectorExplosionType;
    alias VectorAnimationUtil = org_allbinary_animation_VectorAnimationUtil.VectorAnimationUtil;
    VectorExplosionType RANDOM;
    VectorExplosionType ROTATION;
    private VectorAnimationUtil vectorAnimationUtil;
    private RandomRotationFactory randomRotationFactory;
    private static __gshared VectorExplosionGenerator jcell_instance;
    private static ref VectorExplosionGenerator instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new VectorExplosionGenerator();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_VectorExplosionGenerator()
{
    this.RANDOM = new VectorExplosionType();
    this.ROTATION = new VectorExplosionType();
    this.vectorAnimationUtil = VectorAnimationUtil.getInstance();
    this.randomRotationFactory = RandomRotationFactory.getInstance();
}
    

    static VectorExplosionGenerator getInstance_jstatic()
    {
        return VectorExplosionGenerator.instance;
    }
    

    this()
    {
        this.jfields_VectorExplosionGenerator();
    }
    

    BasicArrayList createList(BasicArrayList list, int howMuch, VectorExplosionType type)
    {
        GPoint point;
        int size = list.size();
        int[][] points = new int[][](size, 2);
        for (int index = 0; index < size; index++) {
            point = jcast!(GPoint)(list.objectArray[index]);
            points[index][0] = point.getX();
            points[index][1] = point.getY();
        }
        return this.createListFromPoints(list, points, howMuch, type);
    }
    

    int[][][] getInstance(int[][] points, int howMuch, VectorExplosionType type)
    {
        BasicArrayList pointsBasicArrayList = this.getInstanceStartFrame(points, howMuch, type, true);
        BasicArrayList tempBasicArrayList = jcast!(BasicArrayList)(pointsBasicArrayList.objectArray[0]);
        int[][][] newPoints = this.vectorAnimationUtil.toAnimationArrayFromListOfPointListWithPointsPerFrame(pointsBasicArrayList, tempBasicArrayList.size());
        return newPoints;
    }
    

    BasicArrayList getInstanceStartFrame(int[][] points, int howMuch, VectorExplosionType type, bool startFrame)
    {
        try {
            BasicArrayList pointsBasicArrayList = new BasicArrayListS(howMuch);
            pointsBasicArrayList.add(this.createPointsBasicArrayList(points));
            int frameIndex = 0;
            BasicArrayList tempBasicArrayList;
            BasicArrayList pointBasicArrayList;
            while (frameIndex < howMuch) {
                tempBasicArrayList = jcast!(BasicArrayList)(pointsBasicArrayList.objectArray[frameIndex]);
                pointBasicArrayList = this.createListFromPoints(tempBasicArrayList, points, howMuch, type);
                pointsBasicArrayList.add(pointBasicArrayList);
                frameIndex++;
            }
            if (!startFrame) {
                pointsBasicArrayList.removeAt(0);
            }
            return pointsBasicArrayList;
        } catch (JException e) {
            throw jthrowable(e);
        }
        return null;
    }
    

    private BasicArrayList createListFromPoints(BasicArrayList tempBasicArrayList, int[][] points, int howMuch, VectorExplosionType type)
    {
        int index = 0;
        BasicArrayList pointBasicArrayList = new BasicArrayListD();
        BasicArrayList sectionBasicArrayList;
        while (index < cast(int) points.length) {
            sectionBasicArrayList = new BasicArrayListD();
            while (points[index][0] != 1000) {
                sectionBasicArrayList.add(tempBasicArrayList.objectArray[index]);
                index++;
                if (index >= cast(int) points.length) {
                    break;
                }
            }
            sectionBasicArrayList = RandomTranslation.getInstance(sectionBasicArrayList, howMuch);
            if (type is this.ROTATION) {
                sectionBasicArrayList = this.randomRotationFactory.getInstanceList(sectionBasicArrayList, howMuch);
            }
            int size = sectionBasicArrayList.size();
            for (int index2 = 0; index2 < size; index2++) {
                pointBasicArrayList.add(sectionBasicArrayList.objectArray[index2]);
            }
            if (index >= cast(int) points.length) {
                break;
            } else if (points[index][0] == 1000) {
                pointBasicArrayList.add(tempBasicArrayList.objectArray[index]);
                index++;
            }
        }
        return pointBasicArrayList;
    }
    

    private BasicArrayList createPointsBasicArrayList(int[][] points)
    {
        if (cast(int) points.length == 0) {
            throw jthrowable(new JException("Not Points Provided"));
        }
        BasicArrayList firstPointBasicArrayList = new BasicArrayListS(cast(int) points.length);
        PointFactory pointFactory = PointFactory.getInstance();
        for (int index = 0; index < cast(int) points.length; index++) {
            firstPointBasicArrayList.add(pointFactory.createXY(points[index][0], points[index][1]));
        }
        return firstPointBasicArrayList;
    }
}

