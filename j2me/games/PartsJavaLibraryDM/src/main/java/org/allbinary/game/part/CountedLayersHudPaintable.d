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
module org_allbinary_game_part_CountedLayersHudPaintable;

import jall;
static import javax_microedition_lcdui_Font;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_game_layer_pickup_PickedUpLayerInterfaceFactoryInterface;
static import org_allbinary_graphics_displayable_DisplayInfoSingleton;
static import org_allbinary_graphics_font_MyFontProcessor;
static import org_allbinary_graphics_font_UpdateMyFontInterface;
static import org_allbinary_graphics_font_UpdateMyFontProcessor;
static import org_allbinary_graphics_paint_PaintableInterface;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_game_part_PartInterface;
static import org_allbinary_game_part_CountedLayerInterfaceFactoryPart;

class CountedLayersHudPaintable : JObjectBase, org_allbinary_graphics_paint_PaintableInterface.PaintableInterface, org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface
{
    alias Font = javax_microedition_lcdui_Font.Font;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias PickedUpLayerInterfaceFactoryInterface = org_allbinary_game_layer_pickup_PickedUpLayerInterfaceFactoryInterface.PickedUpLayerInterfaceFactoryInterface;
    alias DisplayInfoSingleton = org_allbinary_graphics_displayable_DisplayInfoSingleton.DisplayInfoSingleton;
    alias MyFontProcessor = org_allbinary_graphics_font_MyFontProcessor.MyFontProcessor;
    alias UpdateMyFontInterface = org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface;
    alias UpdateMyFontProcessor = org_allbinary_graphics_font_UpdateMyFontProcessor.UpdateMyFontProcessor;
    alias PaintableInterface = org_allbinary_graphics_paint_PaintableInterface.PaintableInterface;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias PartInterface = org_allbinary_game_part_PartInterface.PartInterface;
    alias CountedLayerInterfaceFactoryPart = org_allbinary_game_part_CountedLayerInterfaceFactoryPart.CountedLayerInterfaceFactoryPart;
    private DisplayInfoSingleton displayInfoSingleton;
    private PartInterface[] partInterfaceArray;
    private int countedTotalStringColor;
    private int countedPartsBorder;
    private int startIndex;
    private int dropSize;
    private MyFontProcessor myFontProcessor;
    private int height;
    private static __gshared int jcell_XXStringWidth;
    private static ref int XXStringWidth() { jclinit(); return jcell_XXStringWidth; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_XXStringWidth = 0;
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_CountedLayersHudPaintable()
{
    this.displayInfoSingleton = DisplayInfoSingleton.getInstance();
    this.myFontProcessor = new UpdateMyFontProcessor(this);
}
    

    this(PartInterface[] partInterfaceArray, int dropSize, int startIndex, int countedTotalStringColor, int countedPartsBorder)
    {
        this.jfields_CountedLayersHudPaintable();
        this.partInterfaceArray = partInterfaceArray;
        this.startIndex = startIndex;
        this.countedTotalStringColor = countedTotalStringColor;
        this.countedPartsBorder = countedPartsBorder;
        this.dropSize = dropSize;
    }
    

    void updateMeasurement(Graphics graphics)
    {
        Font font = graphics.getFont();
        this.height = font.getHeight();
        if (this.dropSize > font.getHeight()) {
            this.height = this.dropSize;
        }
        if (CountedLayersHudPaintable.XXStringWidth == 0) {
            string XXString = "XX";
            CountedLayersHudPaintable.XXStringWidth = font.stringWidth(XXString);
        }
        this.myFontProcessor = MyFontProcessor.getInstance();
    }
    

    void paint(Graphics graphics)
    {
        this.myFontProcessor.process(graphics);
        int lastWidth = this.displayInfoSingleton.getLastWidth();
        int widthEdge = lastWidth - this.dropSize;
        int size = cast(int) this.partInterfaceArray.length;
        int count = 0;
        int y;
        CountedLayerInterfaceFactoryPart countedLayerInterfaceFactory;
        PickedUpLayerInterfaceFactoryInterface pickedUpLayerInterfaceFactoryInterface;
        AllBinaryLayer layerInterface;
        wchar[] charArray;
        for (int index = this.startIndex; index < size; index++) {
            countedLayerInterfaceFactory = jcast!(CountedLayerInterfaceFactoryPart)(this.partInterfaceArray[index]);
            if (countedLayerInterfaceFactory.getTotal() > 0) {
                pickedUpLayerInterfaceFactoryInterface = countedLayerInterfaceFactory.getCountedPickedUpLayerInterfaceFactory();
                layerInterface = pickedUpLayerInterfaceFactoryInterface.getIconLayer();
                y = 40 + (count * this.height);
                layerInterface.setPosition(widthEdge, y, layerInterface.getZP());
                layerInterface.paint(graphics);
                graphics.setColor(this.countedTotalStringColor);
                countedLayerInterfaceFactory.paint(graphics);
                charArray = countedLayerInterfaceFactory.getTotalString();
                graphics.drawChars(charArray, 0, cast(int) charArray.length, widthEdge - countedLayerInterfaceFactory.getXOffset(), y, 0);
                count++;
            }
        }
        if (count > 0) {
            graphics.setColor(this.countedPartsBorder);
            graphics.drawRect(lastWidth - (CountedLayersHudPaintable.XXStringWidth + this.dropSize), 40, CountedLayersHudPaintable.XXStringWidth + this.dropSize, (count * this.height) + 3);
        }
    }
    

    void paintThreed(Graphics graphics)
    {
    }
}

