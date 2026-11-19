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
module org_allbinary_animation_VectorAnimationFactoryInterface;

import jall;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_animation_VectorAnimation;

interface VectorAnimationFactoryInterface : JObject
{
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias VectorAnimation = org_allbinary_animation_VectorAnimation.VectorAnimation;
    VectorAnimation getInstance(int[][][] points, BasicColor basicColor);
}

