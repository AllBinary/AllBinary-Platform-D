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
module org_allbinary_game_rts_technology_HealthTechnology;

import jall;
static import org_allbinary_game_layer_RTSInterface;
static import org_allbinary_game_rts_technology_UnitTechnologySingletonFactory;

class HealthTechnology : JObjectBase, org_allbinary_game_layer_RTSInterface.RTSInterface
{
    alias RTSInterface = org_allbinary_game_layer_RTSInterface.RTSInterface;
    alias UnitTechnologySingletonFactory = org_allbinary_game_rts_technology_UnitTechnologySingletonFactory.UnitTechnologySingletonFactory;
    private int level;
    private int maxLevel;
    

    this(int maxLevel)
    {
        this.maxLevel = maxLevel;
    }
    

    bool isCompleted()
    {
        return false;
    }
    

    int getPercentComplete()
    {
        return 0;
    }
    

    int getLevel()
    {
        return this.level;
    }
    

    int getMaxLevel()
    {
        return this.maxLevel;
    }
    

    int getCost()
    {
        return 0;
    }
    

    void downgrade()
    {
    }
    

    int getDowngradeCost()
    {
        return 0;
    }
    

    bool isDowngradeable()
    {
        return false;
    }
    

    int getUpgradeCost()
    {
        return (this.getLevel() * this.getLevel()) * 1000;
    }
    

    bool isUpgradeable()
    {
        if (this.getLevel() < this.getMaxLevel()) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    void upgrade()
    {
        this.level++;
        UnitTechnologySingletonFactory unitTechnologySingletonFactory = UnitTechnologySingletonFactory.getInstance();
        unitTechnologySingletonFactory.setHealth(unitTechnologySingletonFactory.getHealth() + (this.getLevel() * 100));
    }
    

    bool isSelfUpgradeable()
    {
        return false;
    }
}

