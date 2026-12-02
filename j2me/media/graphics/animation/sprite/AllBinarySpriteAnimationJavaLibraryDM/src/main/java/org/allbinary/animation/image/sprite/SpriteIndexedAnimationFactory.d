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
module org_allbinary_animation_image_sprite_SpriteIndexedAnimationFactory;

import jall;
static import javax_microedition_lcdui_Image;
static import javax_microedition_lcdui_game_Sprite;
static import org_allbinary_AndroidUtil;
static import org_allbinary_animation_Animation;
static import org_allbinary_animation_AnimationBehaviorFactory;
static import org_allbinary_animation_ProceduralAnimationInterfaceFactoryInterface;
static import org_allbinary_animation_image_BaseImageAnimationFactory;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_color_BasicColorUtil;
static import org_allbinary_image_sprite_AnimationFactorySpriteScaleUtil;
static import org_allbinary_logic_math_PrimitiveIntUtil;
static import org_allbinary_animation_image_sprite_SpriteIndexedAnimation;
static import org_allbinary_animation_image_sprite_AdjustedSpriteIndexedAnimation;

class SpriteIndexedAnimationFactory : org_allbinary_animation_image_BaseImageAnimationFactory.BaseImageAnimationFactory, org_allbinary_animation_ProceduralAnimationInterfaceFactoryInterface.ProceduralAnimationInterfaceFactoryInterface
{
    alias Image = javax_microedition_lcdui_Image.Image;
    alias Sprite = javax_microedition_lcdui_game_Sprite.Sprite;
    alias AndroidUtil = org_allbinary_AndroidUtil.AndroidUtil;
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias AnimationBehaviorFactory = org_allbinary_animation_AnimationBehaviorFactory.AnimationBehaviorFactory;
    alias ProceduralAnimationInterfaceFactoryInterface = org_allbinary_animation_ProceduralAnimationInterfaceFactoryInterface.ProceduralAnimationInterfaceFactoryInterface;
    alias BaseImageAnimationFactory = org_allbinary_animation_image_BaseImageAnimationFactory.BaseImageAnimationFactory;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias BasicColorUtil = org_allbinary_graphics_color_BasicColorUtil.BasicColorUtil;
    alias AnimationFactorySpriteScaleUtil = org_allbinary_image_sprite_AnimationFactorySpriteScaleUtil.AnimationFactorySpriteScaleUtil;
    alias PrimitiveIntUtil = org_allbinary_logic_math_PrimitiveIntUtil.PrimitiveIntUtil;
    alias SpriteIndexedAnimation = org_allbinary_animation_image_sprite_SpriteIndexedAnimation.SpriteIndexedAnimation;
    alias AdjustedSpriteIndexedAnimation = org_allbinary_animation_image_sprite_AdjustedSpriteIndexedAnimation.AdjustedSpriteIndexedAnimation;
    private AnimationFactorySpriteScaleUtil animationFactorySpriteScaleUtil;
    private BasicColor[] basicColorArray;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_SpriteIndexedAnimationFactory()
{
    this.animationFactorySpriteScaleUtil = AnimationFactorySpriteScaleUtil.getInstance();
    this.basicColorArray = BasicColorUtil.getInstance().ZERO_ARRAY;
}
    static if (__traits(hasMember, org_allbinary_animation_image_BaseImageAnimationFactory.BaseImageAnimationFactory, "getInstance") && __traits(getOverloads, org_allbinary_animation_image_BaseImageAnimationFactory.BaseImageAnimationFactory, "getInstance").length > 0) alias getInstance = org_allbinary_animation_image_BaseImageAnimationFactory.BaseImageAnimationFactory.getInstance;
    

    static SpriteIndexedAnimationFactory createCWHDXY(Image image, BasicColor[] basicColorArray, int width, int height, int dx, int dy, AnimationBehaviorFactory animationBehaviorFactory)
    {
        return new SpriteIndexedAnimationFactory(image, basicColorArray, PrimitiveIntUtil.getArrayInstance(), width, height, dx, dy, animationBehaviorFactory);
    }
    

    static SpriteIndexedAnimationFactory createCWH(Image image, BasicColor[] basicColorArray, int width, int height, AnimationBehaviorFactory animationBehaviorFactory)
    {
        SpriteIndexedAnimationFactory spriteIndexedAnimationFactory = new SpriteIndexedAnimationFactory(image, basicColorArray, PrimitiveIntUtil.getArrayInstance(), width, height, 0, 0, animationBehaviorFactory);
        spriteIndexedAnimationFactory.initHWH();
        return spriteIndexedAnimationFactory;
    }
    

    static SpriteIndexedAnimationFactory createWH(Image image, int width, int height, AnimationBehaviorFactory animationBehaviorFactory)
    {
        return new SpriteIndexedAnimationFactory(image, BasicColorUtil.getInstance().ZERO_ARRAY, PrimitiveIntUtil.getArrayInstance(), width, height, 0, 0, animationBehaviorFactory);
    }
    

    this(Image image, BasicColor[] basicColorArray, int[] sequenceArray, int width, int height, int dx, int dy, AnimationBehaviorFactory animationBehaviorFactory)
    {
        super(image, sequenceArray, width, height, dx, dy, animationBehaviorFactory);
        this.jfields_SpriteIndexedAnimationFactory();
        this.basicColorArray = basicColorArray;
    }
    

    private void initHWH()
    {
        this.animationFactoryInitializationVisitor.dx = -(this.animationFactoryInitializationVisitor.width >> 2);
        this.animationFactoryInitializationVisitor.dy = -(this.animationFactoryInitializationVisitor.height >> 2);
        if (AndroidUtil.isAndroid()) {
            this.animationFactoryInitializationVisitor.dx += 3;
        }
    }
    

    override Animation getInstance(int instanceId)
    {
        Sprite sprite = this.animationFactorySpriteScaleUtil.createImage(this.getImage(), this.animationFactoryInitializationVisitor.width, this.animationFactoryInitializationVisitor.height, this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight);
        if (this.animationFactoryInitializationVisitor.dx != 0 || this.animationFactoryInitializationVisitor.dy != 0) {
            return new AdjustedSpriteIndexedAnimation(sprite, this.getImage(), this.basicColorArray, this.animationFactoryInitializationVisitor.dx, this.animationFactoryInitializationVisitor.dy, this.animationBehaviorFactory.getOrCreateInstance());
        } else {
            return new SpriteIndexedAnimation(sprite, this.getImage(), this.basicColorArray, this.animationBehaviorFactory.getOrCreateInstance());
        }
        return null;
    }
    

    Animation getInstanceAnimation(Animation animationInterface)
    {
        return this.getInstance(0);
    }
}

