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
module org_allbinary_media_graphics_geography_pathfinding_PathFindingNodeCostInfo;

import jall;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_string_CommonLabels;
static import org_allbinary_media_graphics_geography_pathfinding_PathFindingNodeCostInfoData;

class PathFindingNodeCostInfo : JObjectBase, Comparable
{
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias CommonLabels = org_allbinary_string_CommonLabels.CommonLabels;
    alias PathFindingNodeCostInfoData = org_allbinary_media_graphics_geography_pathfinding_PathFindingNodeCostInfoData.PathFindingNodeCostInfoData;
    private PathFindingNodeCostInfoData pathFindingNodeCostInfoData;
    long costFromStartP;
    long costToEndP;
    long totalCostP;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_PathFindingNodeCostInfo()
{
    this.pathFindingNodeCostInfoData = PathFindingNodeCostInfoData.getInstance();
}
    

    this(long costFromStart, long costToGoal)
    {
        this.jfields_PathFindingNodeCostInfo();
        this.costFromStartP = costFromStart;
        this.costToEndP = costToGoal;
        this.setCalculatedTotalCost();
    }
    

    void setCostToEnd(long costToEnd)
    {
        this.costToEndP = costToEnd;
    }
    

    void setTotalCost(long totalCost)
    {
        this.totalCostP = totalCost;
    }
    

    void setCalculatedTotalCost()
    {
        this.totalCostP = this.costFromStartP + this.costToEndP;
        if (this.totalCostP > cast(long) (this.pathFindingNodeCostInfoData.MAX_NODE_COST)) {
            throw jthrowable(new JException("Max Cost Exceeded"));
        }
    }
    

    void setCostFromStart(long cost)
    {
        this.costFromStartP = cost;
    }
    

    void addCostFromStart(long cost)
    {
        this.costFromStartP += cost;
    }
    

    int compareTo(PathFindingNodeCostInfo pathFindingNodeCostInfo)
    {
        if (this.totalCostP < pathFindingNodeCostInfo.totalCostP) {
            return -1;
        } else if (this.totalCostP > pathFindingNodeCostInfo.totalCostP) {
            return 1;
        }
        return 0;
    }

    int compareTo(JObject other) { return this.compareTo(jcast!(PathFindingNodeCostInfo)(other)); }
    

    override string toString()
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append(jclassName(this));
        stringBuffer.append(CommonLabels.getInstance().COLON_SEP);
        stringBuffer.append("CostFromStart: ");
        stringBuffer.appendlong(this.costFromStartP);
        stringBuffer.append(" CostToEnd: ");
        stringBuffer.appendlong(this.costToEndP);
        stringBuffer.append(" TotalCost: ");
        stringBuffer.appendlong(this.totalCostP);
        return jstr(stringBuffer);
    }
}

