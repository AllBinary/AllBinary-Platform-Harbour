// Generated Code Do Not Modify
// package org.allbinary.game.layer.pickup
#include "hbclass.ch"

CREATE CLASS PickupLayer INHERIT MultiPlayerGameLayer
   VAR f_pickedUpLayerInterfaceFactoryInterface
   VAR f_destroyed INIT .F.
   VAR f_animationInterface
   METHOD initFields_PickupLayer()
   METHOD jifaces()
   METHOD jinit_PickupLayer_7(l_name, l_remoteInfo, l_total, l_pickedUpLayerInterfaceFactoryInterface, l_animationInterface, l_rectangle, l_viewPosition)
   METHOD init_2(l_pickedUpLayerInterfaceFactoryInterface, l_animationInterface)
   METHOD initXYZ_3(l_x, l_y, l_z)
   METHOD paint_1(l_graphics)
   METHOD paintThreed_1(l_graphics)
   METHOD getPickedUpLayerInterfaceFactoryInterface_0()
   METHOD setPickedUp_0()
   METHOD isDestroyed_0()
   METHOD setDestroyed_1(l_destroyed)
   METHOD damage_2(l_damage, l_damageType)
   METHOD getDamage_1(l_damageType)
   METHOD set_1_GL(l_gl)
   METHOD set_1_CombatProperties(a1)
   METHOD set_1_CombatUpdatePlayer(a1)
   METHOD set_1(a1)
ENDCLASS

CREATE CLASS PickupLayer_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PickupLayer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PickupLayer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PickupLayer_jstatics
   RETURN Self

METHOD initFields_PickupLayer() CLASS PickupLayer
   PickupLayer_jcls()
    ::f_pickedUpLayerInterfaceFactoryInterface := CountedPickedUpLayerInterfaceFactory_jcls():f_NULL_COUNTED_PICKUP_LAYER_FACTORY
    ::f_animationInterface := NullAnimationFactory_jcls():getFactoryInstance_0():getInstance_1( 0 )
   RETURN Self

METHOD jifaces() CLASS PickupLayer
   RETURN " PickedUpLayerInterface PickupableInterface " + ::MultiPlayerGameLayer:jifaces()

    
METHOD jinit_PickupLayer_7(l_name, l_remoteInfo, l_total, l_pickedUpLayerInterfaceFactoryInterface, l_animationInterface, l_rectangle, l_viewPosition) CLASS PickupLayer
        ::MultiPlayerGameLayer:jinit_MultiPlayerGameLayer_5( l_remoteInfo, BasicGroupFactory_jcls():getInstance_0():f_NONE_ARRAY, l_name, l_rectangle, l_viewPosition )
        ::initFields_PickupLayer()
        ::setCollidableInferface_1( CollidableAlwaysPickupNeverColli_55d02737f5_jcls():getInstance_0():createBehavior_0() )
        ::setLayerWidth_1( 10 )
        ::setLayerHeight_1( 10 )
        ::init_2( l_pickedUpLayerInterfaceFactoryInterface, l_animationInterface )
   RETURN Self

    
METHOD init_2(l_pickedUpLayerInterfaceFactoryInterface, l_animationInterface) CLASS PickupLayer
        Self:f_pickedUpLayerInterfaceFactoryInterface := l_pickedUpLayerInterfaceFactoryInterface
        Self:f_animationInterface := l_animationInterface
        ::setDestroyed_1( .F. )
    RETURN NIL

    
METHOD initXYZ_3(l_x, l_y, l_z) CLASS PickupLayer
        ::setPosition_3( l_x, l_y, l_z )
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS PickupLayer
   LOCAL l_viewPosition, l_viewX, l_viewY
        l_viewPosition := ::getViewPosition_0()
        l_viewX := l_viewPosition:getX_0()
        l_viewY := l_viewPosition:getY_0()
        Self:f_animationInterface:paintXY_3( l_graphics, l_viewX, l_viewY )
    RETURN NIL

    
METHOD paintThreed_1(l_graphics) CLASS PickupLayer
   LOCAL l_viewPosition, l_viewX, l_viewY
        l_viewPosition := ::getViewPosition_0()
        l_viewX := l_viewPosition:getX_0()
        l_viewY := l_viewPosition:getY_0()
        Self:f_animationInterface:paintThreedXYZ_4( l_graphics, l_viewX, l_viewY, 3 )
    RETURN NIL

    
METHOD getPickedUpLayerInterfaceFactoryInterface_0() CLASS PickupLayer
        RETURN Self:f_pickedUpLayerInterfaceFactoryInterface

    
METHOD setPickedUp_0() CLASS PickupLayer
        ::setDestroyed_1( .T. )
    RETURN NIL

    
METHOD isDestroyed_0() CLASS PickupLayer
        RETURN Self:f_destroyed

    
METHOD setDestroyed_1(l_destroyed) CLASS PickupLayer
        Self:f_destroyed := l_destroyed
        IF ::isDestroyed_0()
            DestroyedLayerProcessor_jcls():getInstance_0():add_1( Self )
        ENDIF
    RETURN NIL

    
METHOD damage_2(l_damage, l_damageType) CLASS PickupLayer
    RETURN NIL

    
METHOD getDamage_1(l_damageType) CLASS PickupLayer
        RETURN 0

    
METHOD set_1_GL(l_gl) CLASS PickupLayer
   LOCAL l_openGLSurfaceChangedInterface
        l_openGLSurfaceChangedInterface := Self:f_animationInterface
        l_openGLSurfaceChangedInterface:set_1( l_gl )
    RETURN NIL


METHOD set_1_CombatProperties(a1) CLASS PickupLayer
    RETURN __objSendMsg( ::MultiPlayerGameLayer, "set_1_CombatProperties", a1 )

METHOD set_1_CombatUpdatePlayer(a1) CLASS PickupLayer
    RETURN __objSendMsg( ::MultiPlayerGameLayer, "set_1_CombatUpdatePlayer", a1 )

METHOD set_1(a1) CLASS PickupLayer
    IF JR_IsA(a1, "CombatProperties")
        RETURN ::set_1_CombatProperties(a1)
    ENDIF
    IF JR_IsA(a1, "CombatUpdatePlayer")
        RETURN ::set_1_CombatUpdatePlayer(a1)
    ENDIF
    RETURN ::set_1_GL(a1)


