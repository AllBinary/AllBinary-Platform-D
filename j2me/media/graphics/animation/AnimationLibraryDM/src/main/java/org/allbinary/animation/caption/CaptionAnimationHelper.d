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
module org_allbinary_animation_caption_CaptionAnimationHelper;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_animation_Animation;
static import org_allbinary_animation_AnimationBehavior;
static import org_allbinary_animation_NullAnimationFactory;
static import org_allbinary_animation_text_TextAnimation;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_time_GameTickTimeDelayHelperFactory;
static import org_allbinary_time_TimeDelayHelper;
static import org_allbinary_animation_caption_CaptionAnimationHelperBase;
static import org_allbinary_animation_caption_CaptionAnimation;

class CaptionAnimationHelper : org_allbinary_animation_caption_CaptionAnimationHelperBase.CaptionAnimationHelperBase
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias AnimationBehavior = org_allbinary_animation_AnimationBehavior.AnimationBehavior;
    alias NullAnimationFactory = org_allbinary_animation_NullAnimationFactory.NullAnimationFactory;
    alias TextAnimation = org_allbinary_animation_text_TextAnimation.TextAnimation;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias GameTickTimeDelayHelperFactory = org_allbinary_time_GameTickTimeDelayHelperFactory.GameTickTimeDelayHelperFactory;
    alias TimeDelayHelper = org_allbinary_time_TimeDelayHelper.TimeDelayHelper;
    alias CaptionAnimationHelperBase = org_allbinary_animation_caption_CaptionAnimationHelperBase.CaptionAnimationHelperBase;
    alias CaptionAnimation = org_allbinary_animation_caption_CaptionAnimation.CaptionAnimation;
    private TimeDelayHelper timeHelper;
    private TextAnimation textAnimation;
    private Animation captionAnimation;
    private Animation animation;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_CaptionAnimationHelper()
{
    this.timeHelper = new TimeDelayHelper(620);
    this.textAnimation = new TextAnimation(StringUtil.getInstance().EMPTY_STRING, AnimationBehavior.getInstance());
    this.animation = NullAnimationFactory.getFactoryInstance().getInstance(0);
}
    static if (__traits(hasMember, org_allbinary_animation_caption_CaptionAnimationHelperBase.CaptionAnimationHelperBase, "isShowing") && __traits(getOverloads, org_allbinary_animation_caption_CaptionAnimationHelperBase.CaptionAnimationHelperBase, "isShowing").length > 0) alias isShowing = org_allbinary_animation_caption_CaptionAnimationHelperBase.CaptionAnimationHelperBase.isShowing;
    static if (__traits(hasMember, org_allbinary_animation_caption_CaptionAnimationHelperBase.CaptionAnimationHelperBase, "tick") && __traits(getOverloads, org_allbinary_animation_caption_CaptionAnimationHelperBase.CaptionAnimationHelperBase, "tick").length > 0) alias tick = org_allbinary_animation_caption_CaptionAnimationHelperBase.CaptionAnimationHelperBase.tick;
    static if (__traits(hasMember, org_allbinary_animation_caption_CaptionAnimationHelperBase.CaptionAnimationHelperBase, "update") && __traits(getOverloads, org_allbinary_animation_caption_CaptionAnimationHelperBase.CaptionAnimationHelperBase, "update").length > 0) alias update = org_allbinary_animation_caption_CaptionAnimationHelperBase.CaptionAnimationHelperBase.update;
    static if (__traits(hasMember, org_allbinary_animation_caption_CaptionAnimationHelperBase.CaptionAnimationHelperBase, "paintXY") && __traits(getOverloads, org_allbinary_animation_caption_CaptionAnimationHelperBase.CaptionAnimationHelperBase, "paintXY").length > 0) alias paintXY = org_allbinary_animation_caption_CaptionAnimationHelperBase.CaptionAnimationHelperBase.paintXY;
    

    this(Animation captionAnimation, int captionDx, int captionDy, int dx, int dy)
    {
        this.jfields_CaptionAnimationHelper();
        this.captionAnimation = new CaptionAnimation(captionAnimation, this.textAnimation, captionDx, captionDy, dx, dy);
    }
    

    override bool isShowing()
    {
        if (this.animation is this.captionAnimation) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    override void tick()
    {
        if (this.timeHelper.isTime(GameTickTimeDelayHelperFactory.getInstance().startTime)) {
            this.animation = NullAnimationFactory.getFactoryInstance().getInstance(0);
        }
    }
    

    override void update(string message, BasicColor basicColor)
    {
        this.textAnimation.setBasicColorP(basicColor);
        this.textAnimation.setText(message);
        this.animation = this.captionAnimation;
        this.timeHelper.setStartTimeTNT();
    }
    

    override void paintXY(Graphics graphics, int x, int y)
    {
        this.animation.paintXY(graphics, x, y);
    }
}

