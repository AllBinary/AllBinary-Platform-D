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
module org_allbinary_graphics_form_ScrollCurrentSelectionForm;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_canvas_Processor;
static import org_allbinary_graphics_Rectangle;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_font_MyFontProcessor;
static import org_allbinary_graphics_font_UpdateMyFontInterface;
static import org_allbinary_graphics_font_UpdateMyFontProcessor;
static import org_allbinary_graphics_form_item_ABCustomItem;
static import org_allbinary_graphics_form_ScrollSelectionForm;
static import org_allbinary_graphics_form_ItemIndexDx;
static import org_allbinary_graphics_form_ItemPaintableFactory;
static import org_allbinary_graphics_form_FormTypeFactory;
static import org_allbinary_graphics_form_VerticalFormProcessor;
static import org_allbinary_graphics_form_VerticalItemIndexDx;
static import org_allbinary_graphics_form_HorizontalFormProcessor;
static import org_allbinary_graphics_form_HorizontalItemIndexDx;
static import org_allbinary_graphics_form_TempHorizontalFormProcessor;
static import org_allbinary_graphics_form_TempHorizontalItemIndexDx;
static import org_allbinary_graphics_form_FormType;

class ScrollCurrentSelectionForm : org_allbinary_graphics_form_ScrollSelectionForm.ScrollSelectionForm, org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Processor = org_allbinary_canvas_Processor.Processor;
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias MyFontProcessor = org_allbinary_graphics_font_MyFontProcessor.MyFontProcessor;
    alias UpdateMyFontInterface = org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface;
    alias UpdateMyFontProcessor = org_allbinary_graphics_font_UpdateMyFontProcessor.UpdateMyFontProcessor;
    alias ABCustomItem = org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem;
    alias ScrollSelectionForm = org_allbinary_graphics_form_ScrollSelectionForm.ScrollSelectionForm;
    alias ItemIndexDx = org_allbinary_graphics_form_ItemIndexDx.ItemIndexDx;
    alias ItemPaintableFactory = org_allbinary_graphics_form_ItemPaintableFactory.ItemPaintableFactory;
    alias FormTypeFactory = org_allbinary_graphics_form_FormTypeFactory.FormTypeFactory;
    alias VerticalFormProcessor = org_allbinary_graphics_form_VerticalFormProcessor.VerticalFormProcessor;
    alias VerticalItemIndexDx = org_allbinary_graphics_form_VerticalItemIndexDx.VerticalItemIndexDx;
    alias HorizontalFormProcessor = org_allbinary_graphics_form_HorizontalFormProcessor.HorizontalFormProcessor;
    alias HorizontalItemIndexDx = org_allbinary_graphics_form_HorizontalItemIndexDx.HorizontalItemIndexDx;
    alias TempHorizontalFormProcessor = org_allbinary_graphics_form_TempHorizontalFormProcessor.TempHorizontalFormProcessor;
    alias TempHorizontalItemIndexDx = org_allbinary_graphics_form_TempHorizontalItemIndexDx.TempHorizontalItemIndexDx;
    alias FormType = org_allbinary_graphics_form_FormType.FormType;
    private bool moveForSmallScreen;
    MyFontProcessor updateMyFontProcessor;
    MyFontProcessor myFontProcessor;
    Processor processor;
    private ItemIndexDx preItemIndexDx;
    private int dx;
    private int dy;
    private int maxWidth = 0;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ScrollCurrentSelectionForm()
{
    this.updateMyFontProcessor = new UpdateMyFontProcessor(this);
    this.myFontProcessor = this.updateMyFontProcessor;
    this.processor = Processor.getInstance();
    this.preItemIndexDx = ItemIndexDx.getInstance();
}
    static if (__traits(hasMember, org_allbinary_graphics_form_ScrollSelectionForm.ScrollSelectionForm, "init_") && __traits(getOverloads, org_allbinary_graphics_form_ScrollSelectionForm.ScrollSelectionForm, "init_").length > 0) alias init_ = org_allbinary_graphics_form_ScrollSelectionForm.ScrollSelectionForm.init_;
    static if (__traits(hasMember, org_allbinary_graphics_form_ScrollSelectionForm.ScrollSelectionForm, "getDiffX") && __traits(getOverloads, org_allbinary_graphics_form_ScrollSelectionForm.ScrollSelectionForm, "getDiffX").length > 0) alias getDiffX = org_allbinary_graphics_form_ScrollSelectionForm.ScrollSelectionForm.getDiffX;
    static if (__traits(hasMember, org_allbinary_graphics_form_ScrollSelectionForm.ScrollSelectionForm, "getDx") && __traits(getOverloads, org_allbinary_graphics_form_ScrollSelectionForm.ScrollSelectionForm, "getDx").length > 0) alias getDx = org_allbinary_graphics_form_ScrollSelectionForm.ScrollSelectionForm.getDx;
    static if (__traits(hasMember, org_allbinary_graphics_form_ScrollSelectionForm.ScrollSelectionForm, "getDy") && __traits(getOverloads, org_allbinary_graphics_form_ScrollSelectionForm.ScrollSelectionForm, "getDy").length > 0) alias getDy = org_allbinary_graphics_form_ScrollSelectionForm.ScrollSelectionForm.getDy;
    static if (__traits(hasMember, org_allbinary_graphics_form_ScrollSelectionForm.ScrollSelectionForm, "paint") && __traits(getOverloads, org_allbinary_graphics_form_ScrollSelectionForm.ScrollSelectionForm, "paint").length > 0) alias paint = org_allbinary_graphics_form_ScrollSelectionForm.ScrollSelectionForm.paint;
    

    this(string title, ABCustomItem[] items, ItemPaintableFactory formPaintableFactory, int border, int adjustedExtraBorder, bool moveForSmallScreen, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
    {
        super(title, items, formPaintableFactory, border, adjustedExtraBorder, backgroundBasicColor, foregroundBasicColor);
        this.jfields_ScrollCurrentSelectionForm();
        this.moveForSmallScreen = moveForSmallScreen;
    }
    

    override void init_(Rectangle rectangle, FormType formType)
    {
        super.init_(rectangle, formType);
        FormTypeFactory formTypeFactory = FormTypeFactory.getInstance();
        if (formType is formTypeFactory.TEMP_HORIZONTAL_FORM) {
            this.processor = new TempHorizontalFormProcessor(this);
            this.preItemIndexDx = new TempHorizontalItemIndexDx(this);
        } else if (formType is formTypeFactory.HORIZONTAL_FORM) {
            this.processor = new HorizontalFormProcessor(this);
            this.preItemIndexDx = new HorizontalItemIndexDx(this);
        } else if (formType is formTypeFactory.VERTICAL_CENTER_FORM) {
            this.processor = new VerticalFormProcessor(this);
            this.preItemIndexDx = new VerticalItemIndexDx(this);
        } else if (formType is formTypeFactory.NULL_FORM_TYPE) {
        } else {
            this.logUtil.putF(formTypeFactory.UNK, this, this.commonStrings.INIT);
        }
        this.myFontProcessor = this.updateMyFontProcessor;
    }
    

    void updateMeasurement(Graphics graphics)
    {
        this.myFontProcessor = MyFontProcessor.getInstance();
    }
    

    void processTempHorizontalForm()
    {
        this.dx = this.x - 30 + (this.rectangle.getWidth() >> 1);
        this.dy = this.y;
    }
    

    void processHorizontalForm()
    {
        int size = this.size();
        int totalWidth = 0;
        ABCustomItem item;
        for (int index = 0; index < size; index++) {
            item = jcast!(ABCustomItem)(this.get(index));
            totalWidth += item.getMinimumWidth() + this.border;
        }
        this.dx = this.x + (this.rectangle.getWidth() >> 1) - (totalWidth >> 1);
        this.dy = this.y + (this.rectangle.getHeight() >> 1);
        if (this.moveForSmallScreen) {
            int maxTitleHeight = 175;
            if (this.dy < maxTitleHeight) {
                this.dy = maxTitleHeight;
            }
        }
    }
    

    void processVerticalForm()
    {
        int totalHeight = 0;
        int size = this.size();
        ABCustomItem item2;
        for (int index = 0; index < size; index++) {
            item2 = jcast!(ABCustomItem)(this.get(index));
            if (this.maxWidth < item2.getMinimumWidth()) {
                this.maxWidth = item2.getMinimumWidth();
            }
            totalHeight += item2.getMinimumHeight() + this.border;
        }
        this.dx = ((this.rectangle.getWidth() - this.maxWidth) / 2);
        if (this.size() > 0) {
            this.dy = this.y + ((this.rectangle.getHeight() - totalHeight) / 2);
            if (this.moveForSmallScreen) {
                int maxTitleHeight = 175;
                if (this.dy < maxTitleHeight) {
                    this.dy = maxTitleHeight;
                }
            }
        } else {
            this.dy = this.y;
        }
    }
    

    int getXTempHorizontalForm(int index, ABCustomItem item, int dx, int dy)
    {
        return this.getDiffX(item);
    }
    

    int getXHorizontalForm(int index, ABCustomItem item, int dx, int dy)
    {
        return 0;
    }
    

    int getXVerticalForm(int index, ABCustomItem item, int dx, int dy)
    {
        return this.getDiffX(item) + this.halfBorder;
    }
    

    override int getDiffX(ABCustomItem item)
    {
        return ((this.maxWidth - item.getMinimumWidth()) >> 1);
    }
    

    override int getDx()
    {
        return this.dx;
    }
    

    override int getDy()
    {
        return this.dy;
    }
    

    override void paint(Graphics graphics)
    {
        try {
            this.processor.process();
            int delta = 0;
            int deltaX = this.getDx();
            int deltaY = this.getDy();
            int size = this.size();
            FormTypeFactory formTypeFactory = FormTypeFactory.getInstance();
            ABCustomItem item;
            for (int index = 0; index < size; index++) {
                item = jcast!(ABCustomItem)(this.get(index));
                int diffX = this.preItemIndexDx.getDx(index, item, this.dx, this.dy);
                if (index == this.getSelectedIndex()) {
                    delta = this.paintItem(graphics, index, item, deltaX + diffX, deltaY);
                    this.paintable.paint(graphics, index, deltaX + diffX, deltaY);
                } else {
                    delta = this.paintUnselectedItem(graphics, index, item, deltaX + diffX, deltaY);
                    this.paintable.paint(graphics, index, deltaX + diffX, deltaY);
                }
                if (this.formType is formTypeFactory.TEMP_HORIZONTAL_FORM) {
                } else if (this.formType is formTypeFactory.HORIZONTAL_FORM) {
                    deltaX = delta;
                } else if (this.formType is formTypeFactory.VERTICAL_CENTER_FORM) {
                    deltaY = delta;
                } else {
                    throw jthrowable(new JException(formTypeFactory.UNK));
                }
            }
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.canvasStrings.PAINT, e);
        }
    }
}

