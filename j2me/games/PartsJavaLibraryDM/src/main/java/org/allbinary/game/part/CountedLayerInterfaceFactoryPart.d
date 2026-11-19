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
module org_allbinary_game_part_CountedLayerInterfaceFactoryPart;

import jall;
static import javax_microedition_lcdui_Font;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_animation_Animation;
static import org_allbinary_animation_NullAnimationFactory;
static import org_allbinary_game_layer_pickup_CountedPickedUpLayerInterfaceFactory;
static import org_allbinary_graphics_font_MyFontProcessor;
static import org_allbinary_graphics_font_UpdateMyFontInterface;
static import org_allbinary_graphics_font_UpdateMyFontProcessor;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_math_PrimitiveLongUtil;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_game_part_PartInterface;

class CountedLayerInterfaceFactoryPart : JObjectBase, org_allbinary_game_part_PartInterface.PartInterface, org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface
{
    alias Font = javax_microedition_lcdui_Font.Font;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias NullAnimationFactory = org_allbinary_animation_NullAnimationFactory.NullAnimationFactory;
    alias CountedPickedUpLayerInterfaceFactory = org_allbinary_game_layer_pickup_CountedPickedUpLayerInterfaceFactory.CountedPickedUpLayerInterfaceFactory;
    alias MyFontProcessor = org_allbinary_graphics_font_MyFontProcessor.MyFontProcessor;
    alias UpdateMyFontInterface = org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface;
    alias UpdateMyFontProcessor = org_allbinary_graphics_font_UpdateMyFontProcessor.UpdateMyFontProcessor;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias PrimitiveLongUtil = org_allbinary_logic_math_PrimitiveLongUtil.PrimitiveLongUtil;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias PartInterface = org_allbinary_game_part_PartInterface.PartInterface;
    private MyFontProcessor updateMyFontProcessor;
    private MyFontProcessor myFontProcessor;
    private Animation animationInterface;
    private int total;
    private wchar[] totalString;
    private int xOffset;
    private CountedPickedUpLayerInterfaceFactory countedPickedUpLayerInterfaceFactory;
    private PrimitiveLongUtil primitiveLongUtil;
    private static __gshared CountedLayerInterfaceFactoryPart jcell_NULL_COUNTED_LAYER_INTERFACE_FACTORY;
    static ref CountedLayerInterfaceFactoryPart NULL_COUNTED_LAYER_INTERFACE_FACTORY() { jclinit(); return jcell_NULL_COUNTED_LAYER_INTERFACE_FACTORY; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_COUNTED_LAYER_INTERFACE_FACTORY = new CountedLayerInterfaceFactoryPart(0, CountedPickedUpLayerInterfaceFactory.NULL_COUNTED_PICKUP_LAYER_FACTORY);
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_CountedLayerInterfaceFactoryPart()
{
    this.updateMyFontProcessor = new UpdateMyFontProcessor(this);
    this.myFontProcessor = this.updateMyFontProcessor;
    this.animationInterface = NullAnimationFactory.getFactoryInstance().getInstance(0);
    this.totalString = NullUtil.getInstance().NULL_CHAR_ARRAY;
    this.countedPickedUpLayerInterfaceFactory = CountedPickedUpLayerInterfaceFactory.NULL_COUNTED_PICKUP_LAYER_FACTORY;
}
    

    this(int total, CountedPickedUpLayerInterfaceFactory countedPickedUpLayerInterfaceFactory)
    {
        this.jfields_CountedLayerInterfaceFactoryPart();
        this.primitiveLongUtil = PrimitiveLongUtil.createPowerOfTen(1000);
        this.init_(total, countedPickedUpLayerInterfaceFactory);
    }
    

    void updateMeasurement(Graphics graphics)
    {
        Font font = graphics.getFont();
        this.setXOffset(font.charsWidth(this.totalString, 0, this.primitiveLongUtil.getCurrentTotalDigits()) + (font.getSize() >> 1));
        this.myFontProcessor = MyFontProcessor.getInstance();
    }
    

    private void init_(int total, CountedPickedUpLayerInterfaceFactory countedPickedUpLayerInterfaceFactory)
    {
        this.setCountedPickedUpLayerInterfaceFactory(countedPickedUpLayerInterfaceFactory);
        this.total = total;
    }
    

    AllBinaryLayer getInstance(ABHashtable hashtable, int x, int y, int z)
    {
        if (this.total > 0) {
            this.setTotal(this.total - 1);
            return this.getCountedPickedUpLayerInterfaceFactory().getNextInstance(hashtable, x, y, z);
        } else {
            throw jthrowable(new JException("No more left. Could use a listener to automatically remove"));
        }
        return null;
    }
    

    int getTotal()
    {
        return this.total;
    }
    

    void setTotal(int total)
    {
        this.total = total;
        this.totalString = this.primitiveLongUtil.getCharArray(total);
        this.myFontProcessor = this.updateMyFontProcessor;
    }
    

    void paint(Graphics graphics)
    {
        this.myFontProcessor.process(graphics);
    }
    

    void paintThreed(Graphics graphics)
    {
    }
    

    Animation getAnimationInterface()
    {
        return this.animationInterface;
    }
    

    void setAnimationInterface(Animation animationInterface)
    {
        this.animationInterface = animationInterface;
    }
    

    int getXOffset()
    {
        return this.xOffset;
    }
    

    private void setXOffset(int totalStringWidth)
    {
        this.xOffset = totalStringWidth;
    }
    

    wchar[] getTotalString()
    {
        return this.totalString;
    }
    

    CountedPickedUpLayerInterfaceFactory getCountedPickedUpLayerInterfaceFactory()
    {
        return this.countedPickedUpLayerInterfaceFactory;
    }
    

    void setCountedPickedUpLayerInterfaceFactory(CountedPickedUpLayerInterfaceFactory countedPickedUpLayerInterfaceFactory)
    {
        this.countedPickedUpLayerInterfaceFactory = countedPickedUpLayerInterfaceFactory;
    }
}

