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
module org_allbinary_business_advertisement_Advertisements;

import jall;
static import org_allbinary_game_rand_MyRandomFactory;
static import org_allbinary_logic_system_security_licensing_LockedUtil;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_business_advertisement_AdvertisementProcessorInterface;

class Advertisements : JObjectBase
{
    alias MyRandomFactory = org_allbinary_game_rand_MyRandomFactory.MyRandomFactory;
    alias LockedUtil = org_allbinary_logic_system_security_licensing_LockedUtil.LockedUtil;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias AdvertisementProcessorInterface = org_allbinary_business_advertisement_AdvertisementProcessorInterface.AdvertisementProcessorInterface;
    private BasicArrayList bannerList;
    private BasicArrayList pageList;
    private MyRandomFactory myRandomFactory;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_Advertisements()
{
    this.bannerList = new BasicArrayListD();
    this.pageList = new BasicArrayListD();
    this.myRandomFactory = MyRandomFactory.getInstance();
}

this()
{
    this.jfields_Advertisements();
}
    

    void addPage(AdvertisementProcessorInterface advertisementProcessorInterface)
    {
        if (!this.pageList.contains(advertisementProcessorInterface)) {
            this.pageList.add(advertisementProcessorInterface);
        }
    }
    

    void startRandomPage()
    {
        int size = this.pageList.size();
        if (size > 0) {
            int random = this.myRandomFactory.getAbsoluteNextInt(size);
            AdvertisementProcessorInterface advertisementProcessorInterface = jcast!(AdvertisementProcessorInterface)(this.pageList.objectArray[random]);
            advertisementProcessorInterface.start();
        }
    }
    

    void processRandomPage()
    {
        if (LockedUtil.getInstance().isLocked()) {
            int size = this.pageList.size();
            if (size > 0) {
                int random = this.myRandomFactory.getAbsoluteNextInt(size);
                AdvertisementProcessorInterface advertisementProcessorInterface = jcast!(AdvertisementProcessorInterface)(this.pageList.objectArray[random]);
                advertisementProcessorInterface.process();
            }
        }
    }
    

    void stopAllPage()
    {
        for (int index = this.pageList.size(); --index >= 0; ) {
            AdvertisementProcessorInterface advertisementProcessorInterface = jcast!(AdvertisementProcessorInterface)(this.pageList.objectArray[index]);
            advertisementProcessorInterface.stop();
        }
    }
    

    void addBanner(AdvertisementProcessorInterface advertisementProcessorInterface)
    {
        if (!this.bannerList.contains(advertisementProcessorInterface)) {
            this.bannerList.add(advertisementProcessorInterface);
        }
    }
    

    void startAll()
    {
        for (int index = this.bannerList.size(); --index >= 0; ) {
            AdvertisementProcessorInterface advertisementProcessorInterface = jcast!(AdvertisementProcessorInterface)(this.bannerList.objectArray[index]);
            advertisementProcessorInterface.start();
        }
    }
    

    void stopAllBanner()
    {
        for (int index = this.bannerList.size(); --index >= 0; ) {
            AdvertisementProcessorInterface advertisementProcessorInterface = jcast!(AdvertisementProcessorInterface)(this.bannerList.objectArray[index]);
            advertisementProcessorInterface.stop();
        }
    }
    

    AdvertisementProcessorInterface getBanner(int index)
    {
        AdvertisementProcessorInterface advertisementProcessorInterface = jcast!(AdvertisementProcessorInterface)(this.bannerList.objectArray[index]);
        return advertisementProcessorInterface;
    }
    

    void stopAll()
    {
        this.stopAllBanner();
        this.stopAllPage();
    }
}

