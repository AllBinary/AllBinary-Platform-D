// Generated Code Do Not Modify
module org_allbinary_business_advertisement_GameAdStateFactory;

import jall;
static import org_allbinary_game_GameAdState;
static import org_allbinary_logic_system_SoftwareInformation;
static import org_allbinary_business_advertisement_GameAdStateFactoryInterface;
static import org_allbinary_business_advertisement_AppNameLicensingAdConfiguration;
static import org_allbinary_business_advertisement_GameAdStateBase;

class GameAdStateFactory : JObjectBase, org_allbinary_business_advertisement_GameAdStateFactoryInterface.GameAdStateFactoryInterface
{
    alias GameAdState = org_allbinary_game_GameAdState.GameAdState;
    alias SoftwareInformation = org_allbinary_logic_system_SoftwareInformation.SoftwareInformation;
    alias GameAdStateFactoryInterface = org_allbinary_business_advertisement_GameAdStateFactoryInterface.GameAdStateFactoryInterface;
    alias AppNameLicensingAdConfiguration = org_allbinary_business_advertisement_AppNameLicensingAdConfiguration.AppNameLicensingAdConfiguration;
    alias GameAdStateBase = org_allbinary_business_advertisement_GameAdStateBase.GameAdStateBase;
    private GameAdState[] gameAdStateArray;
    private GameAdState gameAdState;
    private static __gshared GameAdStateFactory jcell_instance;
    private static ref GameAdStateFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GameAdStateFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GameAdStateFactory()
{
    this.gameAdStateArray = jtyped(cast(GameAdState[])[new GameAdState(new AppNameLicensingAdConfiguration())]);
    this.gameAdState = this.gameAdStateArray[0];
}

this()
{
    this.jfields_GameAdStateFactory();
}
    

    static GameAdStateFactory getInstance()
    {
        return GameAdStateFactory.instance;
    }
    

    GameAdState getCurrentInstance()
    {
        return this.gameAdState;
    }
    

    GameAdStateBase getInstanceForApp(SoftwareInformation softwareInformation)
    {
        this.gameAdState = this.gameAdStateArray[0];
        return this.gameAdStateArray[0];
    }
    

    bool isEnabled()
    {
        return false;
    }
}

