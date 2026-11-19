/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
module org_allbinary_thread_ABRunnable;

import jall;
static import org_allbinary_thread_RunnableInterface;

class ABRunnable : JObjectBase, org_allbinary_thread_RunnableInterface.RunnableInterface
{
    alias RunnableInterface = org_allbinary_thread_RunnableInterface.RunnableInterface;
    private bool running = false;
    

    void setThread(Thread thread)
    {
    }
    

    bool isRunning()
    {
        return this.running;
    }
    

    void setRunning(bool running)
    {
        this.running = running;
    }
    

    void run()
    {
    }
    

    int getType()
    {
        return -1;
    }
}

