// Generated Code Do Not Modify
// package org.allbinary.game.layer.pickup
#include "hbclass.ch"

CREATE CLASS PickupBehavior INHERIT JObject
   VAR f_logUtil
   VAR f_countedIndex INIT 0
   VAR f_ownerLayerInterface
   METHOD initFields_PickupBehavior()
   METHOD jifaces()
   METHOD jinit_PickupBehavior_2(l_ownerLayerInterface, l_countedIndex)
   METHOD doPickup_1(l_pickupProcessorInterface)
   METHOD doPickupLayer_1(l_pickupLayerInterface)
   METHOD add_1(l_countedPickedUpLayerInterfaceF_df843a62e8)
   METHOD addAt_2(l_countedPickedUpLayerInterfaceF_df843a62e8, l_partIndex)
   METHOD getFirstAvailableCountedLayerInt_bb47fe32b0(l_pickedUpLayerTypeArray)
   METHOD getCountedLayerInterfaceFactoryForSlot_1(l_slotIndex)
   METHOD getCountedIndex_0()
ENDCLASS

CREATE CLASS PickupBehavior_jstatics
   VAR f_NULL_PICKUP_BEHAVIOR
   METHOD jclinit()
   METHOD getNullInstance_0()
ENDCLASS

FUNCTION PickupBehavior_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PickupBehavior_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PickupBehavior_jstatics
    ::f_NULL_PICKUP_BEHAVIOR := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD initFields_PickupBehavior() CLASS PickupBehavior
   PickupBehavior_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS PickupBehavior
   RETURN " PickupBehaviorInterface " + ::JObject:jifaces()

    
METHOD getNullInstance_0() CLASS PickupBehavior_jstatics
        IF ( JR_Eq( PickupBehavior_jcls():f_NULL_PICKUP_BEHAVIOR, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            PickupBehavior_jcls():f_NULL_PICKUP_BEHAVIOR := PickupBehavior():jinit_PickupBehavior_2( CollidableCompositeLayer_jcls():getNullInstance_0(), 0 )
        ENDIF
        RETURN PickupBehavior_jcls():f_NULL_PICKUP_BEHAVIOR

    
METHOD jinit_PickupBehavior_2(l_ownerLayerInterface, l_countedIndex) CLASS PickupBehavior
   ::JObject:jinit_JObject_0()
   ::initFields_PickupBehavior()
        Self:f_ownerLayerInterface := l_ownerLayerInterface
        Self:f_countedIndex := l_countedIndex
   RETURN Self

    
METHOD doPickup_1(l_pickupProcessorInterface) CLASS PickupBehavior
   LOCAL l_healthInterfaceCompositeInterface, jvcN72898, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_healthInterfaceCompositeInterface := Self:f_ownerLayerInterface
            IF l_healthInterfaceCompositeInterface:getHealthInterface_0():isAlive_0()
                l_pickupProcessorInterface:process_1( Self:f_ownerLayerInterface )
            ENDIF
        RECOVER USING jvcN72898
            IF ValType( jvcN72898 ) != "C"
                jvcN72898 := JR_Caught( jvcN72898 )
                IF JR_InstanceOf( jvcN72898, "Exception" )
                l_e := jvcN72898
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, e"doPickup", l_e )
                ELSE
                    Break( jvcN72898 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD doPickupLayer_1(l_pickupLayerInterface) CLASS PickupBehavior
   LOCAL l_pickedUpLayerInterfaceFactoryInterface, l_pickedUpLayerType, l_pickedUpLayerTypeFactory, l_collidableDestroyableDamageableLayer, l_pickupProcessorInterface, jvcN73249, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_pickedUpLayerInterfaceFactoryInterface := l_pickupLayerInterface:getPickedUpLayerInterfaceFactoryInterface_0()
            l_pickedUpLayerType := l_pickedUpLayerInterfaceFactoryInterface:getPickedUpLayerType_0()
            l_pickedUpLayerTypeFactory := PickedUpLayerTypeFactory_jcls():getInstance_0()
            IF ( ( ( ( JR_Eq( l_pickedUpLayerType, l_pickedUpLayerTypeFactory:f_BEAM ) ) .OR. ( JR_Eq( l_pickedUpLayerType, l_pickedUpLayerTypeFactory:f_MINE ) ) ) .OR. ( JR_Eq( l_pickedUpLayerType, l_pickedUpLayerTypeFactory:f_PROJECTILE ) ) ) .OR. ( JR_Eq( l_pickedUpLayerType, l_pickedUpLayerTypeFactory:f_ENHANCEMENT ) ) )
                ::add_1( l_pickedUpLayerInterfaceFactoryInterface )
            ELSEIF ( JR_Eq( l_pickedUpLayerInterfaceFactoryInterface:getPickedUpLayerType_0(), l_pickedUpLayerTypeFactory:f_PART ) )
                l_collidableDestroyableDamageableLayer := Self:f_ownerLayerInterface
                l_collidableDestroyableDamageableLayer:addPart_1( l_pickedUpLayerInterfaceFactoryInterface )
            ELSEIF ( JR_Eq( l_pickedUpLayerType, l_pickedUpLayerTypeFactory:f_NONE ) )
            ELSE
                l_pickupProcessorInterface := l_pickedUpLayerInterfaceFactoryInterface
                ::doPickup_1( l_pickupProcessorInterface )
            ENDIF
            l_pickupLayerInterface:setPickedUp_0()
        RECOVER USING jvcN73249
            IF ValType( jvcN73249 ) != "C"
                jvcN73249 := JR_Caught( jvcN73249 )
                IF JR_InstanceOf( jvcN73249, "Exception" )
                l_e := jvcN73249
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            PreLogUtil_jcls():putOE_4( l_commonStrings:f_EXCEPTION, Self, e"doPickup", l_e )
                ELSE
                    Break( jvcN73249 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD add_1(l_countedPickedUpLayerInterfaceF_df843a62e8) CLASS PickupBehavior
   LOCAL l_partIndex
        l_partIndex := JR_I32( l_countedPickedUpLayerInterfaceF_df843a62e8:getId_0() + Self:f_countedIndex )
        ::addAt_2( l_countedPickedUpLayerInterfaceF_df843a62e8, l_partIndex )
    RETURN NIL

    
METHOD addAt_2(l_countedPickedUpLayerInterfaceF_df843a62e8, l_partIndex) CLASS PickupBehavior
   LOCAL l_collidableDestroyableDamageableLayer, l_countedLayerInterfaceFactory
        l_collidableDestroyableDamageableLayer := Self:f_ownerLayerInterface
        l_countedLayerInterfaceFactory := l_collidableDestroyableDamageableLayer:getPartInterfaceArray_0()[ l_partIndex + 1 ]
        l_countedLayerInterfaceFactory:setTotal_1( JR_I32( l_countedLayerInterfaceFactory:getTotal_0() + l_countedPickedUpLayerInterfaceF_df843a62e8:getTotal_0() ) )
    RETURN NIL

    
METHOD getFirstAvailableCountedLayerInt_bb47fe32b0(l_pickedUpLayerTypeArray) CLASS PickupBehavior
   LOCAL l_collidableDestroyableDamageableLayer, l_partInterfaceArray, l_size, l_nextCountedLayerInterfaceFactory, l_countedPickedUpLayerInterfaceFactory, l_index, jvforN74687, l_index2
        l_collidableDestroyableDamageableLayer := Self:f_ownerLayerInterface
        l_partInterfaceArray := l_collidableDestroyableDamageableLayer:getPartInterfaceArray_0()
        l_size := Len( l_partInterfaceArray )
        l_nextCountedLayerInterfaceFactory := NIL
        l_countedPickedUpLayerInterfaceFactory := NIL
        l_index := Self:f_countedIndex
        jvforN74687 := .T.
        DO WHILE IIF( jvforN74687, ( jvforN74687 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_nextCountedLayerInterfaceFactory := l_collidableDestroyableDamageableLayer:getPartInterfaceArray_0()[ l_index + 1 ]
            l_countedPickedUpLayerInterfaceFactory := l_nextCountedLayerInterfaceFactory:getCountedPickedUpLayerInterfaceFactory_0()
            l_index2 := Len( l_pickedUpLayerTypeArray )
            DO WHILE ( ( ( --l_index2 ) >= 0 ) )
                IF ( JR_Eq( l_countedPickedUpLayerInterfaceFactory:getPickedUpLayerType_0(), l_pickedUpLayerTypeArray[ l_index2 + 1 ] ) )
                    IF ( l_nextCountedLayerInterfaceFactory:getTotal_0() > 0 )
                        RETURN l_nextCountedLayerInterfaceFactory
                    ENDIF
                ENDIF
            ENDDO
        ENDDO
        RETURN CountedLayerInterfaceFactoryPart_jcls():f_NULL_COUNTED_LAYER_INTERFACE_FACTORY

    
METHOD getCountedLayerInterfaceFactoryForSlot_1(l_slotIndex) CLASS PickupBehavior
   LOCAL l_currentSlot, l_collidableDestroyableDamageableLayer, l_partInterfaceArray, l_size, l_nextCountedLayerInterfaceFactory, l_index, jvforN75321
        l_currentSlot := 0
        l_collidableDestroyableDamageableLayer := Self:f_ownerLayerInterface
        l_partInterfaceArray := l_collidableDestroyableDamageableLayer:getPartInterfaceArray_0()
        l_size := Len( l_partInterfaceArray )
        l_nextCountedLayerInterfaceFactory := NIL
        l_index := Self:f_countedIndex
        jvforN75321 := .T.
        DO WHILE IIF( jvforN75321, ( jvforN75321 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_nextCountedLayerInterfaceFactory := l_collidableDestroyableDamageableLayer:getPartInterfaceArray_0()[ l_index + 1 ]
            IF ( l_nextCountedLayerInterfaceFactory:getTotal_0() > 0 )
                IF ( l_currentSlot == l_slotIndex )
                    RETURN l_nextCountedLayerInterfaceFactory
                ELSE
                    l_currentSlot++
                ENDIF
            ENDIF
        ENDDO
        RETURN CountedLayerInterfaceFactoryPart_jcls():f_NULL_COUNTED_LAYER_INTERFACE_FACTORY

    
METHOD getCountedIndex_0() CLASS PickupBehavior
        RETURN Self:f_countedIndex



