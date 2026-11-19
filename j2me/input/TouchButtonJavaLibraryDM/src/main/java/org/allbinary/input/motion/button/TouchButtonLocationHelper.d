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
module org_allbinary_input_motion_button_TouchButtonLocationHelper;

import jall;
static import org_allbinary_graphics_displayable_DisplayInfoSingleton;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_input_motion_button_CommonButtons;

class TouchButtonLocationHelper : JObjectBase
{
    alias DisplayInfoSingleton = org_allbinary_graphics_displayable_DisplayInfoSingleton.DisplayInfoSingleton;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias CommonButtons = org_allbinary_input_motion_button_CommonButtons.CommonButtons;
    private int totalColumns;
    private int totalRows;
    private int columnsRemainder;
    private int rowsRemainder;
    private int columnsRemainderHalf;
    private int rowsRemainderHalf;
    

    this()
    {
        int buttonSize = CommonButtons.getInstance().STANDARD_BUTTON_SIZE;
        DisplayInfoSingleton displayInfo = DisplayInfoSingleton.getInstance();
        this.totalColumns = Math.round(cast(float) (displayInfo.getLastWidth()) / cast(float) (buttonSize));
        this.totalRows = Math.round(cast(float) (displayInfo.getLastHeight()) / cast(float) (buttonSize));
        this.columnsRemainder = displayInfo.getLastWidth() % buttonSize;
        this.columnsRemainderHalf = (this.columnsRemainder >> 1);
        this.rowsRemainder = displayInfo.getLastHeight() % buttonSize;
        this.rowsRemainderHalf = (this.rowsRemainder >> 1);
    }
    

    int getTotalColumns()
    {
        return this.totalColumns;
    }
    

    int getTotalRows()
    {
        return this.totalRows;
    }
    

    int getColumnsRemainder()
    {
        return this.columnsRemainder;
    }
    

    int getRowsRemainder()
    {
        return this.rowsRemainder;
    }
    

    int getColumnsRemainderHalf()
    {
        return this.columnsRemainderHalf;
    }
    

    int getRowsRemainderHalf()
    {
        return this.rowsRemainderHalf;
    }
    

    override string toString()
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append("totalColumns: ");
        stringBuffer.appendint(this.totalColumns);
        stringBuffer.append(" totalRows: ");
        stringBuffer.appendint(this.totalRows);
        stringBuffer.append(" columnsRemainder: ");
        stringBuffer.appendint(this.columnsRemainder);
        stringBuffer.append(" rowsRemainder: ");
        stringBuffer.appendint(this.rowsRemainder);
        stringBuffer.append(" columnsRemainderHalf: ");
        stringBuffer.appendint(this.columnsRemainderHalf);
        stringBuffer.append(" rowsRemainderHalf: ");
        stringBuffer.appendint(this.rowsRemainderHalf);
        return jstr(stringBuffer);
    }
}

