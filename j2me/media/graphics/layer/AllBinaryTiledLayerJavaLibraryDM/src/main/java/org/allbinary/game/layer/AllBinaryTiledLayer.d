/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
module org_allbinary_game_layer_AllBinaryTiledLayer;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_graphics_paint_PaintableInterface;
static import org_allbinary_layer_Layer;
static import org_allbinary_layer_NamedInterface;

class AllBinaryTiledLayer : org_allbinary_layer_Layer.Layer, org_allbinary_layer_NamedInterface.NamedInterface, org_allbinary_graphics_paint_PaintableInterface.PaintableInterface
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias PaintableInterface = org_allbinary_graphics_paint_PaintableInterface.PaintableInterface;
    alias Layer = org_allbinary_layer_Layer.Layer;
    alias NamedInterface = org_allbinary_layer_NamedInterface.NamedInterface;
    private int cellWidth;
    private int cellHeight;
    private int halfWidth;
    private int halfHeight;
    private int halfCellWidth;
    private int halfCellHeight;
    private Integer dataId;
    static if (__traits(hasMember, org_allbinary_layer_Layer.Layer, "paint") && __traits(getOverloads, org_allbinary_layer_Layer.Layer, "paint").length > 0) alias paint = org_allbinary_layer_Layer.Layer.paint;
    

    this(Integer dataId, int width, int height, int cellWidth, int cellHeight)
    {
        super(0, 0);
        this.dataId = dataId;
        this.setLayerWidth(width);
        this.setLayerHeight(height);
        super.setPosition(0, 0, 0);
        this.cellWidth = cellWidth;
        this.cellHeight = cellHeight;
        this.halfWidth = (this.getWidth() >> 1);
        this.halfHeight = (this.getHeight() >> 1);
        this.halfCellWidth = (cellWidth >> 1);
        this.halfCellHeight = (cellHeight >> 1);
    }
    

    void setCells(int[][] mapTwoDArray)
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append("Start: r: ");
        stringBuffer.appendint(cast(int) mapTwoDArray.length);
        stringBuffer.append(" c: ");
        stringBuffer.appendint(cast(int) mapTwoDArray[0].length);
        stringBuffer.append(" rows: ");
        stringBuffer.appendint(this.getRows());
        stringBuffer.append(" columns: ");
        stringBuffer.appendint(this.getColumns());
        this.logUtil.putF(jstr(stringBuffer), this, "setCells");
        int rows = this.getRows();
        int columns = this.getColumns();
        for (int col = 0; col < columns; col++) {
            for (int row = 0; row < rows; row++) {
                this.setCell(col, row, mapTwoDArray[row][col]);
            }
        }
    }
    

    void updateCells(int[][] mapTwoDArray, int fromTileId, int toTileId)
    {
        int rows = this.getRows();
        int columns = this.getColumns();
        for (int col = 0; col < columns; col++) {
            for (int row = 0; row < rows; row++) {
                if (fromTileId == mapTwoDArray[row][col]) {
                    mapTwoDArray[row][col] = toTileId;
                    this.setCell(col, row, mapTwoDArray[row][col]);
                }
            }
        }
    }
    

    string getName()
    {
        return jclassName(this);
    }
    

    override void paint(Graphics graphics)
    {
    }
    

    void paintThreed(Graphics graphics)
    {
    }
    

    int getX2()
    {
        return this.x + this.getWidth();
    }
    

    int getY2()
    {
        return this.y + this.getHeight();
    }
    

    int getZ2()
    {
        return cast(int) ((this.z + this.getDepth()));
    }
    

    int getCellWidth()
    {
        return this.cellWidth;
    }
    

    int getCellHeight()
    {
        return this.cellHeight;
    }
    

    int getCell(int col, int row)
    {
        return -1;
    }
    

    int getColumns()
    {
        return -1;
    }
    

    int getRows()
    {
        return -1;
    }
    

    void setCell(int col, int row, int tileIndex)
    {
    }
    

    int getHalfWidth()
    {
        return this.halfWidth;
    }
    

    int getHalfHeight()
    {
        return this.halfHeight;
    }
    

    Integer getDataId()
    {
        return this.dataId;
    }
    

    int getHalfCellWidth()
    {
        return this.halfCellWidth;
    }
    

    int getHalfCellHeight()
    {
        return this.halfCellHeight;
    }
    

    bool isOnTileLayer(int column, int row)
    {
        if (this.getColumns() > column && this.getRows() > row && row >= 0 && column >= 0) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    int getAnimatedTile(int animationTileIndex)
    {
        return animationTileIndex;
    }
}

