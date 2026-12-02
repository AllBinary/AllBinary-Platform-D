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
module org_allbinary_media_graphics_geography_map_racetrack_RaceTrackData;

import jall;
static import javax_microedition_lcdui_Image;
static import javax_microedition_lcdui_NullImage;
static import org_allbinary_graphics_CellPosition;
static import org_allbinary_logic_NullUtil;

class RaceTrackData : JObjectBase
{
    alias Image = javax_microedition_lcdui_Image.Image;
    alias NullImage = javax_microedition_lcdui_NullImage.NullImage;
    alias CellPosition = org_allbinary_graphics_CellPosition.CellPosition;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    private Image tileSetImage;
    private Image miniTileSetImage;
    private int cellWidth = 0;
    private int cellHeight = 0;
    private int miniCellWidth = 0;
    private int miniCellHeight = 0;
    private int[][] mapArray;
    private int[] cellTypeIdToGeographicMapCellTypeArray;
    private CellPosition[] NO_OVER_PASSES_ARRAY;
    private CellPosition[] overPassGeographicMapCellPositionArray;
    private Integer id;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_RaceTrackData()
{
    this.tileSetImage = NullImage.NULL_IMAGE;
    this.miniTileSetImage = NullImage.NULL_IMAGE;
    this.mapArray = NullUtil.getInstance().NULL_INT_ARRAY_ARRAY;
    this.cellTypeIdToGeographicMapCellTypeArray = NullUtil.getInstance().NULL_INT_ARRAY;
    this.NO_OVER_PASSES_ARRAY = new CellPosition[](0);
    this.overPassGeographicMapCellPositionArray = this.NO_OVER_PASSES_ARRAY;
}
    

    this(Integer id, int cellWidth, int cellHeight, int miniCellWidth, int miniCellHeight, int[] cellTypeIdToGeographicMapCellTypeArray, int[][] mapArray)
    {
        this.jfields_RaceTrackData();
        this.id = id;
        this.cellWidth = cellWidth;
        this.cellHeight = cellHeight;
        this.miniCellWidth = miniCellWidth;
        this.miniCellHeight = miniCellHeight;
        this.mapArray = mapArray;
        this.cellTypeIdToGeographicMapCellTypeArray = cellTypeIdToGeographicMapCellTypeArray;
    }
    

    void setMapArray(int[][] mapArray)
    {
        this.mapArray = mapArray;
    }
    

    int[][] getMapArray()
    {
        return this.mapArray;
    }
    

    void setCellTypeIdToGeographicMapCellTypeArray(int[] cellTypeIdToGeographicMapCellTypeArray)
    {
        this.cellTypeIdToGeographicMapCellTypeArray = cellTypeIdToGeographicMapCellTypeArray;
    }
    

    int[] getCellTypeIdToGeographicMapCellTypeArray()
    {
        return this.cellTypeIdToGeographicMapCellTypeArray;
    }
    

    private void setCellWidth(int cellWidth)
    {
        this.cellWidth = cellWidth;
    }
    

    int getCellWidth()
    {
        return this.cellWidth;
    }
    

    private void setCellHeight(int cellHeight)
    {
        this.cellHeight = cellHeight;
    }
    

    int getCellHeight()
    {
        return this.cellHeight;
    }
    

    CellPosition[] getOverPassGeographicMapCellPositionArray()
    {
        return this.overPassGeographicMapCellPositionArray;
    }
    

    void setOverPassGeographicMapCellPositionArray(CellPosition[] overPassGeographicMapCellPositionArray)
    {
        this.overPassGeographicMapCellPositionArray = overPassGeographicMapCellPositionArray;
    }
    

    Image getTileSetImage()
    {
        return this.tileSetImage;
    }
    

    void setTileSetImage(Image tileSetImage)
    {
        this.tileSetImage = tileSetImage;
    }
    

    Image getMiniTileSetImage()
    {
        return this.miniTileSetImage;
    }
    

    void setMiniTileSetImage(Image miniTileSetImage)
    {
        this.miniTileSetImage = miniTileSetImage;
    }
    

    int getMiniCellWidth()
    {
        return this.miniCellWidth;
    }
    

    void setMiniCellWidth(int miniCellWidth)
    {
        this.miniCellWidth = miniCellWidth;
    }
    

    int getMiniCellHeight()
    {
        return this.miniCellHeight;
    }
    

    void setMiniCellHeight(int miniCellHeight)
    {
        this.miniCellHeight = miniCellHeight;
    }
    

    void setId(Integer id)
    {
        this.id = id;
    }
    

    Integer getId()
    {
        return this.id;
    }
}

