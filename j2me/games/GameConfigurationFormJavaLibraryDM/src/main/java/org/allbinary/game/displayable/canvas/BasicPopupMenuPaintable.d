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
module org_allbinary_game_displayable_canvas_BasicPopupMenuPaintable;

import jall;
static import javax_microedition_lcdui_Font;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_AndroidUtil;
static import org_allbinary_J2MEUtil;
static import org_allbinary_animation_Animation;
static import org_allbinary_animation_NullAnimationFactory;
static import org_allbinary_animation_vector_RectangleFilledAnimation;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_game_layer_SWTUtil;
static import org_allbinary_graphics_GPoint;
static import org_allbinary_graphics_Rectangle;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_graphics_color_BasicColorSetUtil;
static import org_allbinary_graphics_draw_DrawVerticalStringUtil;
static import org_allbinary_graphics_font_MyFontProcessor;
static import org_allbinary_graphics_font_UpdateMyFontInterface;
static import org_allbinary_graphics_font_UpdateMyFontProcessor;
static import org_allbinary_graphics_opengles_OpenGLFeatureFactory;
static import org_allbinary_graphics_opengles_OpenGLFeatureUtil;
static import org_allbinary_graphics_paint_Paintable;
static import org_allbinary_graphics_threed_SWTJOGLProcessor;

class BasicPopupMenuPaintable : org_allbinary_graphics_paint_Paintable.Paintable, org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface
{
    alias Font = javax_microedition_lcdui_Font.Font;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias AndroidUtil = org_allbinary_AndroidUtil.AndroidUtil;
    alias J2MEUtil = org_allbinary_J2MEUtil.J2MEUtil;
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias NullAnimationFactory = org_allbinary_animation_NullAnimationFactory.NullAnimationFactory;
    alias RectangleFilledAnimation = org_allbinary_animation_vector_RectangleFilledAnimation.RectangleFilledAnimation;
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias SWTUtil = org_allbinary_game_layer_SWTUtil.SWTUtil;
    alias GPoint = org_allbinary_graphics_GPoint.GPoint;
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias BasicColorSetUtil = org_allbinary_graphics_color_BasicColorSetUtil.BasicColorSetUtil;
    alias DrawVerticalStringUtil = org_allbinary_graphics_draw_DrawVerticalStringUtil.DrawVerticalStringUtil;
    alias MyFontProcessor = org_allbinary_graphics_font_MyFontProcessor.MyFontProcessor;
    alias UpdateMyFontInterface = org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface;
    alias UpdateMyFontProcessor = org_allbinary_graphics_font_UpdateMyFontProcessor.UpdateMyFontProcessor;
    alias OpenGLFeatureFactory = org_allbinary_graphics_opengles_OpenGLFeatureFactory.OpenGLFeatureFactory;
    alias OpenGLFeatureUtil = org_allbinary_graphics_opengles_OpenGLFeatureUtil.OpenGLFeatureUtil;
    alias Paintable = org_allbinary_graphics_paint_Paintable.Paintable;
    alias SWTJOGLProcessor = org_allbinary_graphics_threed_SWTJOGLProcessor.SWTJOGLProcessor;
    BasicColorSetUtil basicSetColorUtil;
    private DrawVerticalStringUtil drawStringUtil;
    private string label;
    private BasicColor foregroundBasicColor;
    private MyFontProcessor myFontProcessor;
    private Rectangle rectangle;
    private int BORDER;
    private int heightOffset;
    private int offset;
    private Animation animationInterface;
    enum string NAME = "MENU";

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_BasicPopupMenuPaintable()
{
    this.basicSetColorUtil = BasicColorSetUtil.getInstance();
    this.drawStringUtil = DrawVerticalStringUtil.getInstance();
    this.myFontProcessor = new UpdateMyFontProcessor(this);
}
    static if (__traits(hasMember, org_allbinary_graphics_paint_Paintable.Paintable, "paint") && __traits(getOverloads, org_allbinary_graphics_paint_Paintable.Paintable, "paint").length > 0) alias paint = org_allbinary_graphics_paint_Paintable.Paintable.paint;
    

    this(Rectangle rectangle, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
    {
        this.jfields_BasicPopupMenuPaintable();
        this.foregroundBasicColor = foregroundBasicColor;
        this.label = BasicPopupMenuPaintable.NAME;
        this.rectangle = rectangle;
        if (J2MEUtil.isJ2ME() || J2MEUtil.isHTML()) {
            this.animationInterface = NullAnimationFactory.getFactoryInstance().getInstance(0);
        } else {
            this.animationInterface = new RectangleFilledAnimation(this.rectangle.getWidth(), this.rectangle.getHeight(), BasicColorFactory.getInstance().TRANSPARENT_GREY);
        }
        this.init_(rectangle);
    }
    

    void updateMeasurement(Graphics graphics)
    {
        Font font = graphics.getFont();
        Features features = Features.getInstance();
        bool isOpenGL = features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL);
        this.drawStringUtil.updateMeasurement(graphics, this.label);
        int BORDER = 0;
        if (J2MEUtil.isHTML() || isOpenGL) {
            BORDER = MyFontProcessor.defaultCharWidth(font) / 2;
        } else if (AndroidUtil.isAndroid() || J2MEUtil.isJ2SE() || SWTUtil.isSWT) {
            BORDER = MyFontProcessor.defaultCharWidth(font);
        } else {
            BORDER = MyFontProcessor.defaultCharWidth(font) * 2;
        }
        this.BORDER = BORDER;
        this.heightOffset = this.rectangle.getHeight() - (font.getHeight() * jlength(BasicPopupMenuPaintable.NAME));
        if (OpenGLFeatureUtil.getInstance().isAnyThreed()) {
            this.heightOffset -= font.getHeight() + 2;
            if (AndroidUtil.isAndroid()) {
                this.heightOffset = font.getHeight();
            } else {
                this.heightOffset -= font.getHeight() + 2;
            }
        }
        this.offset = (this.heightOffset >> 1) + ((SWTJOGLProcessor.getInstance().isJOGL() ? 4 : 0));
        this.myFontProcessor = MyFontProcessor.getInstance();
    }
    

    void init_(Rectangle rectangle)
    {
        this.rectangle = rectangle;
        int width = this.rectangle.getWidth();
        int height = this.rectangle.getHeight();
        if (J2MEUtil.isJ2ME() || J2MEUtil.isHTML()) {
        } else {
            RectangleFilledAnimation rectangleFilledAnimation = jcast!(RectangleFilledAnimation)(this.animationInterface);
            rectangleFilledAnimation.setWidth(width);
            rectangleFilledAnimation.setHeight(height);
        }
    }
    

    override void paint(Graphics graphics)
    {
        this.myFontProcessor.process(graphics);
        GPoint point = this.rectangle.getPoint();
        int x = point.getX();
        int y = point.getY();
        int width = this.rectangle.getWidth();
        int height = this.rectangle.getHeight();
        this.animationInterface.paintXY(graphics, x, y);
        this.basicSetColorUtil.setBasicColorP(graphics, this.foregroundBasicColor);
        this.drawStringUtil.paintVerticle(graphics, this.label, x + this.BORDER, y + this.offset, 0);
        graphics.drawRect(x, y, width, height);
    }
}

