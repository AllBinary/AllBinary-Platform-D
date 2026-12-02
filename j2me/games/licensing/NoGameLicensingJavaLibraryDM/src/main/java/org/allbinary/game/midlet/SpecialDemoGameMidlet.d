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
module org_allbinary_game_midlet_SpecialDemoGameMidlet;

import jall;
static import org_allbinary_logic_system_security_licensing_ClientInformationFactory;
static import org_allbinary_logic_system_security_licensing_LicenseServerInitFileUtil;
static import org_allbinary_game_midlet_DemoGameMidlet;
static import org_allbinary_game_midlet_LicenseLoadingType;
static import org_allbinary_game_midlet_LicensedDemoSetupFactory;
static import org_allbinary_game_midlet_LicenseCheckRunnableFactory;

class SpecialDemoGameMidlet : org_allbinary_game_midlet_DemoGameMidlet.DemoGameMidlet
{
    alias ClientInformationFactory = org_allbinary_logic_system_security_licensing_ClientInformationFactory.ClientInformationFactory;
    alias LicenseServerInitFileUtil = org_allbinary_logic_system_security_licensing_LicenseServerInitFileUtil.LicenseServerInitFileUtil;
    alias DemoGameMidlet = org_allbinary_game_midlet_DemoGameMidlet.DemoGameMidlet;
    alias LicenseLoadingType = org_allbinary_game_midlet_LicenseLoadingType.LicenseLoadingType;
    alias LicensedDemoSetupFactory = org_allbinary_game_midlet_LicensedDemoSetupFactory.LicensedDemoSetupFactory;
    alias LicenseCheckRunnableFactory = org_allbinary_game_midlet_LicenseCheckRunnableFactory.LicenseCheckRunnableFactory;
    static if (__traits(hasMember, org_allbinary_game_midlet_DemoGameMidlet.DemoGameMidlet, "preInit") && __traits(getOverloads, org_allbinary_game_midlet_DemoGameMidlet.DemoGameMidlet, "preInit").length > 0) alias preInit = org_allbinary_game_midlet_DemoGameMidlet.DemoGameMidlet.preInit;
    

    this(ClientInformationFactory clientInformationFactory, LicenseLoadingType licenseLoadingType, LicensedDemoSetupFactory demoSetupFactory, LicenseCheckRunnableFactory licenseCheckRunnableFactory)
    {
        super(clientInformationFactory);
    }
    

    void initView()
    {
    }
    

    override void preInit()
    {
        new LicenseServerInitFileUtil().init_();
    }
}

