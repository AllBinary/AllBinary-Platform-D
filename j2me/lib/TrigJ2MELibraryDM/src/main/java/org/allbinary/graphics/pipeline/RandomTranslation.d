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
module org_allbinary_graphics_pipeline_RandomTranslation;

import jall;
static import org_allbinary_game_rand_MyRandomFactory;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_graphics_pipeline_BasicGraphicsPipeline;

class RandomTranslation : JObjectBase
{
    alias MyRandomFactory = org_allbinary_game_rand_MyRandomFactory.MyRandomFactory;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicGraphicsPipeline = org_allbinary_graphics_pipeline_BasicGraphicsPipeline.BasicGraphicsPipeline;
    

    static BasicArrayList getInstance(BasicArrayList vector, int howMuch)
    {
        MyRandomFactory myRandomFactory = MyRandomFactory.getInstance();
        int x = -myRandomFactory.getNextInt(howMuch);
        int y = myRandomFactory.getNextInt(howMuch);
        BasicGraphicsPipeline graphicsPipe = new BasicGraphicsPipeline(vector);
        graphicsPipe.createMatrix();
        graphicsPipe.translate(x, y);
        return graphicsPipe.getMatrix();
    }
}

