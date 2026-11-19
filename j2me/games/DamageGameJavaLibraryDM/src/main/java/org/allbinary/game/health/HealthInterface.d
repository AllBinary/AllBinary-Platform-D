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
module org_allbinary_game_health_HealthInterface;

import jall;
static import org_allbinary_game_health_HealthListenerInterface;

interface HealthInterface : JObject
{
    alias HealthListenerInterface = org_allbinary_game_health_HealthListenerInterface.HealthListenerInterface;
    bool isAlive();
    void damage(int ahealth);
    void heal(int ahealth);
    void healMax();
    int getMaxHealth();
    void setMaxHealth(int maxHealth);
    int getHealth();
    void addListener(HealthListenerInterface healthListenerInterface);
}

