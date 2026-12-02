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
module org_allbinary_media_graphics_geography_pathfinding_PathFindingNode;

import jall;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_media_graphics_geography_map_SimpleGeographicMapCellPositionFactory;
static import org_allbinary_string_CommonLabels;

class PathFindingNode : JObjectBase
{
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias SimpleGeographicMapCellPositionFactory = org_allbinary_media_graphics_geography_map_SimpleGeographicMapCellPositionFactory.SimpleGeographicMapCellPositionFactory;
    alias CommonLabels = org_allbinary_string_CommonLabels.CommonLabels;
    JObject parent;
    GeographicMapCellPosition geographicMapCellPosition;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_PathFindingNode()
{
    this.parent = NullUtil.getInstance().NULL_OBJECT;
    this.geographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
}
    

    this(JObject parent, GeographicMapCellPosition geographicMapCellPosition)
    {
        this.jfields_PathFindingNode();
        this.parent = parent;
        this.setGeographicMapCellPositionP(geographicMapCellPosition);
        if (this.geographicMapCellPosition is SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            throw jthrowable(new JException("No GeographicMapCellPosition"));
        }
    }
    

    PathFindingNode getParentP()
    {
        return jcast!(PathFindingNode)(this.parent);
    }
    

    void setGeographicMapCellPositionP(GeographicMapCellPosition geographicMapCellPosition)
    {
        this.geographicMapCellPosition = geographicMapCellPosition;
    }
    

    override string toString()
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append(jclassName(this));
        stringBuffer.append(CommonLabels.getInstance().COLON_SEP);
        stringBuffer.append(" Path: ");
        stringBuffer.append(jstr(this.geographicMapCellPosition));
        PathFindingNode pathFindingNode = this.getParentP();
        while (pathFindingNode !is null) {
            stringBuffer.append(jstr(pathFindingNode.geographicMapCellPosition));
            stringBuffer.append(CommonSeps.getInstance().SPACE);
            pathFindingNode = pathFindingNode.getParentP();
        }
        return jstr(stringBuffer);
    }
}

