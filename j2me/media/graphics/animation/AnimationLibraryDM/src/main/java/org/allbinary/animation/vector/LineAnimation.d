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
module org_allbinary_animation_vector_LineAnimation;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_animation_Animation;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_color_ColorCompositeInterface;
static import org_allbinary_layer_PositionInterface;
static import org_allbinary_logic_NullUtil;

class LineAnimation : org_allbinary_animation_Animation.Animation, org_allbinary_graphics_color_ColorCompositeInterface.ColorCompositeInterface, org_allbinary_layer_PositionInterface.PositionInterface
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias ColorCompositeInterface = org_allbinary_graphics_color_ColorCompositeInterface.ColorCompositeInterface;
    alias PositionInterface = org_allbinary_layer_PositionInterface.PositionInterface;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    private int[][] newLine;
    private int[][] tempLine;
    private int[][] line;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_LineAnimation()
{
    this.newLine = new int[][](2, 2);
    this.tempLine = NullUtil.getInstance().NULL_INT_ARRAY_ARRAY;
    this.line = new int[][](2, 2);
}
    static if (__traits(hasMember, org_allbinary_animation_Animation.Animation, "paintXY") && __traits(getOverloads, org_allbinary_animation_Animation.Animation, "paintXY").length > 0) alias paintXY = org_allbinary_animation_Animation.Animation.paintXY;
    static if (__traits(hasMember, org_allbinary_animation_Animation.Animation, "nextFrame") && __traits(getOverloads, org_allbinary_animation_Animation.Animation, "nextFrame").length > 0) alias nextFrame = org_allbinary_animation_Animation.Animation.nextFrame;
    static if (__traits(hasMember, org_allbinary_animation_Animation.Animation, "getBasicColorP") && __traits(getOverloads, org_allbinary_animation_Animation.Animation, "getBasicColorP").length > 0) alias getBasicColorP = org_allbinary_animation_Animation.Animation.getBasicColorP;
    static if (__traits(hasMember, org_allbinary_animation_Animation.Animation, "setBasicColorP") && __traits(getOverloads, org_allbinary_animation_Animation.Animation, "setBasicColorP").length > 0) alias setBasicColorP = org_allbinary_animation_Animation.Animation.setBasicColorP;
    

    this(BasicColor basicColor)
    {
        this.jfields_LineAnimation();
        this.setBasicColorP(basicColor);
    }
    

    void init_(int x, int y)
    {
        this.newLine[0][0] = x;
        this.newLine[0][1] = y;
        this.newLine[1][0] = x;
        this.newLine[1][1] = y;
        this.tempLine = this.line;
        this.line = this.newLine;
        this.newLine = this.tempLine;
    }
    

    void setPosition(int x, int y, int z)
    {
        this.newLine[0][0] = this.line[1][0];
        this.newLine[0][1] = this.line[1][1];
        this.newLine[1][0] = x;
        this.newLine[1][1] = y;
        this.tempLine = this.line;
        this.line = this.newLine;
        this.newLine = this.tempLine;
    }
    

    override void paintXY(Graphics graphics, int x, int y)
    {
        int[][] currentLine = this.line;
        this.basicSetColorUtil.setBasicColorP3(graphics, this.getBasicColorP(), this.getColor());
        graphics.drawLine(currentLine[0][0], currentLine[0][1], currentLine[1][0], currentLine[1][1]);
    }
    

    override void nextFrame()
    {
    }
    

    override BasicColor getBasicColorP()
    {
        return super.getBasicColorP();
    }
    

    override void setBasicColorP(BasicColor basicColor)
    {
        super.setBasicColorP(basicColor);
    }
}

