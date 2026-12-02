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
module org_allbinary_input_motion_button_TouchButtonsListBuilder;

import jall;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_input_motion_button_BaseTouchInput;

class TouchButtonsListBuilder : org_allbinary_input_motion_button_BaseTouchInput.BaseTouchInput
{
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias BaseTouchInput = org_allbinary_input_motion_button_BaseTouchInput.BaseTouchInput;
    private BasicArrayList baseTouchInputList;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_TouchButtonsListBuilder()
{
    this.baseTouchInputList = new BasicArrayListD();
}

this()
{
    this.jfields_TouchButtonsListBuilder();
}
    

    void addList(BasicArrayList list)
    {
        int size = this.baseTouchInputList.size();
        BaseTouchInput baseTouchInput;
        for (int index = 0; index < size; index++) {
            baseTouchInput = jcast!(BaseTouchInput)(this.baseTouchInputList.get(index));
            list.addAllList(baseTouchInput.getList());
        }
    }
    

    void add(BaseTouchInput baseTouchInput)
    {
        this.baseTouchInputList.add(baseTouchInput);
    }
}

