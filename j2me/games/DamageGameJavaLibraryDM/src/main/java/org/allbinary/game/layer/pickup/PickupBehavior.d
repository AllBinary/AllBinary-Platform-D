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
module org_allbinary_game_layer_pickup_PickupBehavior;

import jall;
static import org_allbinary_game_health_HealthInterfaceCompositeInterface;
static import org_allbinary_game_layer_CollidableCompositeLayer;
static import org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer;
static import org_allbinary_game_part_CountedLayerInterfaceFactoryPart;
static import org_allbinary_game_part_PartInterface;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_communication_log_PreLogUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_game_layer_pickup_PickupBehaviorInterface;
static import org_allbinary_game_layer_pickup_PickupProcessorInterface;
static import org_allbinary_game_layer_pickup_PickedUpLayerInterfaceFactoryInterface;
static import org_allbinary_game_layer_pickup_PickedUpLayerType;
static import org_allbinary_game_layer_pickup_PickedUpLayerTypeFactory;
static import org_allbinary_game_layer_pickup_CountedPickedUpLayerInterfaceFactoryInterface;
static import org_allbinary_game_layer_pickup_PickedUpLayerInterface;
static import org_allbinary_game_layer_pickup_CountedPickedUpLayerInterfaceFactory;

class PickupBehavior : JObjectBase, org_allbinary_game_layer_pickup_PickupBehaviorInterface.PickupBehaviorInterface
{
    alias HealthInterfaceCompositeInterface = org_allbinary_game_health_HealthInterfaceCompositeInterface.HealthInterfaceCompositeInterface;
    alias CollidableCompositeLayer = org_allbinary_game_layer_CollidableCompositeLayer.CollidableCompositeLayer;
    alias CollidableDestroyableDamageableLayer = org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer;
    alias CountedLayerInterfaceFactoryPart = org_allbinary_game_part_CountedLayerInterfaceFactoryPart.CountedLayerInterfaceFactoryPart;
    alias PartInterface = org_allbinary_game_part_PartInterface.PartInterface;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias PreLogUtil = org_allbinary_logic_communication_log_PreLogUtil.PreLogUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias PickupBehaviorInterface = org_allbinary_game_layer_pickup_PickupBehaviorInterface.PickupBehaviorInterface;
    alias PickupProcessorInterface = org_allbinary_game_layer_pickup_PickupProcessorInterface.PickupProcessorInterface;
    alias PickedUpLayerInterfaceFactoryInterface = org_allbinary_game_layer_pickup_PickedUpLayerInterfaceFactoryInterface.PickedUpLayerInterfaceFactoryInterface;
    alias PickedUpLayerType = org_allbinary_game_layer_pickup_PickedUpLayerType.PickedUpLayerType;
    alias PickedUpLayerTypeFactory = org_allbinary_game_layer_pickup_PickedUpLayerTypeFactory.PickedUpLayerTypeFactory;
    alias CountedPickedUpLayerInterfaceFactoryInterface = org_allbinary_game_layer_pickup_CountedPickedUpLayerInterfaceFactoryInterface.CountedPickedUpLayerInterfaceFactoryInterface;
    alias PickedUpLayerInterface = org_allbinary_game_layer_pickup_PickedUpLayerInterface.PickedUpLayerInterface;
    alias CountedPickedUpLayerInterfaceFactory = org_allbinary_game_layer_pickup_CountedPickedUpLayerInterfaceFactory.CountedPickedUpLayerInterfaceFactory;
    LogUtil logUtil;
    private int countedIndex;
    private CollidableCompositeLayer ownerLayerInterface;
    private static __gshared JObject jcell_NULL_PICKUP_BEHAVIOR;
    static ref JObject NULL_PICKUP_BEHAVIOR() { jclinit(); return jcell_NULL_PICKUP_BEHAVIOR; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_PICKUP_BEHAVIOR = NullUtil.getInstance().NULL_OBJECT;
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_PickupBehavior()
{
    this.logUtil = LogUtil.getInstance();
}
    

    static PickupBehavior getNullInstance()
    {
        if (PickupBehavior.NULL_PICKUP_BEHAVIOR is NullUtil.getInstance().NULL_OBJECT) {
            PickupBehavior.NULL_PICKUP_BEHAVIOR = new PickupBehavior(CollidableCompositeLayer.getNullInstance(), 0);
        }
        return jcast!(PickupBehavior)(PickupBehavior.NULL_PICKUP_BEHAVIOR);
    }
    

    this(CollidableCompositeLayer ownerLayerInterface, int countedIndex)
    {
        this.jfields_PickupBehavior();
        this.ownerLayerInterface = ownerLayerInterface;
        this.countedIndex = countedIndex;
    }
    

    void doPickup(PickupProcessorInterface pickupProcessorInterface)
    {
        try {
            HealthInterfaceCompositeInterface healthInterfaceCompositeInterface = jcast!(HealthInterfaceCompositeInterface)(this.ownerLayerInterface);
            if (healthInterfaceCompositeInterface.getHealthInterface().isAlive()) {
                pickupProcessorInterface.process(this.ownerLayerInterface);
            }
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, "doPickup", e);
        }
    }
    

    void doPickupLayer(PickedUpLayerInterface pickupLayerInterface)
    {
        try {
            PickedUpLayerInterfaceFactoryInterface pickedUpLayerInterfaceFactoryInterface = pickupLayerInterface.getPickedUpLayerInterfaceFactoryInterface();
            PickedUpLayerType pickedUpLayerType = pickedUpLayerInterfaceFactoryInterface.getPickedUpLayerType();
            PickedUpLayerTypeFactory pickedUpLayerTypeFactory = PickedUpLayerTypeFactory.getInstance();
            if (pickedUpLayerType is pickedUpLayerTypeFactory.BEAM || pickedUpLayerType is pickedUpLayerTypeFactory.MINE || pickedUpLayerType is pickedUpLayerTypeFactory.PROJECTILE || pickedUpLayerType is pickedUpLayerTypeFactory.ENHANCEMENT) {
                this.add(jcast!(CountedPickedUpLayerInterfaceFactoryInterface)(pickedUpLayerInterfaceFactoryInterface));
            } else if (pickedUpLayerInterfaceFactoryInterface.getPickedUpLayerType() is pickedUpLayerTypeFactory.PART) {
                CollidableDestroyableDamageableLayer collidableDestroyableDamageableLayer = jcast!(CollidableDestroyableDamageableLayer)(this.ownerLayerInterface);
                collidableDestroyableDamageableLayer.addPart(pickedUpLayerInterfaceFactoryInterface);
            } else if (pickedUpLayerType is pickedUpLayerTypeFactory.NONE) {
            } else {
                PickupProcessorInterface pickupProcessorInterface = jcast!(PickupProcessorInterface)(pickedUpLayerInterfaceFactoryInterface);
                this.doPickup(pickupProcessorInterface);
            }
            pickupLayerInterface.setPickedUp();
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            PreLogUtil.putOE(commonStrings.EXCEPTION, this, "doPickup", e);
        }
    }
    

    void add(CountedPickedUpLayerInterfaceFactoryInterface countedPickedUpLayerInterfaceFactoryInterface)
    {
        int partIndex = countedPickedUpLayerInterfaceFactoryInterface.getId() + this.countedIndex;
        this.addAt(countedPickedUpLayerInterfaceFactoryInterface, partIndex);
    }
    

    void addAt(CountedPickedUpLayerInterfaceFactoryInterface countedPickedUpLayerInterfaceFactoryInterface, int partIndex)
    {
        CollidableDestroyableDamageableLayer collidableDestroyableDamageableLayer = jcast!(CollidableDestroyableDamageableLayer)(this.ownerLayerInterface);
        CountedLayerInterfaceFactoryPart countedLayerInterfaceFactory = jcast!(CountedLayerInterfaceFactoryPart)(collidableDestroyableDamageableLayer.getPartInterfaceArray()[partIndex]);
        countedLayerInterfaceFactory.setTotal(countedLayerInterfaceFactory.getTotal() + countedPickedUpLayerInterfaceFactoryInterface.getTotal());
    }
    

    CountedLayerInterfaceFactoryPart getFirstAvailableCountedLayerInterfaceFactory(PickedUpLayerType[] pickedUpLayerTypeArray)
    {
        CollidableDestroyableDamageableLayer collidableDestroyableDamageableLayer = jcast!(CollidableDestroyableDamageableLayer)(this.ownerLayerInterface);
        PartInterface[] partInterfaceArray = collidableDestroyableDamageableLayer.getPartInterfaceArray();
        int size = cast(int) partInterfaceArray.length;
        CountedLayerInterfaceFactoryPart nextCountedLayerInterfaceFactory;
        CountedPickedUpLayerInterfaceFactory countedPickedUpLayerInterfaceFactory;
        for (int index = this.countedIndex; index < size; index++) {
            nextCountedLayerInterfaceFactory = jcast!(CountedLayerInterfaceFactoryPart)(collidableDestroyableDamageableLayer.getPartInterfaceArray()[index]);
            countedPickedUpLayerInterfaceFactory = nextCountedLayerInterfaceFactory.getCountedPickedUpLayerInterfaceFactory();
            for (int index2 = cast(int) pickedUpLayerTypeArray.length; --index2 >= 0; ) {
                if (countedPickedUpLayerInterfaceFactory.getPickedUpLayerType() is pickedUpLayerTypeArray[index2]) {
                    if (nextCountedLayerInterfaceFactory.getTotal() > 0) {
                        return nextCountedLayerInterfaceFactory;
                    }
                }
            }
        }
        return CountedLayerInterfaceFactoryPart.NULL_COUNTED_LAYER_INTERFACE_FACTORY;
    }
    

    CountedLayerInterfaceFactoryPart getCountedLayerInterfaceFactoryForSlot(int slotIndex)
    {
        int currentSlot = 0;
        CollidableDestroyableDamageableLayer collidableDestroyableDamageableLayer = jcast!(CollidableDestroyableDamageableLayer)(this.ownerLayerInterface);
        PartInterface[] partInterfaceArray = collidableDestroyableDamageableLayer.getPartInterfaceArray();
        int size = cast(int) partInterfaceArray.length;
        CountedLayerInterfaceFactoryPart nextCountedLayerInterfaceFactory;
        for (int index = this.countedIndex; index < size; index++) {
            nextCountedLayerInterfaceFactory = jcast!(CountedLayerInterfaceFactoryPart)(collidableDestroyableDamageableLayer.getPartInterfaceArray()[index]);
            if (nextCountedLayerInterfaceFactory.getTotal() > 0) {
                if (currentSlot == slotIndex) {
                    return nextCountedLayerInterfaceFactory;
                } else {
                    currentSlot++;
                }
            }
        }
        return CountedLayerInterfaceFactoryPart.NULL_COUNTED_LAYER_INTERFACE_FACTORY;
    }
    

    int getCountedIndex()
    {
        return this.countedIndex;
    }
}

