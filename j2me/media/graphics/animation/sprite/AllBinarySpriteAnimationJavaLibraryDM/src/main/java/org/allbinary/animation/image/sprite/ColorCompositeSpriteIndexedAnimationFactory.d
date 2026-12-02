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
module org_allbinary_animation_image_sprite_ColorCompositeSpriteIndexedAnimationFactory;

import jall;
static import javax_microedition_lcdui_Image;
static import javax_microedition_lcdui_game_Sprite;
static import org_allbinary_animation_Animation;
static import org_allbinary_animation_AnimationBehaviorFactory;
static import org_allbinary_animation_ProceduralAnimationInterfaceFactoryInterface;
static import org_allbinary_animation_image_BaseImageAnimationFactory;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_image_sprite_AnimationFactorySpriteScaleUtil;
static import org_allbinary_logic_math_PrimitiveIntUtil;
static import org_allbinary_animation_image_sprite_SpriteIndexedAnimation;

class ColorCompositeSpriteIndexedAnimationFactory : org_allbinary_animation_image_BaseImageAnimationFactory.BaseImageAnimationFactory, org_allbinary_animation_ProceduralAnimationInterfaceFactoryInterface.ProceduralAnimationInterfaceFactoryInterface
{
    alias Image = javax_microedition_lcdui_Image.Image;
    alias Sprite = javax_microedition_lcdui_game_Sprite.Sprite;
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias AnimationBehaviorFactory = org_allbinary_animation_AnimationBehaviorFactory.AnimationBehaviorFactory;
    alias ProceduralAnimationInterfaceFactoryInterface = org_allbinary_animation_ProceduralAnimationInterfaceFactoryInterface.ProceduralAnimationInterfaceFactoryInterface;
    alias BaseImageAnimationFactory = org_allbinary_animation_image_BaseImageAnimationFactory.BaseImageAnimationFactory;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias AnimationFactorySpriteScaleUtil = org_allbinary_image_sprite_AnimationFactorySpriteScaleUtil.AnimationFactorySpriteScaleUtil;
    alias PrimitiveIntUtil = org_allbinary_logic_math_PrimitiveIntUtil.PrimitiveIntUtil;
    alias SpriteIndexedAnimation = org_allbinary_animation_image_sprite_SpriteIndexedAnimation.SpriteIndexedAnimation;
    private AnimationFactorySpriteScaleUtil animationFactorySpriteScaleUtil;
    private BasicColor[] basicColorArray;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ColorCompositeSpriteIndexedAnimationFactory()
{
    this.animationFactorySpriteScaleUtil = AnimationFactorySpriteScaleUtil.getInstance();
}
    static if (__traits(hasMember, org_allbinary_animation_image_BaseImageAnimationFactory.BaseImageAnimationFactory, "getInstance") && __traits(getOverloads, org_allbinary_animation_image_BaseImageAnimationFactory.BaseImageAnimationFactory, "getInstance").length > 0) alias getInstance = org_allbinary_animation_image_BaseImageAnimationFactory.BaseImageAnimationFactory.getInstance;
    

    this(Image image, BasicColor[] basicColorArray, int width, int height, AnimationBehaviorFactory animationBehaviorFactory)
    {
        super(image, PrimitiveIntUtil.getArrayInstance(), width, height, 0, 0, animationBehaviorFactory);
        this.jfields_ColorCompositeSpriteIndexedAnimationFactory();
        this.basicColorArray = basicColorArray;
    }
    

    override Animation getInstance(int instanceId)
    {
        Sprite sprite = this.animationFactorySpriteScaleUtil.createImage(this.getImage(), this.animationFactoryInitializationVisitor.width, this.animationFactoryInitializationVisitor.height, this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight);
        return new SpriteIndexedAnimation(sprite, this.getImage(), this.basicColorArray, this.animationBehaviorFactory.getOrCreateInstance());
    }
    

    Animation getInstanceAnimation(Animation animationInterface)
    {
        return this.getInstance(0);
    }
}

