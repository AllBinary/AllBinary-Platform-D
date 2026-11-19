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
module org_allbinary_input_motion_AllMotionRecognizer;

import jall;

class AllMotionRecognizer : JObjectBase
{
    private int id;
    private static __gshared int jcell_index;
    private static ref int index() { jclinit(); return jcell_index; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_index = 0;
}
    

    this()
    {
        this.id = AllMotionRecognizer.index++;
    }
    

    void processStartMotionEvent(int x, int y, int deviceId, int modifiers)
    {
    }
    

    void processEndMotionEvent(int x, int y, int deviceId, int modifiers)
    {
    }
    

    void processDraggedMotionEvent(int x, int y, int deviceId, int modifiers)
    {
    }
    

    void processMovedMotionEvent(int x, int y, int deviceId, int modifiers)
    {
    }
    

    void processScrolledMotionEvent(int x, int y, int deviceId, int modifiers)
    {
    }
    

    int getId()
    {
        return this.id;
    }
}

