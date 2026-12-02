// Generated Code Do Not Modify
module org_allbinary_graphics_form_MultipleScrollSelectionHorizontalForm;

import jall;
static import javax_microedition_lcdui_Font;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_J2MEUtil;
static import org_allbinary_graphics_Rectangle;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_graphics_font_MyFontProcessor;
static import org_allbinary_graphics_font_UpdateMyFontInterface;
static import org_allbinary_graphics_font_UpdateMyFontProcessor;
static import org_allbinary_graphics_form_item_ABCustomItem;
static import org_allbinary_graphics_paint_NullPaintable;
static import org_allbinary_graphics_paint_Paintable;
static import org_allbinary_logic_communication_log_PreLogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_graphics_form_ScrollSelectionForm;
static import org_allbinary_graphics_form_ItemPaintableFactory;
static import org_allbinary_graphics_form_FormType;
static import org_allbinary_graphics_form_ItemIndexPaintable;
static import org_allbinary_graphics_form_MultipleScrollSelectionFormRectPaintable;
static import org_allbinary_graphics_form_FormTypeFactory;
static import org_allbinary_graphics_form_MultipleScrollSelectionFormVerticalPaintable;
static import org_allbinary_graphics_form_MultipleScrollSelectionFormHorizontalPaintable;

class MultipleScrollSelectionHorizontalForm : org_allbinary_graphics_form_ScrollSelectionForm.ScrollSelectionForm, org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface
{
    alias Font = javax_microedition_lcdui_Font.Font;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias J2MEUtil = org_allbinary_J2MEUtil.J2MEUtil;
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias MyFontProcessor = org_allbinary_graphics_font_MyFontProcessor.MyFontProcessor;
    alias UpdateMyFontInterface = org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface;
    alias UpdateMyFontProcessor = org_allbinary_graphics_font_UpdateMyFontProcessor.UpdateMyFontProcessor;
    alias ABCustomItem = org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem;
    alias NullPaintable = org_allbinary_graphics_paint_NullPaintable.NullPaintable;
    alias Paintable = org_allbinary_graphics_paint_Paintable.Paintable;
    alias PreLogUtil = org_allbinary_logic_communication_log_PreLogUtil.PreLogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias ScrollSelectionForm = org_allbinary_graphics_form_ScrollSelectionForm.ScrollSelectionForm;
    alias ItemPaintableFactory = org_allbinary_graphics_form_ItemPaintableFactory.ItemPaintableFactory;
    alias FormType = org_allbinary_graphics_form_FormType.FormType;
    alias ItemIndexPaintable = org_allbinary_graphics_form_ItemIndexPaintable.ItemIndexPaintable;
    alias MultipleScrollSelectionFormRectPaintable = org_allbinary_graphics_form_MultipleScrollSelectionFormRectPaintable.MultipleScrollSelectionFormRectPaintable;
    alias FormTypeFactory = org_allbinary_graphics_form_FormTypeFactory.FormTypeFactory;
    alias MultipleScrollSelectionFormVerticalPaintable = org_allbinary_graphics_form_MultipleScrollSelectionFormVerticalPaintable.MultipleScrollSelectionFormVerticalPaintable;
    alias MultipleScrollSelectionFormHorizontalPaintable = org_allbinary_graphics_form_MultipleScrollSelectionFormHorizontalPaintable.MultipleScrollSelectionFormHorizontalPaintable;
    private Paintable rectPaintable;
    private ItemIndexPaintable multipleScrollSelectionHorizontalFormTypeItemIndexPaintable;
    private int backgroundColor;
    private MyFontProcessor myFontProcessor;
    private bool logged = false;
    private int fontHeight = 0;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_MultipleScrollSelectionHorizontalForm()
{
    this.rectPaintable = NullPaintable.getInstance();
    this.multipleScrollSelectionHorizontalFormTypeItemIndexPaintable = ItemIndexPaintable.getInstance();
    this.backgroundColor = BasicColorFactory.getInstance().TRANSPARENT_GREY.intValue();
    this.myFontProcessor = new UpdateMyFontProcessor(this);
}
    static if (__traits(hasMember, org_allbinary_graphics_form_ScrollSelectionForm.ScrollSelectionForm, "createForm") && __traits(getOverloads, org_allbinary_graphics_form_ScrollSelectionForm.ScrollSelectionForm, "createForm").length > 0) alias createForm = org_allbinary_graphics_form_ScrollSelectionForm.ScrollSelectionForm.createForm;
    static if (__traits(hasMember, org_allbinary_graphics_form_ScrollSelectionForm.ScrollSelectionForm, "init_") && __traits(getOverloads, org_allbinary_graphics_form_ScrollSelectionForm.ScrollSelectionForm, "init_").length > 0) alias init_ = org_allbinary_graphics_form_ScrollSelectionForm.ScrollSelectionForm.init_;
    static if (__traits(hasMember, org_allbinary_graphics_form_ScrollSelectionForm.ScrollSelectionForm, "getStartIndex") && __traits(getOverloads, org_allbinary_graphics_form_ScrollSelectionForm.ScrollSelectionForm, "getStartIndex").length > 0) alias getStartIndex = org_allbinary_graphics_form_ScrollSelectionForm.ScrollSelectionForm.getStartIndex;
    static if (__traits(hasMember, org_allbinary_graphics_form_ScrollSelectionForm.ScrollSelectionForm, "paint") && __traits(getOverloads, org_allbinary_graphics_form_ScrollSelectionForm.ScrollSelectionForm, "paint").length > 0) alias paint = org_allbinary_graphics_form_ScrollSelectionForm.ScrollSelectionForm.paint;
    

    static ScrollSelectionForm createForm(string title, ABCustomItem[] items, Rectangle rectangle, FormType formType, int border, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
    {
        ScrollSelectionForm scrollSelectionForm = new MultipleScrollSelectionHorizontalForm(title, items, ItemPaintableFactory.getInstance(), border, backgroundBasicColor, foregroundBasicColor);
        scrollSelectionForm.init_(rectangle, formType);
        return scrollSelectionForm;
    }
    

    this(string title, ABCustomItem[] items, ItemPaintableFactory formPaintableFactory, int border, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
    {
        super(title, items, formPaintableFactory, border, 3, backgroundBasicColor, foregroundBasicColor);
        this.jfields_MultipleScrollSelectionHorizontalForm();
        if (J2MEUtil.isJ2ME() || J2MEUtil.isHTML()) {
        } else {
            this.rectPaintable = new MultipleScrollSelectionFormRectPaintable(this);
        }
    }
    

    void fillRect(Graphics graphics)
    {
        graphics.setColor(this.backgroundColor);
        graphics.fillRect(this.x, this.y, this.rectangle.getWidth(), this.rectangle.getHeight());
    }
    

    override void init_(Rectangle rectangle, FormType formType)
    {
        super.init_(rectangle, formType);
        FormTypeFactory formTypeFactory = FormTypeFactory.getInstance();
        if (formType is formTypeFactory.HORIZONTAL_FORM) {
            this.multipleScrollSelectionHorizontalFormTypeItemIndexPaintable = new MultipleScrollSelectionFormHorizontalPaintable(this);
        } else if (formType is formTypeFactory.VERTICAL_CENTER_FORM) {
            this.multipleScrollSelectionHorizontalFormTypeItemIndexPaintable = new MultipleScrollSelectionFormVerticalPaintable(this);
        } else if (formType is formTypeFactory.NULL_FORM_TYPE) {
        } else {
            throw jthrowable(new JException(formTypeFactory.UNK));
        }
    }
    

    void updateMeasurement(Graphics graphics)
    {
        Font font = graphics.getFont();
        this.fontHeight = font.getHeight();
        this.myFontProcessor = MyFontProcessor.getInstance();
    }
    

    int paintHorizontal(Graphics graphics, int index, ABCustomItem item, int dx, int dy)
    {
        int dx2 = this.paintItem(graphics, index, item, dx, dy) + this.border;
        this.paintable.paint(graphics, index, dx, dy);
        dx = dx2;
        return dx;
    }
    

    int paintVertical(Graphics graphics, int index, ABCustomItem item, int dx, int dy)
    {
        this.paintItem(graphics, index, item, dx, dy);
        this.paintable.paint(graphics, index, dx, dy);
        return dx;
    }
    

    override int getStartIndex()
    {
        return this.getSelectedIndex();
    }
    

    override void paint(Graphics graphics)
    {
        try {
            this.myFontProcessor.process(graphics);
            int start = this.getStartIndex();
            int size = this.size();
            int dx = this.x;
            int dy = this.y;
            this.rectPaintable.paint(graphics);
            graphics.drawString(this.getTitle(), this.x, this.y - this.fontHeight, 0);
            ABCustomItem item;
            for (int index = start; index < size; index++) {
                item = jcast!(ABCustomItem)(this.get(index));
                if (dx >= this.rectangle.getMaxX()) {
                    if (this.logged) {
                    } else {
                        this.logged = true;
                        PreLogUtil.put(jstr(new StringMaker().append("painting beyond maxx: ").appendint(this.rectangle.getMaxX())), this, this.canvasStrings.PAINT);
                    }
                }
                dx = this.multipleScrollSelectionHorizontalFormTypeItemIndexPaintable.paint(graphics, index, item, dx, dy);
            }
        } catch (JException e) {
            PreLogUtil.put(this.commonStrings.EXCEPTION, this, this.canvasStrings.PAINT);
        }
    }
}

