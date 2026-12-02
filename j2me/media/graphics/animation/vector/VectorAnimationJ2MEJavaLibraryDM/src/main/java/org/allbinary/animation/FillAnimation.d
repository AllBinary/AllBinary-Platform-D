// Generated Code Do Not Modify
module org_allbinary_animation_FillAnimation;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_animation_IndexedAnimation;
static import org_allbinary_animation_AnimationBehavior;

class FillAnimation : org_allbinary_animation_IndexedAnimation.IndexedAnimation
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias IndexedAnimation = org_allbinary_animation_IndexedAnimation.IndexedAnimation;
    alias AnimationBehavior = org_allbinary_animation_AnimationBehavior.AnimationBehavior;
    private int[] pixelBuffer;
    private int width;
    private int height;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "setBasicColorP") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "setBasicColorP").length > 0) alias setBasicColorP = org_allbinary_animation_IndexedAnimation.IndexedAnimation.setBasicColorP;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "changeBasicColor") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "changeBasicColor").length > 0) alias changeBasicColor = org_allbinary_animation_IndexedAnimation.IndexedAnimation.changeBasicColor;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "setAlpha") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "setAlpha").length > 0) alias setAlpha = org_allbinary_animation_IndexedAnimation.IndexedAnimation.setAlpha;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "setScale") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "setScale").length > 0) alias setScale = org_allbinary_animation_IndexedAnimation.IndexedAnimation.setScale;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "setMaxScale") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "setMaxScale").length > 0) alias setMaxScale = org_allbinary_animation_IndexedAnimation.IndexedAnimation.setMaxScale;
    

    this(int[] pixelBuffer, int width, int height, AnimationBehavior animationBehavior)
    {
        super(animationBehavior);
        this.width = 100;
        this.height = 100;
        this.pixelBuffer = pixelBuffer;
    }
    

    override void setBasicColorP(BasicColor basicColor)
    {
        bool changed = false;
        if (this.getBasicColorP() is null || this.getBasicColorP().intValue() != basicColor.intValue()) {
            changed = true;
        }
        super.setBasicColorP(basicColor);
        if (changed) {
            this.updateModifiers();
        }
    }
    

    override void changeBasicColor(BasicColor basicColor)
    {
        bool changed = false;
        if (this.getChangeBasicColor() is null || this.getChangeBasicColor().intValue() != basicColor.intValue()) {
            changed = true;
        }
        super.changeBasicColor(basicColor);
        if (changed) {
            this.updateModifiers();
        }
    }
    

    override void setAlpha(int alpha)
    {
        bool changed = false;
        if (this.alphaP != alpha) {
            changed = true;
        }
        super.setAlpha(alpha);
        if (changed) {
            this.updateModifiers();
        }
    }
    

    override void setScale(float scaleX, float scaleY)
    {
    }
    

    override void setMaxScale(float maxScaleX, float maxScaleY)
    {
    }
    

    private void updateModifiers()
    {
    }
    

    void paint(Graphics g)
    {
        g.drawRGB(pixelBuffer, 0, width, 0, 0, width, height, true);
    }
}

