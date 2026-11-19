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
module org_allbinary_animation_VectorMirrorGenerator;

import jall;
static import org_allbinary_graphics_PointFactory;
static import org_allbinary_graphics_pipeline_BasicGraphicsPipeline;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListS;
static import org_allbinary_animation_VectorAnimationUtil;

class VectorMirrorGenerator : JObjectBase
{
    alias PointFactory = org_allbinary_graphics_PointFactory.PointFactory;
    alias BasicGraphicsPipeline = org_allbinary_graphics_pipeline_BasicGraphicsPipeline.BasicGraphicsPipeline;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListS = org_allbinary_util_BasicArrayListS.BasicArrayListS;
    alias VectorAnimationUtil = org_allbinary_animation_VectorAnimationUtil.VectorAnimationUtil;
    LogUtil logUtil;
    private VectorAnimationUtil vectorAnimationUtil;
    private static __gshared VectorMirrorGenerator jcell_instance;
    private static ref VectorMirrorGenerator instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new VectorMirrorGenerator();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_VectorMirrorGenerator()
{
    this.logUtil = LogUtil.getInstance();
    this.vectorAnimationUtil = VectorAnimationUtil.getInstance();
}
    

    static VectorMirrorGenerator getInstance_jstatic()
    {
        return VectorMirrorGenerator.instance;
    }
    

    this()
    {
        this.jfields_VectorMirrorGenerator();
    }
    

    int[][][] getInstance(int[][][] points, int width)
    {
        try {
            PointFactory pointFactory = PointFactory.getInstance();
            BasicArrayList pointBasicArrayList;
            int[][] nextPoints;
            int size2;
            int size = cast(int) points.length;
            BasicArrayList pointsBasicArrayList = new BasicArrayListS(size);
            for (int frame = 0; frame < size; frame++) {
                nextPoints = points[frame];
                size2 = cast(int) nextPoints.length;
                pointBasicArrayList = new BasicArrayListS(size2);
                for (int index = 0; index < size2; index++) {
                    pointBasicArrayList.add(pointFactory.createXY(nextPoints[index][0], nextPoints[index][1]));
                }
                pointsBasicArrayList.add(pointBasicArrayList);
            }
            for (int index = 0; index < cast(int) points.length; index++) {
                pointsBasicArrayList.add(this.getInstance(jcast!(BasicArrayList)(pointsBasicArrayList.objectArray[index]), width));
            }
            int[][][] newPoints = this.vectorAnimationUtil.toAnimationArrayFromListOfPointList(pointsBasicArrayList);
            return newPoints;
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            return NullUtil.getInstance().NULL_INT_ARRAY_ARRAY_ARRAY;
        }
        return null;
    }
    

    BasicArrayList getInstance(BasicArrayList pointBasicArrayList, int width)
    {
        BasicGraphicsPipeline graphicsPipe = new BasicGraphicsPipeline(pointBasicArrayList);
        graphicsPipe.createMatrix();
        graphicsPipe.mirror(width);
        return graphicsPipe.getMatrix();
    }
}

