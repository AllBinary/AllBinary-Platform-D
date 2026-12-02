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
module org_allbinary_input_motion_button_UpgradeDowngradeTouchButtonsBuilder;

import jall;
static import org_allbinary_game_input_resource_TouchButtonDowngradeResource;
static import org_allbinary_game_input_resource_TouchButtonUpgradeResource;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_util_BasicArrayListUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_graphics_CellPositionFactory;
static import org_allbinary_input_motion_button_BaseTouchInput;
static import org_allbinary_input_motion_button_TouchButtonLocationHelper;
static import org_allbinary_input_motion_button_BasicTouchButtonCellPositionFactory;
static import org_allbinary_input_motion_button_CommonButtons;
static import org_allbinary_input_motion_button_TouchButton;
static import org_allbinary_input_motion_button_BasicTouchInputFactory;

class UpgradeDowngradeTouchButtonsBuilder : org_allbinary_input_motion_button_BaseTouchInput.BaseTouchInput
{
    alias TouchButtonDowngradeResource = org_allbinary_game_input_resource_TouchButtonDowngradeResource.TouchButtonDowngradeResource;
    alias TouchButtonUpgradeResource = org_allbinary_game_input_resource_TouchButtonUpgradeResource.TouchButtonUpgradeResource;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias BasicArrayListUtil = org_allbinary_util_BasicArrayListUtil.BasicArrayListUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias CellPositionFactory = org_allbinary_graphics_CellPositionFactory.CellPositionFactory;
    alias BaseTouchInput = org_allbinary_input_motion_button_BaseTouchInput.BaseTouchInput;
    alias TouchButtonLocationHelper = org_allbinary_input_motion_button_TouchButtonLocationHelper.TouchButtonLocationHelper;
    alias BasicTouchButtonCellPositionFactory = org_allbinary_input_motion_button_BasicTouchButtonCellPositionFactory.BasicTouchButtonCellPositionFactory;
    alias CommonButtons = org_allbinary_input_motion_button_CommonButtons.CommonButtons;
    alias TouchButton = org_allbinary_input_motion_button_TouchButton.TouchButton;
    alias BasicTouchInputFactory = org_allbinary_input_motion_button_BasicTouchInputFactory.BasicTouchInputFactory;
    LogUtil logUtil;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_UpgradeDowngradeTouchButtonsBuilder()
{
    this.logUtil = LogUtil.getInstance();
}

this()
{
    this.jfields_UpgradeDowngradeTouchButtonsBuilder();
}
    static if (__traits(hasMember, org_allbinary_input_motion_button_BaseTouchInput.BaseTouchInput, "getList") && __traits(getOverloads, org_allbinary_input_motion_button_BaseTouchInput.BaseTouchInput, "getList").length > 0) alias getList = org_allbinary_input_motion_button_BaseTouchInput.BaseTouchInput.getList;
    

    override BasicArrayList getList()
    {
        try {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
            BasicArrayList list = new BasicArrayListD();
            TouchButtonLocationHelper touchButtonLocationHelper = new TouchButtonLocationHelper();
            CellPositionFactory cellPositionFactory = CellPositionFactory.getInstance();
            BasicTouchButtonCellPositionFactory basicTouchButtonCellPositionFactory = new BasicTouchButtonCellPositionFactory();
            if (basicTouchButtonCellPositionFactory.SECOND_FROM_TOP_LEFT !is cellPositionFactory.NONE && basicTouchButtonCellPositionFactory.SECOND_FROM_TOP_RIGHT !is cellPositionFactory.NONE) {
                CommonButtons commonButtons = CommonButtons.getInstance();
                TouchButton UP = TouchButton.createButton(BasicTouchInputFactory.getInstance().SPECIAL_BUTTON_TWO, TouchButtonUpgradeResource.getInstance(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.SECOND_FROM_TOP_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf());
                TouchButton DOWN = TouchButton.createButton(BasicTouchInputFactory.getInstance().SPECIAL_BUTTON_ONE, TouchButtonDowngradeResource.getInstance(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.SECOND_FROM_TOP_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf());
                list.add(UP);
                list.add(DOWN);
            }
            return list;
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            return BasicArrayListUtil.getInstance().getImmutableInstance();
        }
        return null;
    }
}

