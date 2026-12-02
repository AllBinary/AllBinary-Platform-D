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
module org_allbinary_game_layer_AllBinaryJ2METiledLayer;

import jall;
static import javax_microedition_lcdui_Font;
static import javax_microedition_lcdui_Graphics;
static import javax_microedition_lcdui_game_TiledLayer;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_game_layer_AllBinaryTiledLayer;

class AllBinaryJ2METiledLayer : org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer
{
    alias Font = javax_microedition_lcdui_Font.Font;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias TiledLayer = javax_microedition_lcdui_game_TiledLayer.TiledLayer;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias AllBinaryTiledLayer = org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer;
    TiledLayer tiledLayerP;
    int debugColor;
    Font font2;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_AllBinaryJ2METiledLayer()
{
    this.font2 = Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, 4);
}
    static if (__traits(hasMember, org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer, "paint") && __traits(getOverloads, org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer, "paint").length > 0) alias paint = org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer.paint;
    static if (__traits(hasMember, org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer, "moveDXY") && __traits(getOverloads, org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer, "moveDXY").length > 0) alias moveDXY = org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer.moveDXY;
    static if (__traits(hasMember, org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer, "setPosition") && __traits(getOverloads, org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer, "setPosition").length > 0) alias setPosition = org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer.setPosition;
    static if (__traits(hasMember, org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer, "getCellWidth") && __traits(getOverloads, org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer, "getCellWidth").length > 0) alias getCellWidth = org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer.getCellWidth;
    static if (__traits(hasMember, org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer, "getCellHeight") && __traits(getOverloads, org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer, "getCellHeight").length > 0) alias getCellHeight = org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer.getCellHeight;
    static if (__traits(hasMember, org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer, "getCell") && __traits(getOverloads, org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer, "getCell").length > 0) alias getCell = org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer.getCell;
    static if (__traits(hasMember, org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer, "getColumns") && __traits(getOverloads, org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer, "getColumns").length > 0) alias getColumns = org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer.getColumns;
    static if (__traits(hasMember, org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer, "getRows") && __traits(getOverloads, org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer, "getRows").length > 0) alias getRows = org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer.getRows;
    static if (__traits(hasMember, org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer, "setCell") && __traits(getOverloads, org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer, "setCell").length > 0) alias setCell = org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer.setCell;
    static if (__traits(hasMember, org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer, "getAnimatedTile") && __traits(getOverloads, org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer, "getAnimatedTile").length > 0) alias getAnimatedTile = org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer.getAnimatedTile;
    

    this(Integer dataId, TiledLayer tiledLayer, int[][] mapTwoDArray, int debugColor)
    {
        super(dataId, tiledLayer.getWidth(), tiledLayer.getHeight(), tiledLayer.getCellWidth(), tiledLayer.getCellHeight());
        this.jfields_AllBinaryJ2METiledLayer();
        this.tiledLayerP = tiledLayer;
        this.debugColor = debugColor;
        this.setCells(mapTwoDArray);
    }
    

    override void paint(Graphics graphics)
    {
        this.tiledLayerP.paint(graphics);
    }
    

    void paintDebug(Graphics graphics)
    {
        Font font = graphics.getFont();
        graphics.setFont(this.font2);
        graphics.setColor(this.debugColor);
        int x = this.tiledLayerP.getX();
        int y = this.tiledLayerP.getY();
        int firstColumn = 0;
        int firstRow = 0;
        int totalColumns = this.tiledLayerP.getColumns();
        int totalRows = this.tiledLayerP.getRows();
        int x0 = x;
        int tile = 0;
        int tileHeight = this.tiledLayerP.getCellHeight();
        int tileWidth = this.tiledLayerP.getCellWidth();
        CommonSeps commonSeps = CommonSeps.getInstance();
        StringMaker stringMaker = new StringMaker();
        for (int rowIndex = firstRow; rowIndex < totalRows; rowIndex++, y += tileHeight) {
            x = x0;
            for (int columnIndex = firstColumn; columnIndex < totalColumns; columnIndex++, x += tileWidth) {
                tile = this.tiledLayerP.getCell(columnIndex, rowIndex);
                if (tile < 0) {
                    tile = this.tiledLayerP.getAnimatedTile(tile);
                }
                if (tile == 0) {
                    continue;
                }
                tile--;
                stringMaker.delete_(0, stringMaker.length());
                graphics.drawString(jstr(stringMaker.appendint(columnIndex).append(commonSeps.COMMA).appendint(rowIndex).append(commonSeps.COLON).appendint(tile)), x + 5, y + 10, 0);
            }
        }
        graphics.setFont(font);
    }
    

    override void moveDXY(int dx, int dy)
    {
        this.tiledLayerP.move(dx, dy);
        super.moveDXY(-dx, -dy);
    }
    

    override void setPosition(int x, int y, int z)
    {
        this.tiledLayerP.setPosition(x, y);
        super.setPosition(-x, -y, z);
    }
    

    TiledLayer getTiledLayer()
    {
        return this.tiledLayerP;
    }
    

    override int getCellWidth()
    {
        return this.tiledLayerP.getCellWidth();
    }
    

    override int getCellHeight()
    {
        return this.tiledLayerP.getCellHeight();
    }
    

    override int getCell(int col, int row)
    {
        return this.tiledLayerP.getCell(col, row);
    }
    

    override int getColumns()
    {
        return this.tiledLayerP.getColumns();
    }
    

    override int getRows()
    {
        return this.tiledLayerP.getRows();
    }
    

    override void setCell(int col, int row, int index)
    {
        this.tiledLayerP.setCell(col, row, index);
    }
    

    override int getAnimatedTile(int animationTileIndex)
    {
        return this.tiledLayerP.getAnimatedTile(animationTileIndex);
    }
}

