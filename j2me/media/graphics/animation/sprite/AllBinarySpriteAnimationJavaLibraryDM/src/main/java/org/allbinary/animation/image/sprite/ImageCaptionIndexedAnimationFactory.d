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
module org_allbinary_animation_image_sprite_ImageCaptionIndexedAnimationFactory;

import jall;
static import javax_microedition_lcdui_Image;
static import javax_microedition_lcdui_game_Sprite;
static import javax_microedition_media_Player;
static import org_allbinary_animation_Animation;
static import org_allbinary_animation_AnimationBehaviorFactory;
static import org_allbinary_animation_AnimationInterfaceFactoryInterface;
static import org_allbinary_animation_IndexedAnimation;
static import org_allbinary_animation_caption_CaptionIndexedAnimation;
static import org_allbinary_animation_image_ImageAnimation;
static import org_allbinary_graphics_color_BasicColorUtil;
static import org_allbinary_image_AnimationFactoryImageScaleUtil;
static import org_allbinary_image_sprite_AnimationFactorySpriteScaleUtil;
static import org_allbinary_logic_communication_log_ForcedLogUtil;
static import org_allbinary_media_ScaleProperties;
static import org_allbinary_media_audio_Sound;
static import org_allbinary_animation_image_sprite_SpriteIndexedAnimation;

class ImageCaptionIndexedAnimationFactory : JObjectBase, org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface
{
    alias Image = javax_microedition_lcdui_Image.Image;
    alias Sprite = javax_microedition_lcdui_game_Sprite.Sprite;
    alias Player = javax_microedition_media_Player.Player;
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias AnimationBehaviorFactory = org_allbinary_animation_AnimationBehaviorFactory.AnimationBehaviorFactory;
    alias AnimationInterfaceFactoryInterface = org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface;
    alias IndexedAnimation = org_allbinary_animation_IndexedAnimation.IndexedAnimation;
    alias CaptionIndexedAnimation = org_allbinary_animation_caption_CaptionIndexedAnimation.CaptionIndexedAnimation;
    alias ImageAnimation = org_allbinary_animation_image_ImageAnimation.ImageAnimation;
    alias BasicColorUtil = org_allbinary_graphics_color_BasicColorUtil.BasicColorUtil;
    alias AnimationFactoryImageScaleUtil = org_allbinary_image_AnimationFactoryImageScaleUtil.AnimationFactoryImageScaleUtil;
    alias AnimationFactorySpriteScaleUtil = org_allbinary_image_sprite_AnimationFactorySpriteScaleUtil.AnimationFactorySpriteScaleUtil;
    alias ForcedLogUtil = org_allbinary_logic_communication_log_ForcedLogUtil.ForcedLogUtil;
    alias ScaleProperties = org_allbinary_media_ScaleProperties.ScaleProperties;
    alias Sound = org_allbinary_media_audio_Sound.Sound;
    alias SpriteIndexedAnimation = org_allbinary_animation_image_sprite_SpriteIndexedAnimation.SpriteIndexedAnimation;
    AnimationFactoryImageScaleUtil animationFactoryImageScaleUtil;
    private AnimationFactorySpriteScaleUtil animationFactorySpriteScaleUtil;
    private Image captionImage;
    private Image spriteMovieImage;
    private int frameWidth;
    private int frameHeight;
    private int captionDx;
    private int captionDy;
    private int dx;
    private int dy;
    private int time;
    private Sound soundInterface;
    ScaleProperties scaleProperties;
    private AnimationBehaviorFactory animationBehaviorFactory;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ImageCaptionIndexedAnimationFactory()
{
    this.animationFactoryImageScaleUtil = AnimationFactoryImageScaleUtil.getInstance();
    this.animationFactorySpriteScaleUtil = AnimationFactorySpriteScaleUtil.getInstance();
    this.scaleProperties = ScaleProperties.instance;
}
    

    this(Image captionImage, Image spriteMovieImage, Sound soundInterface, int frameWidth, int frameHeight, int captionDx, int captionDy, int dx, int dy, int time, AnimationBehaviorFactory animationBehaviorFactory)
    {
        this.jfields_ImageCaptionIndexedAnimationFactory();
        if (animationBehaviorFactory is AnimationBehaviorFactory.getInstance()) {
            ForcedLogUtil.log("Using default AnimationBehaviorFactory with IndexedAnimationFactory", this);
        }
        this.captionImage = captionImage;
        this.spriteMovieImage = spriteMovieImage;
        this.frameWidth = frameWidth;
        this.frameHeight = frameHeight;
        this.captionDx = captionDx;
        this.captionDy = captionDy;
        this.dx = dx;
        this.dy = dy;
        this.time = time;
        this.soundInterface = soundInterface;
        this.animationBehaviorFactory = animationBehaviorFactory;
    }
    

    Animation getInstance(int instanceId)
    {
        Image scaledImage = this.animationFactoryImageScaleUtil.createImage(this.captionImage, this.captionImage.getWidth(), this.captionImage.getHeight(), this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight);
        Animation animationInterface = new ImageAnimation(scaledImage, this.animationBehaviorFactory.getOrCreateInstance());
        Sprite sprite = this.animationFactorySpriteScaleUtil.createImage(this.spriteMovieImage, this.frameWidth, this.frameHeight, this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight);
        IndexedAnimation movieIndexedAnimationInterface = new SpriteIndexedAnimation(sprite, this.spriteMovieImage, BasicColorUtil.getInstance().ZERO_ARRAY, this.animationBehaviorFactory.getOrCreateInstance());
        Player player = this.soundInterface.getPlayerP();
        if (player is null) {
            throw jthrowable(new JException("Sound Was not Initialized"));
        }
        return new CaptionIndexedAnimation(animationInterface, movieIndexedAnimationInterface, player, this.captionDx, this.captionDy, this.dx, this.dy, this.time, this.animationBehaviorFactory.getOrCreateInstance());
    }
    

    void setInitialScale(ScaleProperties scaleProperties)
    {
        this.scaleProperties = scaleProperties;
    }
}

