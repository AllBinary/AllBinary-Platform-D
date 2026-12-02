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
module org_allbinary_graphics_form_CommandCurrentSelectionForm;

import jall;
static import javax_microedition_lcdui_Command;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_J2MEUtil;
static import org_allbinary_animation_Animation;
static import org_allbinary_animation_NullAnimationFactory;
static import org_allbinary_animation_vector_RectangleAdjustedAnimation;
static import org_allbinary_animation_vector_RectangleFilledAdjustedAnimation;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_graphics_font_UpdateMyFontInterface;
static import org_allbinary_graphics_form_item_CommandTextItem;
static import org_allbinary_graphics_form_item_ABCustomItem;
static import org_allbinary_graphics_form_ScrollCurrentSelectionForm;
static import org_allbinary_graphics_form_ItemPaintableFactory;

class CommandCurrentSelectionForm : org_allbinary_graphics_form_ScrollCurrentSelectionForm.ScrollCurrentSelectionForm
{
    alias Command = javax_microedition_lcdui_Command.Command;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias J2MEUtil = org_allbinary_J2MEUtil.J2MEUtil;
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias NullAnimationFactory = org_allbinary_animation_NullAnimationFactory.NullAnimationFactory;
    alias RectangleAdjustedAnimation = org_allbinary_animation_vector_RectangleAdjustedAnimation.RectangleAdjustedAnimation;
    alias RectangleFilledAdjustedAnimation = org_allbinary_animation_vector_RectangleFilledAdjustedAnimation.RectangleFilledAdjustedAnimation;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias UpdateMyFontInterface = org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface;
    alias CommandTextItem = org_allbinary_graphics_form_item_CommandTextItem.CommandTextItem;
    alias ABCustomItem = org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem;
    alias ScrollCurrentSelectionForm = org_allbinary_graphics_form_ScrollCurrentSelectionForm.ScrollCurrentSelectionForm;
    alias ItemPaintableFactory = org_allbinary_graphics_form_ItemPaintableFactory.ItemPaintableFactory;
    Animation[] selectedAnimationArray;
    Animation[] unSelectedAnimationArray;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_CommandCurrentSelectionForm()
{
    this.selectedAnimationArray = new Animation[](16);
    this.unSelectedAnimationArray = new Animation[](16);
}
    static if (__traits(hasMember, org_allbinary_graphics_form_ScrollCurrentSelectionForm.ScrollCurrentSelectionForm, "updateMeasurement") && __traits(getOverloads, org_allbinary_graphics_form_ScrollCurrentSelectionForm.ScrollCurrentSelectionForm, "updateMeasurement").length > 0) alias updateMeasurement = org_allbinary_graphics_form_ScrollCurrentSelectionForm.ScrollCurrentSelectionForm.updateMeasurement;
    static if (__traits(hasMember, org_allbinary_graphics_form_ScrollCurrentSelectionForm.ScrollCurrentSelectionForm, "append") && __traits(getOverloads, org_allbinary_graphics_form_ScrollCurrentSelectionForm.ScrollCurrentSelectionForm, "append").length > 0) alias append = org_allbinary_graphics_form_ScrollCurrentSelectionForm.ScrollCurrentSelectionForm.append;
    static if (__traits(hasMember, org_allbinary_graphics_form_ScrollCurrentSelectionForm.ScrollCurrentSelectionForm, "delete_") && __traits(getOverloads, org_allbinary_graphics_form_ScrollCurrentSelectionForm.ScrollCurrentSelectionForm, "delete_").length > 0) alias delete_ = org_allbinary_graphics_form_ScrollCurrentSelectionForm.ScrollCurrentSelectionForm.delete_;
    static if (__traits(hasMember, org_allbinary_graphics_form_ScrollCurrentSelectionForm.ScrollCurrentSelectionForm, "deleteAll") && __traits(getOverloads, org_allbinary_graphics_form_ScrollCurrentSelectionForm.ScrollCurrentSelectionForm, "deleteAll").length > 0) alias deleteAll = org_allbinary_graphics_form_ScrollCurrentSelectionForm.ScrollCurrentSelectionForm.deleteAll;
    static if (__traits(hasMember, org_allbinary_graphics_form_ScrollCurrentSelectionForm.ScrollCurrentSelectionForm, "insert") && __traits(getOverloads, org_allbinary_graphics_form_ScrollCurrentSelectionForm.ScrollCurrentSelectionForm, "insert").length > 0) alias insert = org_allbinary_graphics_form_ScrollCurrentSelectionForm.ScrollCurrentSelectionForm.insert;
    static if (__traits(hasMember, org_allbinary_graphics_form_ScrollCurrentSelectionForm.ScrollCurrentSelectionForm, "set") && __traits(getOverloads, org_allbinary_graphics_form_ScrollCurrentSelectionForm.ScrollCurrentSelectionForm, "set").length > 0) alias set = org_allbinary_graphics_form_ScrollCurrentSelectionForm.ScrollCurrentSelectionForm.set;
    static if (__traits(hasMember, org_allbinary_graphics_form_ScrollCurrentSelectionForm.ScrollCurrentSelectionForm, "paint") && __traits(getOverloads, org_allbinary_graphics_form_ScrollCurrentSelectionForm.ScrollCurrentSelectionForm, "paint").length > 0) alias paint = org_allbinary_graphics_form_ScrollCurrentSelectionForm.ScrollCurrentSelectionForm.paint;
    static if (__traits(hasMember, org_allbinary_graphics_form_ScrollCurrentSelectionForm.ScrollCurrentSelectionForm, "paintItem") && __traits(getOverloads, org_allbinary_graphics_form_ScrollCurrentSelectionForm.ScrollCurrentSelectionForm, "paintItem").length > 0) alias paintItem = org_allbinary_graphics_form_ScrollCurrentSelectionForm.ScrollCurrentSelectionForm.paintItem;
    static if (__traits(hasMember, org_allbinary_graphics_form_ScrollCurrentSelectionForm.ScrollCurrentSelectionForm, "paintUnselectedItem") && __traits(getOverloads, org_allbinary_graphics_form_ScrollCurrentSelectionForm.ScrollCurrentSelectionForm, "paintUnselectedItem").length > 0) alias paintUnselectedItem = org_allbinary_graphics_form_ScrollCurrentSelectionForm.ScrollCurrentSelectionForm.paintUnselectedItem;
    

    this(string title, ABCustomItem[] items, int border, bool moveForSmallScreen, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
    {
        super(title, items, ItemPaintableFactory.getInstance(), border, -3, moveForSmallScreen, backgroundBasicColor, foregroundBasicColor);
        this.jfields_CommandCurrentSelectionForm();
        this.initAnimations();
        this.addAll(items);
    }
    

    override void updateMeasurement(Graphics graphics)
    {
        this.updateAll(graphics, this.getAllitems());
        super.updateMeasurement(graphics);
    }
    

    private void initAnimations()
    {
        Animation nullAnimation = NullAnimationFactory.getFactoryInstance().getInstance(0);
        for (int index = cast(int) this.selectedAnimationArray.length; --index >= 0; ) {
            this.selectedAnimationArray[index] = nullAnimation;
        }
        for (int index = cast(int) this.unSelectedAnimationArray.length; --index >= 0; ) {
            this.unSelectedAnimationArray[index] = nullAnimation;
        }
    }
    

    private void addAll(ABCustomItem[] items)
    {
        for (int index = cast(int) items.length; --index >= 0; ) {
            this.addAt(index, items[index]);
        }
    }
    

    private void addAt(int index, ABCustomItem item)
    {
        BasicColorFactory basicColorFactory = BasicColorFactory.getInstance();
        BasicColor buttonColor = basicColorFactory.TRANSPARENT_GREY;
        BasicColor selectedButtonColor = basicColorFactory.TRANSPARENT_RED;
        int width = item.getMinimumWidth();
        int height = item.getMinimumHeight();
        int adjustedBorder = 3;
        int offset = -(this.halfBorder + adjustedBorder);
        int rectWidth = width + this.border - adjustedBorder;
        int rectHeight = height + this.border - adjustedBorder;
        if (J2MEUtil.isJ2ME() || J2MEUtil.isHTML()) {
            this.selectedAnimationArray[index] = new RectangleAdjustedAnimation(rectWidth, rectHeight, offset, offset, selectedButtonColor);
        } else {
            this.selectedAnimationArray[index] = new RectangleFilledAdjustedAnimation(rectWidth, rectHeight, offset, offset, selectedButtonColor);
        }
        adjustedBorder = 4;
        if (J2MEUtil.isJ2ME() || J2MEUtil.isHTML()) {
            this.unSelectedAnimationArray[index] = new RectangleAdjustedAnimation(rectWidth, rectHeight, offset, offset, buttonColor);
        } else {
            this.unSelectedAnimationArray[index] = new RectangleFilledAdjustedAnimation(rectWidth, rectHeight, offset, offset, buttonColor);
        }
    }
    

    private void updateAll(Graphics graphics, ABCustomItem[] items)
    {
        for (int index = cast(int) items.length; --index >= 0; ) {
            items[index].preMeasurement(graphics);
            this.updateAt(index, items[index]);
        }
    }
    

    private void updateAt(int index, ABCustomItem item)
    {
        BasicColorFactory basicColorFactory = BasicColorFactory.getInstance();
        BasicColor buttonColor = basicColorFactory.TRANSPARENT_GREY;
        BasicColor selectedButtonColor = basicColorFactory.TRANSPARENT_RED;
        int width = item.getMinimumWidth();
        int height = item.getMinimumHeight();
        int adjustedBorder = 3;
        int offset = -(this.halfBorder + adjustedBorder);
        int rectWidth = width + this.border - adjustedBorder;
        int rectHeight = height + this.border - adjustedBorder;
        if (J2MEUtil.isJ2ME() || J2MEUtil.isHTML()) {
            RectangleAdjustedAnimation rectangleAdjustedAnimation = jcast!(RectangleAdjustedAnimation)(this.selectedAnimationArray[index]);
            rectangleAdjustedAnimation.setWidth(rectWidth);
            rectangleAdjustedAnimation.setHeight(rectHeight);
            rectangleAdjustedAnimation.setOffsetX(offset);
            rectangleAdjustedAnimation.setOffsetY(offset);
            rectangleAdjustedAnimation.setBasicColorP(selectedButtonColor);
        } else {
            RectangleFilledAdjustedAnimation rectangleAdjustedAnimation = jcast!(RectangleFilledAdjustedAnimation)(this.selectedAnimationArray[index]);
            rectangleAdjustedAnimation.setWidth(rectWidth);
            rectangleAdjustedAnimation.setHeight(rectHeight);
            rectangleAdjustedAnimation.setOffsetX(offset);
            rectangleAdjustedAnimation.setOffsetY(offset);
            rectangleAdjustedAnimation.setBasicColorP(selectedButtonColor);
        }
        adjustedBorder = 4;
        if (J2MEUtil.isJ2ME() || J2MEUtil.isHTML()) {
            RectangleAdjustedAnimation rectangleAdjustedAnimation = jcast!(RectangleAdjustedAnimation)(this.unSelectedAnimationArray[index]);
            rectangleAdjustedAnimation.setWidth(rectWidth);
            rectangleAdjustedAnimation.setHeight(rectHeight);
            rectangleAdjustedAnimation.setOffsetX(offset);
            rectangleAdjustedAnimation.setOffsetY(offset);
            rectangleAdjustedAnimation.setBasicColorP(buttonColor);
        } else {
            RectangleFilledAdjustedAnimation rectangleAdjustedAnimation = jcast!(RectangleFilledAdjustedAnimation)(this.unSelectedAnimationArray[index]);
            rectangleAdjustedAnimation.setWidth(rectWidth);
            rectangleAdjustedAnimation.setHeight(rectHeight);
            rectangleAdjustedAnimation.setOffsetX(offset);
            rectangleAdjustedAnimation.setOffsetY(offset);
            rectangleAdjustedAnimation.setBasicColorP(buttonColor);
        }
    }
    

    Command getSelectedCommand()
    {
        int index = super.getSelectedIndex();
        CommandTextItem commandTextItem = jcast!(CommandTextItem)(this.get(index));
        return commandTextItem.getCommand();
    }
    

    override int append(ABCustomItem item)
    {
        int result = super.append(item);
        this.addAt(result, item);
        return result;
    }
    

    override void delete_(int itemNum)
    {
        super.delete_(itemNum);
    }
    

    override void deleteAll()
    {
        this.initAnimations();
        super.deleteAll();
    }
    

    override void insert(int itemNum, ABCustomItem item)
    {
        super.insert(itemNum, item);
    }
    

    override void set(int itemNum, ABCustomItem item)
    {
        super.set(itemNum, item);
    }
    

    override void paint(Graphics graphics)
    {
        this.myFontProcessor.process(graphics);
        super.paint(graphics);
    }
    

    override int paintItem(Graphics graphics, int index, ABCustomItem item, int x, int y)
    {
        this.selectedAnimationArray[index].paintXY(graphics, x, y);
        return super.paintItem(graphics, index, item, x, y);
    }
    

    override int paintUnselectedItem(Graphics graphics, int index, ABCustomItem item, int x, int y)
    {
        this.unSelectedAnimationArray[index].paintXY(graphics, x, y);
        return super.paintUnselectedItem(graphics, index, item, x, y);
    }
}

