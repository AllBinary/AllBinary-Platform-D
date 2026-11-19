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
module org_allbinary_business_advertisement_GameAdStateFactoryInterface;

import jall;
static import org_allbinary_logic_system_SoftwareInformation;
static import org_allbinary_business_advertisement_GameAdStateBase;

interface GameAdStateFactoryInterface : JObject
{
    alias SoftwareInformation = org_allbinary_logic_system_SoftwareInformation.SoftwareInformation;
    alias GameAdStateBase = org_allbinary_business_advertisement_GameAdStateBase.GameAdStateBase;
    GameAdStateBase getInstanceForApp(SoftwareInformation softwareInformation);
}

