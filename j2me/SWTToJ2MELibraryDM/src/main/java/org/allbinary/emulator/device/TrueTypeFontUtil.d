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
module org_allbinary_emulator_device_TrueTypeFontUtil;

import jall;
static import javax_microedition_khronos_opengles_GL10;
static import javax_microedition_lcdui_Graphics;
static import javax_microedition_lcdui_Image;
static import org_eclipse_swt_SWT;
static import org_eclipse_swt_graphics_ImageData;
static import org_eclipse_swt_graphics_ImageLoader;
static import org_eclipse_swt_graphics_PaletteData;
static import org_allbinary_AvianUtil;
static import org_allbinary_data_resource_ResourceUtil;
static import org_allbinary_graphics_PointFactory;
static import org_allbinary_graphics_Rectangle;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_graphics_displayable_CanvasStrings;
static import org_allbinary_graphics_opengles_OpenGLCapabilities;
static import org_allbinary_image_PreResourceImageUtil;
static import org_allbinary_image_opengles_OpenGLESImage;
static import org_allbinary_logic_communication_log_PreLogUtil;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_emulator_device_TrueTypeFontUtilBase;

//TTF
class TrueTypeFontUtil : org_allbinary_emulator_device_TrueTypeFontUtilBase.TrueTypeFontUtilBase
{
    alias GL10 = javax_microedition_khronos_opengles_GL10.GL10;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Image = javax_microedition_lcdui_Image.Image;
    alias SWT = org_eclipse_swt_SWT.SWT;
    alias ImageData = org_eclipse_swt_graphics_ImageData.ImageData;
    alias ImageLoader = org_eclipse_swt_graphics_ImageLoader.ImageLoader;
    alias PaletteData = org_eclipse_swt_graphics_PaletteData.PaletteData;
    alias AvianUtil = org_allbinary_AvianUtil.AvianUtil;
    alias ResourceUtil = org_allbinary_data_resource_ResourceUtil.ResourceUtil;
    alias PointFactory = org_allbinary_graphics_PointFactory.PointFactory;
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias CanvasStrings = org_allbinary_graphics_displayable_CanvasStrings.CanvasStrings;
    alias OpenGLCapabilities = org_allbinary_graphics_opengles_OpenGLCapabilities.OpenGLCapabilities;
    alias PreResourceImageUtil = org_allbinary_image_PreResourceImageUtil.PreResourceImageUtil;
    alias OpenGLESImage = org_allbinary_image_opengles_OpenGLESImage.OpenGLESImage;
    alias PreLogUtil = org_allbinary_logic_communication_log_PreLogUtil.PreLogUtil;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias TrueTypeFontUtilBase = org_allbinary_emulator_device_TrueTypeFontUtilBase.TrueTypeFontUtilBase;
    private PreResourceImageUtil preResourceImageUtil;
    private float[] widthFloatArray;
    OpenGLESImage fontImage;
    private float widthScale = 0;
    private static __gshared TrueTypeFontUtil jcell_instance;
    private static ref TrueTypeFontUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new TrueTypeFontUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_TrueTypeFontUtil()
{
    this.preResourceImageUtil = PreResourceImageUtil.getInstance();
    this.fontImage = OpenGLESImage.NULL_OPENGL_IMAGE;
}
    

    static TrueTypeFontUtil getInstance()
    {
        return TrueTypeFontUtil.instance;
    }
    

    this()
    {
        super(2);
        this.jfields_TrueTypeFontUtil();
        if (AvianUtil.isAvian()) {
            this.widthFloatArray = jtyped(cast(float[])[1504.0f, 967.0f, 527.0f, 961.0f, 957.0f, 1087.0f, 920.0f, 954.0f, 973.0f, 961.0f, 955.0f, 1296.0f, 1013.0f, 1106.0f, 1167.0f, 815.0f, 815.0f, 1216.0f, 1110.0f, 170.0f, 520.0f, 1056.0f, 815.0f, 1448.0f, 1142.0f, 1345.0f, 927.0f, 1345.0f, 1030.0f, 920.0f, 1096.0f, 1119.0f, 1219.0f, 1841.0f, 1166.0f, 1147.0f, 1005.0f, 879.0f, 965.0f, 792.0f, 964.0f, 927.0f, 753.0f, 1034.0f, 916.0f, 196.0f, 469.0f, 877.0f, 166.0f, 1563.0f, 916.0f, 1007.0f, 965.0f, 964.0f, 631.0f, 777.0f, 649.0f, 917.0f, 1026.0f, 1548.0f, 993.0f, 1028.0f, 795.0f, 241.0f, 798.0f, 241.0f, 905.0f, 1477.0f, 393.0f, 961.0f, 961.0f, 961.0f, 961.0f, 555.0f, 1029.0f, 1010.0f, 1378.0f, 952.0f, 952.0f, 952.0f, 952.0f, 463.0f, 463.0f, 926.0f, 961.0f, 491.0f, 930.0f, 457.0f, 457.0f, 644.0f, 643.0f, 326.0f, 186.0f, 1219.0f, 241.0f, 1599.0f, 961.0f, 302.0f, 711.0f, 961.0f, 961.0f, 710.0f, 141.0f, 1504.0f, 1504.0f, 1504.0f, 1504.0f, 1504.0f, 1504.0f, 1504.0f, 1504.0f]);
        } else {
            this.widthFloatArray = jtyped(cast(float[])[1504.0f, 967.0f, 527.0f, 961.0f, 957.0f, 1087.0f, 920.0f, 954.0f, 973.0f, 961.0f, 955.0f, 1296.0f, 1013.0f, 1106.0f, 1167.0f, 815.0f, 815.0f, 1216.0f, 1110.0f, 170.0f, 520.0f, 1056.0f, 815.0f, 1448.0f, 1142.0f, 1345.0f, 927.0f, 1345.0f, 1030.0f, 920.0f, 1096.0f, 1119.0f, 1219.0f, 1841.0f, 1166.0f, 1147.0f, 1005.0f, 879.0f, 965.0f, 792.0f, 964.0f, 927.0f, 753.0f, 1034.0f, 916.0f, 196.0f, 469.0f, 877.0f, 166.0f, 1563.0f, 916.0f, 1007.0f, 965.0f, 964.0f, 631.0f, 777.0f, 649.0f, 917.0f, 1026.0f, 1548.0f, 993.0f, 1028.0f, 795.0f, 241.0f, 798.0f, 241.0f, 905.0f, 1477.0f, 393.0f, 961.0f, 555.0f, 1029.0f, 1010.0f, 1378.0f, 952.0f, 463.0f, 463.0f, 926.0f, 961.0f, 491.0f, 930.0f, 457.0f, 457.0f, 644.0f, 643.0f, 326.0f, 186.0f, 1219.0f, 241.0f, 1599.0f, 961.0f, 302.0f, 711.0f, 961.0f, 961.0f, 710.0f, 141.0f, 1504.0f, 1504.0f]);
        }
        this.widthScale = ((this.scale == 2) ? 1.2f : 1.0f);
    }
    

    Image getFontBitmapGL(GL10 gl, string filename, int cellSize, BasicColor basicColor)
    {
        try {
            if (this.fontImage is OpenGLESImage.NULL_OPENGL_IMAGE) {
                CanvasStrings canvasStrings = CanvasStrings.getInstance();
                OpenGLCapabilities openGLCapabilities = OpenGLCapabilities.getInstance();
                if (openGLCapabilities.isTextureSizeValid(1024) && this.scale == 2) {
                    string FONT_ATLAS_1024 = "/font_1024.png";
                    Image image = Image.createImageFromInputStream(ResourceUtil.getInstance().getResourceAsStream(FONT_ATLAS_1024));
                    image.setName(canvasStrings.FONT_ATLAS);
                    this.fontImage = jcast!(OpenGLESImage)(this.preResourceImageUtil.encapsulate(image));
                } else if (openGLCapabilities.isTextureSizeValid(512)) {
                    string FONT_ATLAS_512 = "/font_512.png";
                    Image image = Image.createImageFromInputStream(ResourceUtil.getInstance().getResourceAsStream(FONT_ATLAS_512));
                    image.setName(canvasStrings.FONT_ATLAS);
                    this.fontImage = jcast!(OpenGLESImage)(this.preResourceImageUtil.encapsulate(image));
                } else {
                    string FONT_ATLAS_512 = "/font_512.png";
                    Image image = Image.createImageFromInputStream(ResourceUtil.getInstance().getResourceAsStream(FONT_ATLAS_512));
                    image.setName(canvasStrings.FONT_ATLAS);
                    this.fontImage = jcast!(OpenGLESImage)(this.preResourceImageUtil.encapsulate(image));
                }
                return this.fontImage;
            } else {
                return this.fontImage;
            }
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            PreLogUtil.putOE(commonStrings.EXCEPTION, this, commonStrings.EXCEPTION, e);
            throw jthrowable(new JRuntimeException());
        }
        return null;
    }
    

    void saveFontAtlasAsFile()
    {
        Image image = this.getFontBitmap(null, cellSize, BasicColorFactory.getInstance().WHITE);
        ImageLoader imageLoader = new ImageLoader();
        int width = image.getWidth();
        int height = image.getHeight();
        int[] pixels = new int[](width * height);
        image.getRGB(pixels, 0, width, 0, 0, width, height);
        ImageData imageData = new ImageData(width, height, 32, new PaletteData(0xFF0000, 0xFF00, 0xFF));
        for (int index = 0; index < cast(int) pixels.length; index++) {
            pixels[index] &= 0xFFFFFF;
        }
        for (int row = 0; row < height; row++) {
            imageData.setPixels(0, row, width, pixels, row * width);
        }
        imageData.transparentPixel = imageData.getPixel(0, 0);
        imageLoader.data = jtyped(cast(ImageData[])[imageData]);
        imageLoader.save(CommonSeps.getInstance().PERIOD ~ CanvasStrings.getInstance().FONT_ATLAS, SWT.IMAGE_PNG);
    }
    

    Image getFontBitmap(string filename, int cellSize, BasicColor basicColor)
    {
        int cellsPerRow2 = this.CELLS_PER_ROW * 2;
        int cellsPerRow3 = this.CELLS_PER_ROW * 3;
        int cellsPerRow4 = this.CELLS_PER_ROW * 4;
        int cellsPerRow5 = this.CELLS_PER_ROW * 5;
        int cellsPerRow6 = this.CELLS_PER_ROW * 6;
        int cellsPerRow7 = this.CELLS_PER_ROW * 7;
        Image image = Image.createImage(textureSize, textureSize);
        Graphics graphics = image.getGraphics();
        graphics.setColor(basicColor.intValue());
        int biggestHeight = 0;
        Rectangle bounds = new Rectangle(PointFactory.getInstance().createXY(0, 0), cellSize, cellSize);
        int x;
        int y;
        for (int index = 0; index < size; index++) {
            this.characterArray[0] = jstring_charAt(pattern, index);
            _characterWidth[index] = bounds.getMaxX();
            if (bounds.getMaxY() - bounds.getPoint().getX() > biggestHeight) {
                biggestHeight = bounds.getMaxY() - bounds.getPoint().getX();
            }
            x = (index % this.CELLS_PER_ROW) * cellSize;
            x += (cellSize >> 1);
            x -= (_characterWidth[index] >> 1);
            y = -(cellSize >> 1);
            if (index >= this.CELLS_PER_ROW) {
                y += cellSize;
            }
            if (index >= cellsPerRow2) {
                y += cellSize;
            }
            if (index >= cellsPerRow3) {
                y += cellSize;
            }
            if (index >= cellsPerRow4) {
                y += cellSize;
            }
            if (index >= cellsPerRow5) {
                y += cellSize;
            }
            if (index >= cellsPerRow6) {
                y += cellSize;
            }
            if (index >= cellsPerRow7) {
                y += cellSize;
            }
            y += cellSize;
            y -= (cellSize >> 2);
            graphics.drawChar(this.characterArray[0], x, y, 0);
        }
        return image;
    }
    

    int[] getFontWidths(string filename, int fontSize)
    {
        CommonStrings commonStrings = CommonStrings.getInstance();
        for (int index = 0; index < size; index++) {
            this.characterArray[0] = jstring_charAt(pattern, index);
            if (this.characterArray[0] == cast(wchar) ' ') {
                _characterWidth[index] = (fontSize / 4);
            } else {
                int shortPatternIndex = jstring_indexOf(this.shortPattern, this.characterArray[0]);
                int w = jdoubleToInt((this.widthFloatArray[shortPatternIndex] / 75.0f)) + 19;
                _characterWidth[index] = w;
                if (this.characterArray[0] == cast(wchar) '.' || this.characterArray[0] == cast(wchar) '1') {
                    _characterWidth[index] += 4;
                }
                if (this.characterArray[0] >= cast(wchar) 'a' && this.characterArray[0] < cast(wchar) 'k') {
                    _characterWidth[index] -= 2;
                }
                if (this.characterArray[0] >= cast(wchar) 'k' && this.characterArray[0] < cast(wchar) 'v') {
                    _characterWidth[index] -= 4;
                }
                if (this.characterArray[0] >= cast(wchar) 'v' && this.characterArray[0] < cast(wchar) 'z') {
                    _characterWidth[index] -= 8;
                }
                if (this.characterArray[0] == cast(wchar) 'D') {
                    _characterWidth[index] -= 4;
                }
                if (this.characterArray[0] >= cast(wchar) 'A' && this.characterArray[0] <= cast(wchar) 'Z') {
                    _characterWidth[index] -= 2;
                }
            }
            _characterWidth[index] = cast(int) ((_characterWidth[index] * this.widthScale));
        }
        return _characterWidth;
    }
}

