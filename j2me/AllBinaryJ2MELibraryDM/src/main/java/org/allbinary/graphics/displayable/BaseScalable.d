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
module org_allbinary_graphics_displayable_BaseScalable;

import jall;
static import org_allbinary_graphics_displayable_ScalableListener;

class BaseScalable : JObjectBase, org_allbinary_graphics_displayable_ScalableListener.ScalableListener
{
    alias ScalableListener = org_allbinary_graphics_displayable_ScalableListener.ScalableListener;
    

    float getRatio(float ratio)
    {
        return 1.0f;
    }
    

    int getLeft(int xOffset)
    {
        return -1;
    }
    

    int getTop(int yOffset)
    {
        return -1;
    }
    

    void scale(float ratio)
    {
    }
}

