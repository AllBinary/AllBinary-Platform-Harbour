// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS CollidableVehicleBehavior INHERIT CollidableDestroyableDamageableBehavior
   VAR f_totalImpactVelocity INIT 0
   VAR f_halfImpactVelocityX INIT 0
   VAR f_halfImpactVelocityY INIT 0
   METHOD initFields_CollidableVehicleBehavior()
   METHOD jinit_CollidableVehicleBehavior_1(l_collidable)
   METHOD collide_2(l_ownerLayer, l_collidableInterfaceCompositeInterface)
   METHOD collideInterface_2(l_ownerLayer, l_collidableInterfaceCompositeInterface)
   METHOD collideVehicle_2(l_ownerLayer, l_vehiclePropertiesCompositeInterface)
   METHOD collideFriction_1(l_vehiclePropertiesCompositeInterface)
ENDCLASS

CREATE CLASS CollidableVehicleBehavior_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CollidableVehicleBehavior_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CollidableVehicleBehavior_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CollidableVehicleBehavior_jstatics
   RETURN Self

METHOD initFields_CollidableVehicleBehavior() CLASS CollidableVehicleBehavior
   CollidableVehicleBehavior_jcls()
    ::f_totalImpactVelocity := 0
   RETURN Self

    
METHOD jinit_CollidableVehicleBehavior_1(l_collidable) CLASS CollidableVehicleBehavior
        ::CollidableDestroyableDamageableBehavior:jinit_CollidableDestroyableDamag_6af937ded6( l_collidable )
        ::initFields_CollidableVehicleBehavior()
   RETURN Self

    
METHOD collide_2(l_ownerLayer, l_collidableInterfaceCompositeInterface) CLASS CollidableVehicleBehavior
   LOCAL l_collisionTypeFactory, l_collisionType, l_collidableDestroyableDamageableLayer
        l_collisionTypeFactory := CollisionTypeFactory_jcls():getInstance_0()
        l_collisionType := l_collidableInterfaceCompositeInterface:getCollidableInferface_0():getCollisionTypeWith_1( l_ownerLayer )
        IF ( JR_Eq( l_collisionType, l_collisionTypeFactory:f_PICKUP ) )
            l_collidableDestroyableDamageableLayer := (l_ownerLayer)
            l_collidableDestroyableDamageableLayer:getPickupBehavior_0():doPickupLayer_1( l_collidableInterfaceCompositeInterface )
        ELSEIF ( JR_Eq( l_collisionType, l_collisionTypeFactory:f_COLLISION ) )
            ::CollidableDestroyableDamageableBehavior:collide_2( l_ownerLayer, l_collidableInterfaceCompositeInterface )
        ELSE
            ::collideVehicle_2( l_ownerLayer, l_collidableInterfaceCompositeInterface )
        ENDIF
    RETURN NIL

    
METHOD collideInterface_2(l_ownerLayer, l_collidableInterfaceCompositeInterface) CLASS CollidableVehicleBehavior
        ForcedLogUtil_jcls():log_2( e"Don't Use Interface Version It Is Slower", Self )
    RETURN NIL

    
METHOD collideVehicle_2(l_ownerLayer, l_vehiclePropertiesCompositeInterface) CLASS CollidableVehicleBehavior
   LOCAL l_ownerVehicleLayerInterface, l_ownerVehicleProperties, l_vehicleProperties, l_impactVelocityX, l_impactVelocityY
        l_ownerVehicleLayerInterface := (l_ownerLayer)
        l_ownerVehicleProperties := l_ownerVehicleLayerInterface:getVehicleProperties_0()
        l_vehicleProperties := l_vehiclePropertiesCompositeInterface:getVehicleProperties_0()
        l_impactVelocityX := ( l_ownerVehicleProperties:getVelocityProperties_0():getVelocityXBasicDecimalP_0():getUnscaled_0() - l_vehicleProperties:getVelocityProperties_0():getVelocityXBasicDecimalP_0():getUnscaled_0() )
        l_impactVelocityY := ( l_ownerVehicleProperties:getVelocityProperties_0():getVelocityYBasicDecimalP_0():getUnscaled_0() - l_vehicleProperties:getVelocityProperties_0():getVelocityYBasicDecimalP_0():getUnscaled_0() )
        IF ( l_impactVelocityX != 0 )
            Self:f_halfImpactVelocityX := (hb_bitShift( l_impactVelocityX, - hb_bitAnd( 1, 63 ) ))
            l_ownerVehicleProperties:getVelocityProperties_0():getVelocityXBasicDecimalP_0():addlong_1( Self:f_halfImpactVelocityX )
            l_vehicleProperties:getVelocityProperties_0():getVelocityXBasicDecimalP_0():addlong_1( Self:f_halfImpactVelocityX )
        ELSE
        ENDIF
        IF ( l_impactVelocityY != 0 )
            Self:f_halfImpactVelocityY := (hb_bitShift( l_impactVelocityY, - hb_bitAnd( 1, 63 ) ))
            l_ownerVehicleProperties:getVelocityProperties_0():getVelocityYBasicDecimalP_0():addlong_1( Self:f_halfImpactVelocityY )
            l_vehicleProperties:getVelocityProperties_0():getVelocityXBasicDecimalP_0():addlong_1( Self:f_halfImpactVelocityY )
        ELSE
        ENDIF
        ::collideFriction_1( l_ownerVehicleLayerInterface )
        ::collideFriction_1( l_vehiclePropertiesCompositeInterface )
        Self:f_totalImpactVelocity := JR_I64( l_impactVelocityX + l_impactVelocityY )
    RETURN NIL

    
METHOD collideFriction_1(l_vehiclePropertiesCompositeInterface) CLASS CollidableVehicleBehavior
   LOCAL l_vehicleFrictionProperties
        l_vehicleFrictionProperties := l_vehiclePropertiesCompositeInterface:getVehicleProperties_0():getVehicleFrictionProperties_0()
        l_vehiclePropertiesCompositeInterface:getVehicleProperties_0():getVehicleFrictionProperties_0():friction_2( l_vehiclePropertiesCompositeInterface:getVehicleProperties_0():getVelocityProperties_0(), l_vehicleFrictionProperties:getCrashFrictionNominator_0() )
    RETURN NIL



