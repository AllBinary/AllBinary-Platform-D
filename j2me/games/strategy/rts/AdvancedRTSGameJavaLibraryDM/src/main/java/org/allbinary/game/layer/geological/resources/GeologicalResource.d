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
module org_allbinary_game_layer_geological_resources_GeologicalResource;

import jall;

class GeologicalResource : JObjectBase
{
    private int total;
    private int initTotal;
    

    this(int initTotal)
    {
        this.initTotal = initTotal;
        this.init_();
    }
    

    void init_()
    {
        this.setTotal(this.initTotal);
    }
    

    void add(int value)
    {
        int max = Integer.MAX_VALUE;
        if (this.getTotal() + value > max) {
            this.setTotal(max);
        } else {
            this.setTotal(this.getTotal() + value);
        }
    }
    

    void remove(int value)
    {
        if (this.getTotal() - value < 0) {
            this.setTotal(0);
        } else {
            this.setTotal(this.getTotal() - value);
        }
    }
    

    int getTotal()
    {
        return this.total;
    }
    

    void setTotal(int total)
    {
        this.total = total;
    }
}

