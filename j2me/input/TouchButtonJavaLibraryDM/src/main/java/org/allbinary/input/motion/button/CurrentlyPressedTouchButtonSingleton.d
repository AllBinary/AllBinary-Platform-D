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
module org_allbinary_input_motion_button_CurrentlyPressedTouchButtonSingleton;

import jall;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_input_motion_button_TouchButtonInput;

class CurrentlyPressedTouchButtonSingleton : JObjectBase
{
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias TouchButtonInput = org_allbinary_input_motion_button_TouchButtonInput.TouchButtonInput;
    BasicArrayList list;
    private static __gshared CurrentlyPressedTouchButtonSingleton jcell_instance;
    private static ref CurrentlyPressedTouchButtonSingleton instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new CurrentlyPressedTouchButtonSingleton();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_CurrentlyPressedTouchButtonSingleton()
{
    this.list = new BasicArrayListD();
}
    

    static CurrentlyPressedTouchButtonSingleton getInstance()
    {
        return CurrentlyPressedTouchButtonSingleton.instance;
    }
    

    this()
    {
        this.jfields_CurrentlyPressedTouchButtonSingleton();
    }
    

    int size()
    {
        return this.list.size();
    }
    

    TouchButtonInput removeAt(int index)
    {
        return jcast!(TouchButtonInput)(this.list.removeAt(index));
    }
    

    bool remove(TouchButtonInput touchButtonInput)
    {
        return this.list.remove(touchButtonInput);
    }
    

    TouchButtonInput get(int index)
    {
        return jcast!(TouchButtonInput)(this.list.objectArray[index]);
    }
    

    bool contains(TouchButtonInput touchButtonInput)
    {
        return this.list.contains(touchButtonInput);
    }
    

    void add(TouchButtonInput touchButtonInput)
    {
        this.list.add(touchButtonInput);
    }
}

