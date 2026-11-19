/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
module org_allbinary_thread_NullPriorityRunnable;

import jall;
static import org_allbinary_thread_PriorityRunnable;

class NullPriorityRunnable : JObjectBase, org_allbinary_thread_PriorityRunnable.PriorityRunnable
{
    alias PriorityRunnable = org_allbinary_thread_PriorityRunnable.PriorityRunnable;
    

    int getPriority()
    {
        return 0;
    }
    

    bool isDone()
    {
        return true;
    }
    

    void reset()
    {
    }
    

    void run()
    {
    }
}

