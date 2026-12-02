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
module org_allbinary_media_graphics_geography_map_BasicGeographicMapCellPositionFactory;

import jall;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_game_layer_AllBinaryTiledLayer;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPositionFactoryInterface;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPositionFactoryInitVisitorInterface;

class BasicGeographicMapCellPositionFactory : JObjectBase
{
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias AllBinaryTiledLayer = org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    alias GeographicMapCellPositionFactoryInterface = org_allbinary_media_graphics_geography_map_GeographicMapCellPositionFactoryInterface.GeographicMapCellPositionFactoryInterface;
    alias GeographicMapCellPositionFactoryInitVisitorInterface = org_allbinary_media_graphics_geography_map_GeographicMapCellPositionFactoryInitVisitorInterface.GeographicMapCellPositionFactoryInitVisitorInterface;
    LogUtil logUtil;
    GeographicMapCellPosition[][] geographicMapCellPositionArray;
    BasicGeographicMap geographicMapInterface;
    GeographicMapCellPositionFactoryInterface geographicMapCellPositionFactoryInterface;
    private int columns;
    private int rows;
    private AllBinaryTiledLayer tiledLayer;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_BasicGeographicMapCellPositionFactory()
{
    this.logUtil = LogUtil.getInstance();
}
    

    this(BasicGeographicMap geographicMapInterface)
    {
        this.jfields_BasicGeographicMapCellPositionFactory();
        this.geographicMapInterface = geographicMapInterface;
        this.geographicMapCellPositionFactoryInterface = this.geographicMapInterface.getGeographicMapCellPositionFactoryInterface();
        this.tiledLayer = this.geographicMapInterface.getAllBinaryTiledLayer();
        this.columns = this.tiledLayer.getColumns();
        this.rows = this.tiledLayer.getRows();
        this.geographicMapCellPositionArray = new GeographicMapCellPosition[][](this.rows, this.columns);
        this.init_();
    }
    

    private void init_()
    {
        AllBinaryTiledLayer tiledLayer = this.tiledLayer;
        int columns = this.getColumns();
        int rows = this.getRows();
        int width = tiledLayer.getCellWidth();
        int height = tiledLayer.getCellHeight();
        for (int column = 0; column < columns; column++) {
            for (int row = 0; row < rows; row++) {
                this.createInstance(column, row, width, height);
            }
        }
    }
    

    void visit(GeographicMapCellPositionFactoryInitVisitorInterface geographicMapCelPositionFactoryInitVisitorInterface)
    {
        AllBinaryTiledLayer tiledLayer = this.tiledLayer;
        int columns = this.getColumns();
        int rows = this.getRows();
        try {
            GeographicMapCellPosition cellPosition;
            for (int column = 0; column < columns; column++) {
                for (int row = 0; row < rows; row++) {
                    cellPosition = this.getAt(column, row);
                    geographicMapCelPositionFactoryInitVisitorInterface.visit(tiledLayer, cellPosition);
                }
            }
        } catch (JException e) {
            CommonSeps commonSeps = CommonSeps.getInstance();
            this.logUtil.put(jstr(new StringMaker().append(commonSeps.BRACKET_OPEN).appendint(rows).append(commonSeps.BRACKET_CLOSE).append(commonSeps.BRACKET_OPEN).appendint(columns).append(commonSeps.BRACKET_CLOSE)), this, "visit", e);
            throw jthrowable(e);
        }
    }
    

    GeographicMapCellPosition getAt(int i_column, int i_row)
    {
        return this.geographicMapCellPositionArray[i_row][i_column];
    }
    

    GeographicMapCellPosition getInstance(GeographicMapCellPosition anotherMapGeographicMapCellPosition)
    {
        return this.getAt(anotherMapGeographicMapCellPosition.getColumn(), anotherMapGeographicMapCellPosition.getRow());
    }
    

    GeographicMapCellPosition createInstance(int i_column, int i_row, int width, int height)
    {
        JObject cellPositionCanBeNull = this.geographicMapCellPositionArray[i_row][i_column];
        if (cellPositionCanBeNull is null) {
            cellPositionCanBeNull = this.geographicMapCellPositionFactoryInterface.getInstance(this.geographicMapInterface, i_column, i_row, this.columns, this.rows, width, height);
            this.geographicMapCellPositionArray[i_row][i_column] = jcast!(GeographicMapCellPosition)(cellPositionCanBeNull);
        }
        return jcast!(GeographicMapCellPosition)(cellPositionCanBeNull);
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

