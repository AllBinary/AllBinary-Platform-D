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
module org_allbinary_graphics_CellPosition;

import jall;
static import org_allbinary_graph_V;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_string_CommonSeps;

class CellPosition : org_allbinary_graph_V.V
{
    alias V = org_allbinary_graph_V.V;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    private int id;
    private int column;
    private int row;
    static if (__traits(hasMember, org_allbinary_graph_V.V, "getId") && __traits(getOverloads, org_allbinary_graph_V.V, "getId").length > 0) alias getId = org_allbinary_graph_V.V.getId;
    

    this(int column, int row, int columns, int rows)
    {
        this.column = column;
        this.row = row;
        this.id = (row * columns) + column;
    }
    

    int getColumn()
    {
        return this.column;
    }
    

    int getRow()
    {
        return this.row;
    }
    

    override string toString()
    {
        return CellPosition.toStringColRow(this.getColumn(), this.getRow());
    }
    

    static string toStringCellPosition(CellPosition basicGeographicMapCellPosition)
    {
        return CellPosition.toStringColRow(basicGeographicMapCellPosition.getColumn(), basicGeographicMapCellPosition.getRow());
    }
    

    static string toStringColRow(int i_column, int i_row)
    {
        StringMaker stringBuffer = new StringMaker();
        CommonSeps commonSeps = CommonSeps.getInstance();
        stringBuffer.append(commonSeps.PARENTHESIS_OPEN);
        stringBuffer.appendint(i_column);
        stringBuffer.append(commonSeps.COMMA);
        stringBuffer.appendint(i_row);
        stringBuffer.append(commonSeps.PARENTHESIS_CLOSE);
        return jstr(stringBuffer);
    }
    

    override int getId()
    {
        return this.id;
    }
}

