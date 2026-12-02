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
module org_allbinary_graphics_form_ScrollSelectionForm;

import jall;
static import javax_microedition_lcdui_Canvas;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_graphics_GPoint;
static import org_allbinary_graphics_Rectangle;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_graphics_form_item_ABCustomItem;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_math_RectangleCollisionUtil;
static import org_allbinary_string_CommonLabels;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_graphics_form_PaintableForm;
static import org_allbinary_graphics_form_ItemPaintableFactory;
static import org_allbinary_graphics_form_ItemIndexPaintable;
static import org_allbinary_graphics_form_ItemIndexDx;
static import org_allbinary_graphics_form_ItemPaintable;
static import org_allbinary_graphics_form_FormTypeFactory;
static import org_allbinary_graphics_form_ScrollSelectionFormTempHorizontalPaintable;
static import org_allbinary_graphics_form_ScrollSelectionFormTempHorizontalDx;
static import org_allbinary_graphics_form_ScrollSelectionFormVerticalPaintable;
static import org_allbinary_graphics_form_ScrollSelectionFormVericalDx;
static import org_allbinary_graphics_form_ScrollSelectionFormHorizontalPaintable;
static import org_allbinary_graphics_form_ScrollSelectionFormHorizontalDx;
static import org_allbinary_graphics_form_FormType;

class ScrollSelectionForm : org_allbinary_graphics_form_PaintableForm.PaintableForm
{
    alias Canvas = javax_microedition_lcdui_Canvas.Canvas;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias GPoint = org_allbinary_graphics_GPoint.GPoint;
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias ABCustomItem = org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias RectangleCollisionUtil = org_allbinary_math_RectangleCollisionUtil.RectangleCollisionUtil;
    alias CommonLabels = org_allbinary_string_CommonLabels.CommonLabels;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias PaintableForm = org_allbinary_graphics_form_PaintableForm.PaintableForm;
    alias ItemPaintableFactory = org_allbinary_graphics_form_ItemPaintableFactory.ItemPaintableFactory;
    alias ItemIndexPaintable = org_allbinary_graphics_form_ItemIndexPaintable.ItemIndexPaintable;
    alias ItemIndexDx = org_allbinary_graphics_form_ItemIndexDx.ItemIndexDx;
    alias ItemPaintable = org_allbinary_graphics_form_ItemPaintable.ItemPaintable;
    alias FormTypeFactory = org_allbinary_graphics_form_FormTypeFactory.FormTypeFactory;
    alias ScrollSelectionFormTempHorizontalPaintable = org_allbinary_graphics_form_ScrollSelectionFormTempHorizontalPaintable.ScrollSelectionFormTempHorizontalPaintable;
    alias ScrollSelectionFormTempHorizontalDx = org_allbinary_graphics_form_ScrollSelectionFormTempHorizontalDx.ScrollSelectionFormTempHorizontalDx;
    alias ScrollSelectionFormVerticalPaintable = org_allbinary_graphics_form_ScrollSelectionFormVerticalPaintable.ScrollSelectionFormVerticalPaintable;
    alias ScrollSelectionFormVericalDx = org_allbinary_graphics_form_ScrollSelectionFormVericalDx.ScrollSelectionFormVericalDx;
    alias ScrollSelectionFormHorizontalPaintable = org_allbinary_graphics_form_ScrollSelectionFormHorizontalPaintable.ScrollSelectionFormHorizontalPaintable;
    alias ScrollSelectionFormHorizontalDx = org_allbinary_graphics_form_ScrollSelectionFormHorizontalDx.ScrollSelectionFormHorizontalDx;
    alias FormType = org_allbinary_graphics_form_FormType.FormType;
    private RectangleCollisionUtil rectangleCollisionUtil;
    int border;
    int halfBorder;
    private BasicColor buttonBasicColor;
    ItemIndexPaintable scrollSelectionFormFormTypeItemIndexPaintable;
    private ItemIndexDx formTypeItemIndexDx;
    ItemPaintable paintable;
    private int adjustedExtraBorder;
    private static __gshared JObject jcell_NULL_SCROLL_SELECTION_FORM;
    private static ref JObject NULL_SCROLL_SELECTION_FORM() { jclinit(); return jcell_NULL_SCROLL_SELECTION_FORM; }
    private static __gshared JObject jcell_NULL_SCROLL_SELECTION_HORIZONTAL_FORM;
    private static ref JObject NULL_SCROLL_SELECTION_HORIZONTAL_FORM() { jclinit(); return jcell_NULL_SCROLL_SELECTION_HORIZONTAL_FORM; }
    enum string INSIDE_FORM = " inside form";
    enum string IS_IN_FORM = "isInForm";
    enum string GET_SELECTED_INDEX = "getSelectedIndexForPoint";
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_SCROLL_SELECTION_FORM = NullUtil.getInstance().NULL_OBJECT;
    jcell_NULL_SCROLL_SELECTION_HORIZONTAL_FORM = NullUtil.getInstance().NULL_OBJECT;
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ScrollSelectionForm()
{
    this.rectangleCollisionUtil = RectangleCollisionUtil.getInstance();
    this.scrollSelectionFormFormTypeItemIndexPaintable = ItemIndexPaintable.getInstance();
    this.formTypeItemIndexDx = ItemIndexDx.getInstance();
    this.paintable = ItemPaintableFactory.getInstance();
}
    static if (__traits(hasMember, org_allbinary_graphics_form_PaintableForm.PaintableForm, "init_") && __traits(getOverloads, org_allbinary_graphics_form_PaintableForm.PaintableForm, "init_").length > 0) alias init_ = org_allbinary_graphics_form_PaintableForm.PaintableForm.init_;
    static if (__traits(hasMember, org_allbinary_graphics_form_PaintableForm.PaintableForm, "append") && __traits(getOverloads, org_allbinary_graphics_form_PaintableForm.PaintableForm, "append").length > 0) alias append = org_allbinary_graphics_form_PaintableForm.PaintableForm.append;
    

    static PaintableForm createForm(string title, ABCustomItem[] items, ItemPaintableFactory formPaintableFactory, int border, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
    {
        try {
            if (formPaintableFactory is ItemPaintableFactory.getInstance()) {
                return new ScrollSelectionForm(title, items, formPaintableFactory, border, -3, backgroundBasicColor, foregroundBasicColor);
            } else {
                CommonStrings commonStrings = CommonStrings.getInstance();
                LogUtil logUtil = LogUtil.getInstance();
                logUtil.putF(commonStrings.EXCEPTION, logUtil, commonStrings.EXCEPTION);
                return PaintableForm.getNullPaintableForm();
            }
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            LogUtil logUtil = LogUtil.getInstance();
            logUtil.put(commonStrings.EXCEPTION, logUtil, commonStrings.EXCEPTION, e);
            return PaintableForm.getNullPaintableForm();
        }
        return null;
    }
    

    static ScrollSelectionForm getNullScrollSelectionForm()
    {
        if (ScrollSelectionForm.NULL_SCROLL_SELECTION_FORM is NullUtil.getInstance().NULL_OBJECT) {
            ScrollSelectionForm.NULL_SCROLL_SELECTION_FORM = ScrollSelectionForm.createForm(StringUtil.getInstance().EMPTY_STRING, new ABCustomItem[](0), ItemPaintableFactory.getInstance(), 0, BasicColorFactory.getInstance().BLACK, BasicColorFactory.getInstance().WHITE);
        }
        return jcast!(ScrollSelectionForm)(ScrollSelectionForm.NULL_SCROLL_SELECTION_FORM);
    }
    

    static ScrollSelectionForm getNullScrollSelectionFormHorizontal()
    {
        if (ScrollSelectionForm.NULL_SCROLL_SELECTION_HORIZONTAL_FORM is NullUtil.getInstance().NULL_OBJECT) {
            ScrollSelectionForm.NULL_SCROLL_SELECTION_HORIZONTAL_FORM = ScrollSelectionForm.createForm(StringUtil.getInstance().EMPTY_STRING, new ABCustomItem[](0), ItemPaintableFactory.getInstance(), 0, BasicColorFactory.getInstance().BLACK, BasicColorFactory.getInstance().WHITE);
        }
        return jcast!(ScrollSelectionForm)(ScrollSelectionForm.NULL_SCROLL_SELECTION_HORIZONTAL_FORM);
    }
    

    this(string title, ABCustomItem[] items, ItemPaintableFactory formPaintableFactory, int border, int adjustedExtraBorder, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
    {
        super(title, items, backgroundBasicColor, foregroundBasicColor);
        this.jfields_ScrollSelectionForm();
        this.adjustedExtraBorder = adjustedExtraBorder;
        this.buttonBasicColor = foregroundBasicColor;
        this.border = border;
        this.halfBorder = (border >> 1);
        this.paintable = formPaintableFactory.getInstanceItemPaintable(this);
    }
    

    override void init_(Rectangle rectangle, FormType formType)
    {
        super.init_(rectangle, formType);
        FormTypeFactory formTypeFactory = FormTypeFactory.getInstance();
        if (formType is formTypeFactory.HORIZONTAL_FORM) {
            this.scrollSelectionFormFormTypeItemIndexPaintable = new ScrollSelectionFormHorizontalPaintable(this);
            this.formTypeItemIndexDx = new ScrollSelectionFormHorizontalDx(this);
        } else if (formType is formTypeFactory.VERTICAL_CENTER_FORM) {
            this.scrollSelectionFormFormTypeItemIndexPaintable = new ScrollSelectionFormVerticalPaintable(this);
            this.formTypeItemIndexDx = new ScrollSelectionFormVericalDx(this);
        } else if (formType is formTypeFactory.TEMP_HORIZONTAL_FORM) {
            this.scrollSelectionFormFormTypeItemIndexPaintable = new ScrollSelectionFormTempHorizontalPaintable(this);
            this.formTypeItemIndexDx = new ScrollSelectionFormTempHorizontalDx(this);
        } else if (formType is formTypeFactory.NULL_FORM_TYPE) {
        } else {
            throw jthrowable(new JException(formTypeFactory.UNK));
        }
    }
    

    int paintItemHorizontal(Graphics graphics, int index, ABCustomItem item, int x, int y)
    {
        int width = item.getMinimumWidth();
        return x + width + this.border;
    }
    

    int paintItemVertical(Graphics graphics, int index, ABCustomItem item, int x, int y)
    {
        int height = item.getMinimumHeight();
        return y + height + this.border;
    }
    

    int paintItemTempHorizontal(Graphics graphics, int index, ABCustomItem item, int x, int y)
    {
        return 0;
    }
    

    int getSelectedIndexForPointHorizontalDx(int index, ABCustomItem item, int dx, int dy)
    {
        return dx - this.halfBorder;
    }
    

    int getSelectedIndexForPointVerticalDx(int index, ABCustomItem item, int dx, int dy)
    {
        return dx + this.getDiffX(item);
    }
    

    int getSelectedIndexForPointTempHorizontalDx(int index, ABCustomItem item, int dx, int dy)
    {
        return dx + this.getDiffX(item);
    }
    

    override int append(ABCustomItem item)
    {
        return super.append(item);
    }
    

    ABCustomItem getSelectedItem(GPoint point)
    {
        int index = this.getSelectedIndexForPoint(point);
        if (index != -1) {
            return this.get(index);
        } else {
            return ABCustomItem.getNullInstance();
        }
        return null;
    }
    

    int getItemIndex(ABCustomItem item)
    {
        ABCustomItem nextItem;
        int size = this.size();
        for (int index = 0; index < size; index++) {
            nextItem = jcast!(ABCustomItem)(this.get(index));
            if (nextItem is item) {
                return index;
            }
        }
        return -1;
    }
    

    int getStartIndex()
    {
        return 0;
    }
    

    int getSelectedIndexForPoint(GPoint point)
    {
        int start = this.getStartIndex();
        int size = this.size();
        int dx = this.getDx();
        int dy = this.getDy();
        FormTypeFactory formTypeFactory = FormTypeFactory.getInstance();
        CommonLabels commonLabels = CommonLabels.getInstance();
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append(commonLabels.START_LABEL);
        stringBuffer.appendint(start);
        stringBuffer.append(CommonSeps.getInstance().SPACE);
        stringBuffer.append(commonLabels.TOTAL_LABEL);
        stringBuffer.appendint(size);
        this.logUtil.putF(jstr(stringBuffer), this, ScrollSelectionForm.GET_SELECTED_INDEX);
        ABCustomItem item;
        int width;
        int height;
        int diffX;
        for (int index = start; index < size; index++) {
            item = jcast!(ABCustomItem)(this.get(index));
            width = item.getMinimumWidth();
            height = item.getMinimumHeight();
            diffX = this.formTypeItemIndexDx.getDx(index, item, dx, dy);
            if (this.rectangleCollisionUtil.isInside(diffX, dy - this.halfBorder, diffX + width + this.border, dy + height + this.halfBorder + 1, point.getX(), point.getY())) {
                stringBuffer.delete_(0, stringBuffer.length());
                stringBuffer.append(commonLabels.ITEM_LABEL);
                stringBuffer.append(item.getLabel());
                stringBuffer.append(CommonSeps.getInstance().SPACE);
                stringBuffer.append(commonLabels.INDEX_LABEL);
                stringBuffer.appendint(index);
                this.logUtil.putF(jstr(stringBuffer), this, ScrollSelectionForm.GET_SELECTED_INDEX);
                return index;
            }
            if (this.formType is formTypeFactory.HORIZONTAL_FORM) {
                dx = dx + width + this.border;
                if (dx > this.rectangle.getMaxX()) {
                    break;
                }
            } else if (this.formType is formTypeFactory.VERTICAL_CENTER_FORM) {
                dy = dy + height + this.border;
                if (dy > this.rectangle.getMaxY()) {
                    break;
                }
            } else if (this.formType is formTypeFactory.NULL_FORM_TYPE) {
            } else {
                throw jthrowable(new JException(formTypeFactory.UNK));
            }
        }
        return -1;
    }
    

    int processInputKey(int gameKeyCode)
    {
        FormTypeFactory formTypeFactory = FormTypeFactory.getInstance();
        if (this.size() == 0) {
            return -1;
        }
        int index = this.getSelectedIndex();
        if (this.formType is formTypeFactory.HORIZONTAL_FORM || this.formType is formTypeFactory.TEMP_HORIZONTAL_FORM) {
            if (gameKeyCode == Canvas.RIGHT) {
                index++;
            } else if (gameKeyCode == Canvas.LEFT) {
                index--;
            }
        } else if (this.formType is formTypeFactory.VERTICAL_CENTER_FORM) {
            if (gameKeyCode == Canvas.DOWN) {
                index++;
            } else if (gameKeyCode == Canvas.UP) {
                index--;
            }
        } else if (this.formType is formTypeFactory.NULL_FORM_TYPE) {
        } else {
            throw jthrowable(new JException(formTypeFactory.UNK));
        }
        int max = this.size() - 1;
        if (index < 0) {
            this.setSelectedIndex(0);
        } else if (index > max) {
            this.setSelectedIndex(max);
        } else {
            this.setSelectedIndex(index);
        }
        return -1;
    }
    

    bool isInForm(GPoint point)
    {
        if (this.rectangleCollisionUtil.isInside(this.x, this.y - this.halfBorder, this.rectangle.getMaxX() + this.border, this.rectangle.getMaxY() + this.border, point.getX(), point.getY())) {
            this.logUtil.putF(jstr(new StringMaker().append(StringUtil.getInstance().toString(point)).append(ScrollSelectionForm.INSIDE_FORM)), this, ScrollSelectionForm.IS_IN_FORM);
            return true;
        }
        return false;
    }
    

    int paintItem(Graphics graphics, int index, ABCustomItem item, int x, int y)
    {
        item.paintXY(graphics, x, y);
        int width = item.getMinimumWidth();
        int height = item.getMinimumHeight();
        graphics.setColor(this.getButtonBasicColor().intValue());
        int adjustedBorder = 3;
        graphics.drawRect(x - this.halfBorder - adjustedBorder, y - this.halfBorder - adjustedBorder, width + this.border + this.adjustedExtraBorder, height + this.border + this.adjustedExtraBorder);
        return this.scrollSelectionFormFormTypeItemIndexPaintable.paint(graphics, index, item, x, y);
    }
    

    int paintUnselectedItem(Graphics graphics, int index, ABCustomItem item, int x, int y)
    {
        graphics.setColor(this.getButtonBasicColor().intValue());
        item.paintUnselected(graphics, x, y);
        return this.scrollSelectionFormFormTypeItemIndexPaintable.paint(graphics, index, item, x, y);
    }
    

    int getDiffX(ABCustomItem item)
    {
        return 0;
    }
    

    int getDx()
    {
        return this.x;
    }
    

    int getDy()
    {
        return this.y;
    }
    

    void setButtonBasicColor(BasicColor buttonBasicColor)
    {
        this.buttonBasicColor = buttonBasicColor;
    }
    

    private BasicColor getButtonBasicColor()
    {
        return this.buttonBasicColor;
    }
}

