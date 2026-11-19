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
module org_allbinary_animation_VectorAnimationInterface;

import jall;
static import org_allbinary_graphics_color_ColorCompositeInterface;
static import org_allbinary_animation_IndexedAnimationInterface;

interface VectorAnimationInterface : JObject, org_allbinary_animation_IndexedAnimationInterface.IndexedAnimationInterface, org_allbinary_graphics_color_ColorCompositeInterface.ColorCompositeInterface
{
    alias ColorCompositeInterface = org_allbinary_graphics_color_ColorCompositeInterface.ColorCompositeInterface;
    alias IndexedAnimationInterface = org_allbinary_animation_IndexedAnimationInterface.IndexedAnimationInterface;
    int[][] getPoints(int frame);
}

