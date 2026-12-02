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
module org_allbinary_animation_image_sprite_OneRowSpriteIndexedAnimationFactory;

import jall;
static import javax_microedition_lcdui_Image;
static import javax_microedition_lcdui_game_Sprite;
static import org_allbinary_animation_Animation;
static import org_allbinary_animation_AnimationBehaviorFactory;
static import org_allbinary_animation_image_BaseImageAnimationFactory;
static import org_allbinary_graphics_color_BasicColorUtil;
static import org_allbinary_image_sprite_AnimationFactorySpriteScaleUtil;
static import org_allbinary_logic_math_PrimitiveIntUtil;
static import org_allbinary_animation_image_sprite_SpriteIndexedAnimation;
static import org_allbinary_animation_image_sprite_AdjustedSpriteIndexedAnimation;

class OneRowSpriteIndexedAnimationFactory : org_allbinary_animation_image_BaseImageAnimationFactory.BaseImageAnimationFactory
{
    alias Image = javax_microedition_lcdui_Image.Image;
    alias Sprite = javax_microedition_lcdui_game_Sprite.Sprite;
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias AnimationBehaviorFactory = org_allbinary_animation_AnimationBehaviorFactory.AnimationBehaviorFactory;
    alias BaseImageAnimationFactory = org_allbinary_animation_image_BaseImageAnimationFactory.BaseImageAnimationFactory;
    alias BasicColorUtil = org_allbinary_graphics_color_BasicColorUtil.BasicColorUtil;
    alias AnimationFactorySpriteScaleUtil = org_allbinary_image_sprite_AnimationFactorySpriteScaleUtil.AnimationFactorySpriteScaleUtil;
    alias PrimitiveIntUtil = org_allbinary_logic_math_PrimitiveIntUtil.PrimitiveIntUtil;
    alias SpriteIndexedAnimation = org_allbinary_animation_image_sprite_SpriteIndexedAnimation.SpriteIndexedAnimation;
    alias AdjustedSpriteIndexedAnimation = org_allbinary_animation_image_sprite_AdjustedSpriteIndexedAnimation.AdjustedSpriteIndexedAnimation;
    private AnimationFactorySpriteScaleUtil animationFactorySpriteScaleUtil;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_OneRowSpriteIndexedAnimationFactory()
{
    this.animationFactorySpriteScaleUtil = AnimationFactorySpriteScaleUtil.getInstance();
}
    static if (__traits(hasMember, org_allbinary_animation_image_BaseImageAnimationFactory.BaseImageAnimationFactory, "getInstance") && __traits(getOverloads, org_allbinary_animation_image_BaseImageAnimationFactory.BaseImageAnimationFactory, "getInstance").length > 0) alias getInstance = org_allbinary_animation_image_BaseImageAnimationFactory.BaseImageAnimationFactory.getInstance;
    

    static OneRowSpriteIndexedAnimationFactory createFactoryDX(Image image, int dx, AnimationBehaviorFactory animationBehaviorFactory)
    {
        OneRowSpriteIndexedAnimationFactory oneRowSpriteIndexedAnimationFactory = new OneRowSpriteIndexedAnimationFactory(image, PrimitiveIntUtil.getArrayInstance(), image.getHeight(), image.getHeight(), 0, 0, animationBehaviorFactory);
        oneRowSpriteIndexedAnimationFactory.initW(dx);
        return oneRowSpriteIndexedAnimationFactory;
    }
    

    static OneRowSpriteIndexedAnimationFactory createFactoryDXY(Image image, int dx, int dy, AnimationBehaviorFactory animationBehaviorFactory)
    {
        OneRowSpriteIndexedAnimationFactory oneRowSpriteIndexedAnimationFactory = new OneRowSpriteIndexedAnimationFactory(image, PrimitiveIntUtil.getArrayInstance(), image.getHeight(), image.getHeight(), 0, 0, animationBehaviorFactory);
        oneRowSpriteIndexedAnimationFactory.init_(dx, dy);
        return oneRowSpriteIndexedAnimationFactory;
    }
    

    static OneRowSpriteIndexedAnimationFactory createFactoryWH(Image image, int width, int height, AnimationBehaviorFactory animationBehaviorFactory)
    {
        return new OneRowSpriteIndexedAnimationFactory(image, PrimitiveIntUtil.getArrayInstance(), width, height, 0, 0, animationBehaviorFactory);
    }
    

    static OneRowSpriteIndexedAnimationFactory createFactory(Image image, AnimationBehaviorFactory animationBehaviorFactory)
    {
        return new OneRowSpriteIndexedAnimationFactory(image, PrimitiveIntUtil.getArrayInstance(), image.getHeight(), image.getHeight(), 0, 0, animationBehaviorFactory);
    }
    

    this(Image image, int[] sequenceArray, int width, int height, int dx, int dy, AnimationBehaviorFactory animationBehaviorFactory)
    {
        super(image, sequenceArray, width, height, dx, dy, animationBehaviorFactory);
        this.jfields_OneRowSpriteIndexedAnimationFactory();
    }
    

    void init_(int dx, int dy)
    {
        this.animationFactoryInitializationVisitor.dx = dx;
        this.animationFactoryInitializationVisitor.dy = dy;
    }
    

    void initW(int dx)
    {
        this.init_(dx, 0);
        this.animationFactoryInitializationVisitor.dx += -(this.animationFactoryInitializationVisitor.width >> 2);
    }
    

    override Animation getInstance(int instanceId)
    {
        Sprite sprite = this.animationFactorySpriteScaleUtil.createImage(this.getImage(), this.animationFactoryInitializationVisitor.width, this.animationFactoryInitializationVisitor.height, this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight);
        if (this.animationFactoryInitializationVisitor.dx != 0 || this.animationFactoryInitializationVisitor.dy != 0) {
            return new AdjustedSpriteIndexedAnimation(sprite, this.getImage(), BasicColorUtil.getInstance().ZERO_ARRAY, this.animationFactoryInitializationVisitor.dx, this.animationFactoryInitializationVisitor.dy, this.animationBehaviorFactory.getOrCreateInstance());
        } else {
            return new SpriteIndexedAnimation(sprite, this.getImage(), BasicColorUtil.getInstance().ZERO_ARRAY, this.animationBehaviorFactory.getOrCreateInstance());
        }
        return null;
    }
}

