/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2007 AllBinary 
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
module org_allbinary_input_motion_button_EndLevelTouchButtonsBuilder;

import jall;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_util_BasicArrayListUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_input_motion_button_TouchButtonsListBuilder;
static import org_allbinary_input_motion_button_BasicTouchButtonsBuilder;
static import org_allbinary_input_motion_button_BuildingScrollTouchButtonsBuilder;
static import org_allbinary_input_motion_button_UpgradeDowngradeTouchButtonsBuilder;

class EndLevelTouchButtonsBuilder : org_allbinary_input_motion_button_TouchButtonsListBuilder.TouchButtonsListBuilder
{
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias BasicArrayListUtil = org_allbinary_util_BasicArrayListUtil.BasicArrayListUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias TouchButtonsListBuilder = org_allbinary_input_motion_button_TouchButtonsListBuilder.TouchButtonsListBuilder;
    alias BasicTouchButtonsBuilder = org_allbinary_input_motion_button_BasicTouchButtonsBuilder.BasicTouchButtonsBuilder;
    alias BuildingScrollTouchButtonsBuilder = org_allbinary_input_motion_button_BuildingScrollTouchButtonsBuilder.BuildingScrollTouchButtonsBuilder;
    alias UpgradeDowngradeTouchButtonsBuilder = org_allbinary_input_motion_button_UpgradeDowngradeTouchButtonsBuilder.UpgradeDowngradeTouchButtonsBuilder;
    LogUtil logUtil;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_EndLevelTouchButtonsBuilder()
{
    this.logUtil = LogUtil.getInstance();
}

this()
{
    this.jfields_EndLevelTouchButtonsBuilder();
}
    static if (__traits(hasMember, org_allbinary_input_motion_button_TouchButtonsListBuilder.TouchButtonsListBuilder, "getList") && __traits(getOverloads, org_allbinary_input_motion_button_TouchButtonsListBuilder.TouchButtonsListBuilder, "getList").length > 0) alias getList = org_allbinary_input_motion_button_TouchButtonsListBuilder.TouchButtonsListBuilder.getList;
    

    override BasicArrayList getList()
    {
        try {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
            BasicArrayList list = new BasicArrayListD();
            list.addAllList(new BasicTouchButtonsBuilder().getList());
            list.addAllList(new BuildingScrollTouchButtonsBuilder().getList());
            list.addAllList(new UpgradeDowngradeTouchButtonsBuilder().getList());
            this.addList(list);
            return list;
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            return BasicArrayListUtil.getInstance().getImmutableInstance();
        }
        return null;
    }
}

