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
module org_allbinary_media_image_ImageUtil;

import jall;
static import org_eclipse_swt_SWT;
static import org_eclipse_swt_widgets_Canvas;
static import org_eclipse_swt_widgets_Composite;
static import org_eclipse_swt_graphics_GC;
static import org_eclipse_swt_graphics_ImageData;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_string_CommonLabels;
static import org_eclipse_swt_events_PaintEvent;
static import org_eclipse_swt_events_PaintListener;
static import org_eclipse_swt_graphics_Transform;
static import org_eclipse_swt_widgets_Display;
static import org_microemu_app_BareMain;
static import org_eclipse_swt_graphics_Image;

class ImageUtil : JObjectBase
{
    alias SWT = org_eclipse_swt_SWT.SWT;
    alias Canvas = org_eclipse_swt_widgets_Canvas.Canvas;
    alias Composite = org_eclipse_swt_widgets_Composite.Composite;
    alias GC = org_eclipse_swt_graphics_GC.GC;
    alias ImageData = org_eclipse_swt_graphics_ImageData.ImageData;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias CommonLabels = org_allbinary_string_CommonLabels.CommonLabels;
    alias PaintEvent = org_eclipse_swt_events_PaintEvent.PaintEvent;
    alias PaintListener = org_eclipse_swt_events_PaintListener.PaintListener;
    alias Transform = org_eclipse_swt_graphics_Transform.Transform;
    alias Display = org_eclipse_swt_widgets_Display.Display;
    alias BareMain = org_microemu_app_BareMain.BareMain;
    alias Image = org_eclipse_swt_graphics_Image.Image;
    LogUtil logUtil;
    private CommonStrings commonStrings;
    private CommonSeps commonSeps;
    private string IIOIMAGE_POOL_NAME = "IIOIMAGE_POOL_NAME";
    private string CREATE_BUFFERED_IMAGE = "createBufferedImage";
    private static __gshared ImageUtil jcell_instance;
    private static ref ImageUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new ImageUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ImageUtil()
{
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.commonSeps = CommonSeps.getInstance();
}
    static if (__traits(hasMember, JObjectBase, "toString") && __traits(getOverloads, JObjectBase, "toString").length > 0) alias toString = JObjectBase.toString;
    

    static ImageUtil getInstance()
    {
        return ImageUtil.instance;
    }
    

    this()
    {
        this.jfields_ImageUtil();
        try {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
    }
    

    Image create(int width, int height)
    {
        Display display = BareMain.shell.getDisplay();
        return new Image(display, width, height);
    }
    

    Image[] createBufferedImage(Image[] bufferedImageArray, int percent, bool scale)
    {
        int size = cast(int) bufferedImageArray.length;
        Image[] scaledBufferedImageArray = new Image[](size);
        Image bufferedImage;
        ImageData imageData;
        for (int index = 0; index < size; index++) {
            bufferedImage = bufferedImageArray[index];
            imageData = bufferedImage.getImageData();
            int newWidth = (imageData.width * percent / 100);
            int newHeight = (imageData.height * percent / 100);
            scaledBufferedImageArray[index] = this.createBufferedImage5(bufferedImage, newWidth, newHeight, scale);
        }
        return scaledBufferedImageArray;
    }
    

    Image[] createBufferedImage2(Image[] bufferedImageArray, float percent, bool scale)
    {
        int size = cast(int) bufferedImageArray.length;
        Image[] scaledBufferedImageArray = new Image[](size);
        Image bufferedImage;
        ImageData imageData;
        for (int index = 0; index < size; index++) {
            bufferedImage = bufferedImageArray[index];
            imageData = bufferedImage.getImageData();
            int newWidth = jdoubleToInt((cast(float) (imageData.width) * percent));
            int newHeight = jdoubleToInt((cast(float) (imageData.height) * percent));
            scaledBufferedImageArray[index] = this.createBufferedImage5(bufferedImage, newWidth, newHeight, scale);
        }
        return scaledBufferedImageArray;
    }
    

    Image[] createBufferedImage3(Image[] bufferedImageArray, int width, int height, bool scale)
    {
        int size = cast(int) bufferedImageArray.length;
        Image[] scaledBufferedImageArray = new Image[](size);
        for (int index = 0; index < size; index++) {
            scaledBufferedImageArray[index] = this.createBufferedImage5(bufferedImageArray[index], width, height, scale);
        }
        return scaledBufferedImageArray;
    }
    

    Image createBufferedImage4(Image bufferedImage, int newWidth, int newHeight)
    {
        return this.createBufferedImage5(bufferedImage, newWidth, newHeight, true);
    }
    

    Image createBufferedImage5(Image bufferedImage, int newWidth, int newHeight, bool scale)
    {
        return this.createBufferedImage6(bufferedImage, newWidth, newHeight, scale, false);
    }
    

    Image createBufferedImage6(Image bufferedImage, int newWidth, int newHeight, bool scale, bool allowTranslate)
    {
        ImageData imageData = bufferedImage.getImageData();
        float width = cast(float) (imageData.width);
        float height = cast(float) (imageData.height);
        float d_newWidth = cast(float) (newWidth);
        float d_newHeight = cast(float) (newHeight);
        float widthRatio = d_newWidth / width;
        float heightRatio = d_newHeight / height;
        float ratioX = 1.0f;
        float ratioY = 1.0f;
        if (scale) {
            ratioX = widthRatio;
            ratioY = heightRatio;
        }
        this.logUtil.putF(jstr(new StringMaker().appendfloat(width).append(this.commonSeps.FORWARD_SLASH).appendfloat(height).append(this.commonSeps.COLON).appendint(newWidth).append(this.commonSeps.FORWARD_SLASH).appendint(newHeight).append(this.commonSeps.COLON).appendfloat(widthRatio).append(this.commonSeps.FORWARD_SLASH).appendfloat(heightRatio)), this, this.CREATE_BUFFERED_IMAGE);
        float dx = 0.0f;
        float dy = 0.0f;
        if (!scale && allowTranslate) {
            dx = (cast(float) (newWidth) - width) / 2.0f;
            dy = (cast(float) (newHeight) - height) / 2.0f;
            this.logUtil.putF(jstr(new StringMaker().append("Translate dx: ").appendfloat(dx).append(" dy: ").appendfloat(dy)), this, this.CREATE_BUFFERED_IMAGE);
        }
        Image newBufferedImage = new Image(BareMain.shell.getDisplay(), newWidth, newHeight);
        GC gc = new GC(newBufferedImage);
        Transform affineTransform = new Transform(gc.getDevice());
        affineTransform.scale(ratioX, ratioY);
        affineTransform.translate(dx, dy);
        gc.setTransform(affineTransform);
        gc.setAntialias(SWT.ON);
        gc.setInterpolation(SWT.HIGH);
        gc.drawImage(bufferedImage, 0, 0, bufferedImage.getBounds().width, bufferedImage.getBounds().height, 0, 0, newWidth, newHeight);
        gc.dispose();
        return newBufferedImage;
    }
    

    Canvas drawTransformedImage(Image image, Composite parent, int dx, int dy, int width, int height)
    {
        Canvas imageCanvas = new Canvas(parent, SWT.NONE);
        imageCanvas.addPaintListener(new class JObjectBase, PaintListener
        {

            override void paintControl(PaintEvent event)
            {
                GC gc = event.gc;
                Transform affineTransform = new Transform(gc.getDevice());
                affineTransform.translate(dx, dy);
                gc.setAntialias(SWT.ON);
                gc.setInterpolation(SWT.HIGH);
                gc.drawImage(image, 0, 0, image.getBounds().width, image.getBounds().height, 0, 0, width, height);
            }
        });
        return imageCanvas;
    }
    

    string toString(Image bufferedImage)
    {
        CommonLabels commonLabels = CommonLabels.getInstance();
        StringMaker stringBuffer = new StringMaker();
        ImageData imageData = bufferedImage.getImageData();
        stringBuffer.append(" org.eclipse.swt.graphics.Image: ");
        stringBuffer.append(commonLabels.WIDTH_LABEL);
        stringBuffer.appendint(imageData.width);
        stringBuffer.append(commonLabels.HEIGHT_LABEL);
        stringBuffer.appendint(imageData.height);
        stringBuffer.append(" Type: ");
        stringBuffer.appendint(imageData.type);
        return jstr(stringBuffer);
    }
}

