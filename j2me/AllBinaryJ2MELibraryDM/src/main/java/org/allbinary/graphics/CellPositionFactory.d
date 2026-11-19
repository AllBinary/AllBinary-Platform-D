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
module org_allbinary_graphics_CellPositionFactory;

import jall;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_graphics_CellPosition;

class CellPositionFactory : JObjectBase
{
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias CellPosition = org_allbinary_graphics_CellPosition.CellPosition;
    LogUtil logUtil;
    CellPosition NONE;
    private CellPosition[][] cellPositionArray;
    private int columns;
    private int rows;
    private static __gshared CellPositionFactory jcell_SINGLETON;
    private static ref CellPositionFactory SINGLETON() { jclinit(); return jcell_SINGLETON; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_SINGLETON = new CellPositionFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_CellPositionFactory()
{
    this.logUtil = LogUtil.getInstance();
    this.NONE = new CellPosition(-1, -1, -1, -1);
    this.cellPositionArray = new CellPosition[][](0, 0);
}
    

    static CellPositionFactory getInstance()
    {
        return CellPositionFactory.SINGLETON;
    }
    

    this()
    {
        this.jfields_CellPositionFactory();
    }
    

    void init_(int columns, int rows)
    {
        CommonStrings commonStrings = CommonStrings.getInstance();
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append("Init: columns: ");
        stringBuffer.appendint(columns);
        stringBuffer.append(" rows: ");
        stringBuffer.appendint(rows);
        this.logUtil.putF(jstr(stringBuffer), this, commonStrings.INIT);
        this.cellPositionArray = new CellPosition[][](columns, rows);
        this.columns = columns;
        this.rows = rows;
        for (int column = 0; column < columns; column++) {
            for (int row = 0; row < rows; row++) {
                this.createInstance(column, row);
            }
        }
    }
    

    CellPosition getInstanceColRow(int i_column, int i_row)
    {
        try {
            return this.cellPositionArray[i_column][i_row];
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(jstr(new StringMaker().append("columns: ").appendint(this.getColumns()).append(" rows: ").appendint(this.getRows()).append(" col: ").appendint(i_column).append(" row: ").appendint(i_row)), this, commonStrings.GET_INSTANCE, e);
            return this.NONE;
        }
        return null;
    }
    

    CellPosition createInstance(int i_column, int i_row)
    {
        CellPosition cellPositionCanBeNull = this.cellPositionArray[i_column][i_row];
        if (cellPositionCanBeNull is null) {
            cellPositionCanBeNull = new CellPosition(i_column, i_row, this.columns, this.rows);
            this.cellPositionArray[i_column][i_row] = cellPositionCanBeNull;
        }
        return cellPositionCanBeNull;
    }
    

    int getColumns()
    {
        return this.columns;
    }
    

    int getRows()
    {
        return this.rows;
    }
}

