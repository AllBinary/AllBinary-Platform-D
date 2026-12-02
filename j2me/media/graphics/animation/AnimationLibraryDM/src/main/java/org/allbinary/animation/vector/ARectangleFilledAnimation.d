// Generated Code Do Not Modify
module org_allbinary_animation_vector_ARectangleFilledAnimation;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_animation_vector_RectangleFilledAnimation;

class ARectangleFilledAnimation : org_allbinary_animation_vector_RectangleFilledAnimation.RectangleFilledAnimation
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias RectangleFilledAnimation = org_allbinary_animation_vector_RectangleFilledAnimation.RectangleFilledAnimation;
    int x;
    int y;
    static if (__traits(hasMember, org_allbinary_animation_vector_RectangleFilledAnimation.RectangleFilledAnimation, "nextFrame") && __traits(getOverloads, org_allbinary_animation_vector_RectangleFilledAnimation.RectangleFilledAnimation, "nextFrame").length > 0) alias nextFrame = org_allbinary_animation_vector_RectangleFilledAnimation.RectangleFilledAnimation.nextFrame;
    static if (__traits(hasMember, org_allbinary_animation_vector_RectangleFilledAnimation.RectangleFilledAnimation, "paintXY") && __traits(getOverloads, org_allbinary_animation_vector_RectangleFilledAnimation.RectangleFilledAnimation, "paintXY").length > 0) alias paintXY = org_allbinary_animation_vector_RectangleFilledAnimation.RectangleFilledAnimation.paintXY;
    

    this()
    {
        super(0, 0, BasicColorFactory.getInstance().BLACK);
    }
    

    override void nextFrame()
    {
    }
    

    override void paintXY(Graphics graphics, int unusedX, int unusedY)
    {
        super.paintXY(graphics, this.x, this.y);
    }
}

