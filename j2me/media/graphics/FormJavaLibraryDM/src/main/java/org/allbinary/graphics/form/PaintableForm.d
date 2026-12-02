// Generated Code Do Not Modify
module org_allbinary_graphics_form_PaintableForm;

import jall;
static import org_allbinary_graphics_GPoint;
static import org_allbinary_graphics_Rectangle;
static import org_allbinary_graphics_RectangleFactory;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_graphics_displayable_CanvasStrings;
static import org_allbinary_graphics_form_item_ABCustomItem;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_graphics_form_ABCustomForm;
static import org_allbinary_graphics_form_FormTypeFactory;
static import org_allbinary_graphics_form_FormType;

class PaintableForm : org_allbinary_graphics_form_ABCustomForm.ABCustomForm
{
    alias GPoint = org_allbinary_graphics_GPoint.GPoint;
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    alias RectangleFactory = org_allbinary_graphics_RectangleFactory.RectangleFactory;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias CanvasStrings = org_allbinary_graphics_displayable_CanvasStrings.CanvasStrings;
    alias ABCustomItem = org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias ABCustomForm = org_allbinary_graphics_form_ABCustomForm.ABCustomForm;
    alias FormTypeFactory = org_allbinary_graphics_form_FormTypeFactory.FormTypeFactory;
    alias FormType = org_allbinary_graphics_form_FormType.FormType;
    CanvasStrings canvasStrings;
    Rectangle rectangle;
    int x;
    int y;
    FormType formType;
    private static __gshared JObject jcell_NULL_PAINTABLE_FORM;
    private static ref JObject NULL_PAINTABLE_FORM() { jclinit(); return jcell_NULL_PAINTABLE_FORM; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_PAINTABLE_FORM = NullUtil.getInstance().NULL_OBJECT;
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_PaintableForm()
{
    this.canvasStrings = CanvasStrings.getInstance();
    this.rectangle = RectangleFactory.SINGLETON;
    this.formType = FormTypeFactory.getInstance().NULL_FORM_TYPE;
}
    static if (__traits(hasMember, org_allbinary_graphics_form_ABCustomForm.ABCustomForm, "getWidth") && __traits(getOverloads, org_allbinary_graphics_form_ABCustomForm.ABCustomForm, "getWidth").length > 0) alias getWidth = org_allbinary_graphics_form_ABCustomForm.ABCustomForm.getWidth;
    

    static PaintableForm getNullPaintableForm()
    {
        if (PaintableForm.NULL_PAINTABLE_FORM is NullUtil.getInstance().NULL_OBJECT) {
            PaintableForm.NULL_PAINTABLE_FORM = new PaintableForm(StringUtil.getInstance().EMPTY_STRING, new ABCustomItem[](0), BasicColorFactory.getInstance().BLACK, BasicColorFactory.getInstance().WHITE);
        }
        return jcast!(PaintableForm)(PaintableForm.NULL_PAINTABLE_FORM);
    }
    

    this(string title, ABCustomItem[] items, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
    {
        super(title, items, backgroundBasicColor, foregroundBasicColor);
        this.jfields_PaintableForm();
        this.setSelectedIndex(0);
    }
    

    void init_(Rectangle rectangle, FormType formType)
    {
        this.rectangle = rectangle;
        GPoint point = this.rectangle.getPoint();
        this.x = point.getX();
        this.y = point.getY();
        this.formType = formType;
    }
    

    override int getWidth()
    {
        return this.rectangle.getWidth();
    }
}

