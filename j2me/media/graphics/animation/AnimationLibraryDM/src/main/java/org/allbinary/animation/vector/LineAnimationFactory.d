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
module org_allbinary_animation_vector_LineAnimationFactory;

import jall;
static import org_allbinary_animation_Animation;
static import org_allbinary_animation_AnimationInterfaceFactoryInterface;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_media_ScaleProperties;
static import org_allbinary_animation_vector_LineAnimation;

class LineAnimationFactory : JObjectBase, org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface
{
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias AnimationInterfaceFactoryInterface = org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias ScaleProperties = org_allbinary_media_ScaleProperties.ScaleProperties;
    alias LineAnimation = org_allbinary_animation_vector_LineAnimation.LineAnimation;
    private BasicColor basicColor;
    

    this(BasicColor basicColor)
    {
        this.basicColor = basicColor;
    }
    

    Animation getInstance(int instanceId)
    {
        return new LineAnimation(this.basicColor);
    }
    

    void setInitialScale(ScaleProperties scaleProperties)
    {
    }
}

