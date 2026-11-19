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
module org_allbinary_animation_VectorRotationGenerator;

import jall;
static import org_allbinary_graphics_PointFactory;
static import org_allbinary_graphics_pipeline_BasicGraphicsPipeline;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_math_Angle;
static import org_allbinary_math_AngleFactory;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListS;
static import org_allbinary_vector_VectorInfo;
static import org_allbinary_animation_VectorAnimationUtil;

class VectorRotationGenerator : JObjectBase
{
    alias PointFactory = org_allbinary_graphics_PointFactory.PointFactory;
    alias BasicGraphicsPipeline = org_allbinary_graphics_pipeline_BasicGraphicsPipeline.BasicGraphicsPipeline;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias Angle = org_allbinary_math_Angle.Angle;
    alias AngleFactory = org_allbinary_math_AngleFactory.AngleFactory;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListS = org_allbinary_util_BasicArrayListS.BasicArrayListS;
    alias VectorInfo = org_allbinary_vector_VectorInfo.VectorInfo;
    alias VectorAnimationUtil = org_allbinary_animation_VectorAnimationUtil.VectorAnimationUtil;
    LogUtil logUtil;
    private VectorAnimationUtil vectorAnimationUtil;
    private AngleFactory angleFactory;
    private static __gshared VectorRotationGenerator jcell_instance;
    private static ref VectorRotationGenerator instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new VectorRotationGenerator();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_VectorRotationGenerator()
{
    this.logUtil = LogUtil.getInstance();
    this.vectorAnimationUtil = VectorAnimationUtil.getInstance();
    this.angleFactory = AngleFactory.getInstance();
}
    

    static VectorRotationGenerator getInstance_jstatic()
    {
        return VectorRotationGenerator.instance;
    }
    

    this()
    {
        this.jfields_VectorRotationGenerator();
    }
    

    int[][][] getInstance(VectorInfo vectorRotationInfo)
    {
        return this.getInstanceFrames(vectorRotationInfo.getWidth(), vectorRotationInfo.getHeight(), vectorRotationInfo.getPoints(), vectorRotationInfo.getTotalFrames());
    }
    

    int[][][] getInstanceFrames(int width, int height, int[][] points, int frames)
    {
        try {
            short totalAngle = this.angleFactory.TOTAL_ANGLE;
            int angleIncrement = cast(int) (totalAngle) / frames;
            BasicArrayList pointsBasicArrayList = new BasicArrayListS(cast(int) (totalAngle) / angleIncrement);
            BasicArrayList pointBasicArrayList = new BasicArrayListS(cast(int) points.length);
            PointFactory pointFactory = PointFactory.getInstance();
            int size = cast(int) points.length;
            for (int index = 0; index < size; index++) {
                pointBasicArrayList.add(pointFactory.createXY(points[index][0], points[index][1]));
            }
            int index = 0;
            while (index < cast(int) (totalAngle)) {
                pointsBasicArrayList.add(this.getListAtAngle(width, height, pointBasicArrayList, this.angleFactory.getAt(index)));
                index += angleIncrement;
            }
            int[][][] newPoints = this.vectorAnimationUtil.toAnimationArrayFromListOfPointListWithPointsPerFrame(pointsBasicArrayList, pointBasicArrayList.size());
            return newPoints;
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            return NullUtil.getInstance().NULL_INT_ARRAY_ARRAY_ARRAY;
        }
        return null;
    }
    

    BasicArrayList getListAtAngle(int width, int height, BasicArrayList pointBasicArrayList, Angle angle)
    {
        BasicGraphicsPipeline graphicsPipe = new BasicGraphicsPipeline(pointBasicArrayList);
        graphicsPipe.createMatrix();
        graphicsPipe.translate(-(width >> 1), -(height >> 1));
        graphicsPipe.rotateToAngle(angle);
        graphicsPipe.translate((width >> 1), (height >> 1));
        return graphicsPipe.getMatrix();
    }
}

