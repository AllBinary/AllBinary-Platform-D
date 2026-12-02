/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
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
module org_allbinary_game_layer_capital_Capital;

import jall;

class Capital : JObjectBase
{
    private int value;
    

    this()
    {
    }
    

    int getTotalMoney()
    {
        return this.value;
    }
    

    void removeMoney(int points)
    {
        this.value -= points;
    }
    

    void addMoney(int points)
    {
        this.value += points;
    }
}

