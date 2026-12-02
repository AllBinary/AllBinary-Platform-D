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
module org_allbinary_input_motion_button_TouchButtonsMappingPaintable;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_graphics_CellPositionFactory;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_paint_Paintable;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_input_motion_button_TouchButtonLocationHelper;
static import org_allbinary_input_motion_button_CommonButtons;
static import org_allbinary_input_motion_button_TouchButton;
static import org_allbinary_input_motion_button_BasicTouchInputFactory;
static import org_allbinary_input_motion_button_TouchButtonBlankResource;

class TouchButtonsMappingPaintable : org_allbinary_graphics_paint_Paintable.Paintable
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias CellPositionFactory = org_allbinary_graphics_CellPositionFactory.CellPositionFactory;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias Paintable = org_allbinary_graphics_paint_Paintable.Paintable;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias TouchButtonLocationHelper = org_allbinary_input_motion_button_TouchButtonLocationHelper.TouchButtonLocationHelper;
    alias CommonButtons = org_allbinary_input_motion_button_CommonButtons.CommonButtons;
    alias TouchButton = org_allbinary_input_motion_button_TouchButton.TouchButton;
    alias BasicTouchInputFactory = org_allbinary_input_motion_button_BasicTouchInputFactory.BasicTouchInputFactory;
    alias TouchButtonBlankResource = org_allbinary_input_motion_button_TouchButtonBlankResource.TouchButtonBlankResource;
    LogUtil logUtil;
    int foregroundColor;
    private Paintable[][] paintableTable;
    private TouchButtonLocationHelper touchButtonLocationHelper;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_TouchButtonsMappingPaintable()
{
    this.logUtil = LogUtil.getInstance();
    this.paintableTable = new Paintable[][](0, 0);
    this.touchButtonLocationHelper = new TouchButtonLocationHelper();
}
    static if (__traits(hasMember, org_allbinary_graphics_paint_Paintable.Paintable, "paint") && __traits(getOverloads, org_allbinary_graphics_paint_Paintable.Paintable, "paint").length > 0) alias paint = org_allbinary_graphics_paint_Paintable.Paintable.paint;
    

    this(BasicColor basicColor)
    {
        this.jfields_TouchButtonsMappingPaintable();
        this.foregroundColor = basicColor.intValue();
        this.init_();
    }
    

    private void init_()
    {
        try {
            this.paintableTable = this.createPaintableTable();
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, "updateRectangle", e);
        }
    }
    

    private Paintable[][] createPaintableTable()
    {
        int totalColumns = this.touchButtonLocationHelper.getTotalColumns();
        int totalRows = this.touchButtonLocationHelper.getTotalRows();
        Paintable[][] paintableTable = new Paintable[][](totalColumns, totalRows);
        CellPositionFactory cellPositionFactory = CellPositionFactory.getInstance();
        CommonButtons commonButtons = CommonButtons.getInstance();
        for (int index = totalColumns - 1; index >= 0; index--) {
            for (int rowIndex = totalRows - 1; rowIndex >= 0; rowIndex--) {
                this.paintableTable[index][rowIndex] = TouchButton.createButton(BasicTouchInputFactory.getInstance().NONE, TouchButtonBlankResource.getInstance(), commonButtons.NORMAL_BUTTON, cellPositionFactory.getInstanceColRow(index, rowIndex), this.touchButtonLocationHelper.getColumnsRemainderHalf(), this.touchButtonLocationHelper.getRowsRemainderHalf());
            }
        }
        return paintableTable;
    }
    

    override void paint(Graphics graphics)
    {
        int totalColumns = this.touchButtonLocationHelper.getTotalColumns();
        int totalRows = this.touchButtonLocationHelper.getTotalRows();
        for (int index = totalColumns - 1; index >= 0; index--) {
            for (int rowIndex = totalRows - 1; rowIndex >= 0; rowIndex--) {
                this.paintableTable[index][rowIndex].paint(graphics);
            }
        }
    }
}

