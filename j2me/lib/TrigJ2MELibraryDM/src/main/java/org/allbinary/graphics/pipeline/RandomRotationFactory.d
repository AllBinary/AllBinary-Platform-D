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
module org_allbinary_graphics_pipeline_RandomRotationFactory;

import jall;
static import org_allbinary_game_rand_MyRandomFactory;
static import org_allbinary_math_AngleFactory;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_graphics_pipeline_BasicGraphicsPipeline;

class RandomRotationFactory : JObjectBase
{
    alias MyRandomFactory = org_allbinary_game_rand_MyRandomFactory.MyRandomFactory;
    alias AngleFactory = org_allbinary_math_AngleFactory.AngleFactory;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicGraphicsPipeline = org_allbinary_graphics_pipeline_BasicGraphicsPipeline.BasicGraphicsPipeline;
    private MyRandomFactory myRandomFactory;
    private AngleFactory angleFactory;
    private static __gshared RandomRotationFactory jcell_instance;
    private static ref RandomRotationFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new RandomRotationFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_RandomRotationFactory()
{
    this.myRandomFactory = MyRandomFactory.getInstance();
    this.angleFactory = AngleFactory.getInstance();
}

this()
{
    this.jfields_RandomRotationFactory();
}
    

    static RandomRotationFactory getInstance()
    {
        return RandomRotationFactory.instance;
    }
    

    BasicArrayList getInstanceList(BasicArrayList vector, int howMuch)
    {
        BasicGraphicsPipeline graphicsPipe = new BasicGraphicsPipeline(vector);
        graphicsPipe.createMatrix();
        graphicsPipe.rotateToAngle(this.angleFactory.getAt(this.getNextRandomAngle(howMuch)));
        return graphicsPipe.getMatrix();
    }
    

    int getNextRandomAngle(int howMuch)
    {
        return this.myRandomFactory.getNextInt(howMuch * 10);
    }
}

