// Generated Code Do Not Modify
// package org.allbinary.game.layer.weapon
#include "hbclass.ch"

CREATE CLASS WeaponLayer INHERIT MultiPlayerGameLayer
   VAR f_animationInterface
   VAR f_initAnimationInterface
   VAR f_destroyedAnimationInterface
   VAR f_sourceLayerInterface
   VAR f_totalDamage INIT 0
   VAR f_initDamage INIT 0
   VAR f_destroyed INIT .F.
   VAR f_scoreableInterface
   VAR f_movement
   VAR f_weaponProperties
   VAR f_multiPlayerType INIT 0
   VAR f_collidableWeaponBehavior
   METHOD initFields_WeaponLayer()
   METHOD jifaces()
   METHOD jinit_WeaponLayer_8(l_name, l_remoteInfo, l_multiPlayerType, l_movement, l_animationInterface, l_destroyedAnimationInterface, l_rectangle, l_viewPosition)
   METHOD setCollidableInferface_1(l_collidableInferface)
   METHOD initXYZ_3(l_x, l_y, l_z)
   METHOD init_5(l_sourceLayerInterface, l_angle, l_otherAngle, l_weaponProperties, l_scoreable)
   METHOD setGroupInterfaces_0()
   METHOD processTick_1(l_allBinaryLayerManager)
   METHOD isDestroyed_0()
   METHOD damage_2(l_damage, l_damageType)
   METHOD givePoints_1(l_total)
   METHOD isExhausted_0()
   METHOD getDamage_1(l_damageType)
   METHOD setDestroyed_1(l_destroyed)
   METHOD getInitDamage_0()
   METHOD setAnimationInterface_1(l_animationInterface)
   METHOD getAnimationInterface_0()
   METHOD getInitAnimationInterfaceP_0()
   METHOD setInitAnimationInterfaceP_1(l_initAnimationInterface)
   METHOD getDestroyedAnimationInterface_0()
   METHOD getOwnerLayerInterface_0()
   METHOD setOwnerLayerInterface_1(l_sourceLayerInterface)
   METHOD paint_1(l_graphics)
   METHOD paintThreed_1(l_graphics)
   METHOD getMovement_0()
   METHOD setMovement_1(l_movement)
   METHOD getType_0()
   METHOD getMultiPlayerType_0()
   METHOD setWeaponPropertiesP_1(l_weaponProperties)
   METHOD getWeaponPropertiesP_0()
   METHOD implmentsTickableInterface_0()
   METHOD set_1_GL(l_gl)
   METHOD set_1_CombatProperties(a1)
   METHOD set_1_CombatUpdatePlayer(a1)
   METHOD set_1(a1)
ENDCLASS

CREATE CLASS WeaponLayer_jstatics
   METHOD jclinit()
   METHOD getStaticType_0()
ENDCLASS

FUNCTION WeaponLayer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WeaponLayer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WeaponLayer_jstatics
   RETURN Self

METHOD initFields_WeaponLayer() CLASS WeaponLayer
   WeaponLayer_jcls()
    ::f_animationInterface := NullAnimationFactory_jcls():getFactoryInstance_0():getInstance_1( 0 )
    ::f_sourceLayerInterface := AllBinaryLayer_jcls():f_NULL_ALLBINARY_LAYER
    ::f_destroyed := .T.
    ::f_scoreableInterface := NoScoreable_jcls():getInstance_0()
    ::f_weaponProperties := WeaponProperties_jcls():f_NULL_WEAPON_PROPERTIES
    ::f_collidableWeaponBehavior := CollidableWeaponBehavior_jcls():getNullInstance_0()
   RETURN Self

METHOD jifaces() CLASS WeaponLayer
   RETURN " TickableInterface " + ::MultiPlayerGameLayer:jifaces()

    
METHOD jinit_WeaponLayer_8(l_name, l_remoteInfo, l_multiPlayerType, l_movement, l_animationInterface, l_destroyedAnimationInterface, l_rectangle, l_viewPosition) CLASS WeaponLayer
        ::MultiPlayerGameLayer:jinit_MultiPlayerGameLayer_5( l_remoteInfo, BasicGroupFactory_jcls():getInstance_0():f_NONE_ARRAY, l_name, l_rectangle, l_viewPosition )
        ::initFields_WeaponLayer()
        Self:f_initAnimationInterface := l_animationInterface
        ::setAnimationInterface_1( l_animationInterface )
        Self:f_destroyedAnimationInterface := l_destroyedAnimationInterface
        Self:f_movement := l_movement
        Self:f_multiPlayerType := l_multiPlayerType
   RETURN Self

    
METHOD setCollidableInferface_1(l_collidableInferface) CLASS WeaponLayer
        ::MultiPlayerGameLayer:setCollidableInferface_1( l_collidableInferface )
        Self:f_collidableWeaponBehavior := ::getCollidableInferface_0()
    RETURN NIL

    
METHOD initXYZ_3(l_x, l_y, l_z) CLASS WeaponLayer
        Self:f_x := l_x
        Self:f_y := l_y
        Self:f_z := l_z
    RETURN NIL

    
METHOD init_5(l_sourceLayerInterface, l_angle, l_otherAngle, l_weaponProperties, l_scoreable) CLASS WeaponLayer
        ::setWeaponPropertiesP_1( l_weaponProperties )
        ::setReadyForExplosion_1( .F. )
        ::setAnimationInterface_1( ::getInitAnimationInterfaceP_0() )
        ::setOwnerLayerInterface_1( l_sourceLayerInterface )
        Self:f_collidableWeaponBehavior:init_1( l_sourceLayerInterface )
        ::setGroupInterfaces_0()
        IF ( l_scoreable != NIL )
            Self:f_scoreableInterface := l_scoreable
        ENDIF
        Self:f_totalDamage := 0
        Self:f_initDamage := l_weaponProperties:getDamage_0()
        ::setDestroyed_1( .F. )
        Self:f_movement:init_3( l_weaponProperties:getSpeed_0(), l_angle, l_otherAngle )
    RETURN NIL

    
METHOD setGroupInterfaces_0() CLASS WeaponLayer
   LOCAL l_basicGroupFactory
        l_basicGroupFactory := BasicGroupFactory_jcls():getInstance_0()
        IF ( JR_Eq( Self:f_sourceLayerInterface:getGroupInterface_0()[ 1 ], l_basicGroupFactory:f_ENEMY ) )
            ::setGroupInterface_1( l_basicGroupFactory:f_ENEMY_ARRAY )
        ELSE
            ::setGroupInterface_1( Self:f_sourceLayerInterface:getGroupInterface_0() )
        ENDIF
    RETURN NIL

    
METHOD processTick_1(l_allBinaryLayerManager) CLASS WeaponLayer
   LOCAL l_indexedAnimationInterface, l_currentFrame, l_collidableWeaponBehavior
        IF ( ::isExhausted_0() .AND. ( ! ::isDestroyed_0() ) )
            IF ::isReadyForExplosion_0()
                l_indexedAnimationInterface := ::getAnimationInterface_0()
                l_currentFrame := l_indexedAnimationInterface:getFrame_0()
                IF ( l_currentFrame < JR_I32( l_indexedAnimationInterface:getAnimationSize_0() - 1 ) )
                    l_indexedAnimationInterface:nextFrame_0()
                ELSE
                    ::setDestroyed_1( .T. )
                ENDIF
            ELSE
                l_collidableWeaponBehavior := ::getCollidableInferface_0()
                IF l_collidableWeaponBehavior:isCollided_0()
                    ::setAnimationInterface_1( Self:f_destroyedAnimationInterface )
                    ::getMovement_0():stop_0()
                    ::setReadyForExplosion_1( .T. )
                ELSE
                    ::setDestroyed_1( .T. )
                ENDIF
            ENDIF
        ENDIF
        Self:f_movement:process_1( Self )
        Self:f_totalDamage := JR_I32( Self:f_totalDamage + Self:f_weaponProperties:getDissipation_0() )
    RETURN NIL

    
METHOD isDestroyed_0() CLASS WeaponLayer
        RETURN Self:f_destroyed

    
METHOD damage_2(l_damage, l_damageType) CLASS WeaponLayer
        Self:f_totalDamage := JR_I32( Self:f_totalDamage + JR_I32( l_damage * l_damage ) )
    RETURN NIL

    
METHOD givePoints_1(l_total) CLASS WeaponLayer
        Self:f_scoreableInterface:addPoints_1( JR_I32( GameConfigurationUtil_jcls():getInstance_0():getCompetitionValue_0() * l_total ) )
    RETURN NIL

    
METHOD isExhausted_0() CLASS WeaponLayer
        IF ( ( Self:f_totalDamage > ::getInitDamage_0() ) .OR. ( Self:f_totalDamage < 0 ) )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD getDamage_1(l_damageType) CLASS WeaponLayer
   LOCAL l_total
        IF ( ! ::isExhausted_0() )
            l_total := JR_I32( ::getInitDamage_0() - Self:f_totalDamage )
            ::givePoints_1( l_total )
            RETURN l_total
        ENDIF
        RETURN 0

    
METHOD setDestroyed_1(l_destroyed) CLASS WeaponLayer
        Self:f_destroyed := l_destroyed
        IF ::isDestroyed_0()
            Self:f_scoreableInterface := NoScoreable_jcls():getInstance_0()
            DestroyedLayerProcessor_jcls():getInstance_0():add_1( Self )
        ENDIF
    RETURN NIL

    
METHOD getInitDamage_0() CLASS WeaponLayer
        RETURN Self:f_initDamage

    
METHOD setAnimationInterface_1(l_animationInterface) CLASS WeaponLayer
        Self:f_animationInterface := l_animationInterface
    RETURN NIL

    
METHOD getAnimationInterface_0() CLASS WeaponLayer
        RETURN Self:f_animationInterface

    
METHOD getInitAnimationInterfaceP_0() CLASS WeaponLayer
        RETURN Self:f_initAnimationInterface

    
METHOD setInitAnimationInterfaceP_1(l_initAnimationInterface) CLASS WeaponLayer
        Self:f_initAnimationInterface := l_initAnimationInterface
    RETURN NIL

    
METHOD getDestroyedAnimationInterface_0() CLASS WeaponLayer
        RETURN Self:f_destroyedAnimationInterface

    
METHOD getOwnerLayerInterface_0() CLASS WeaponLayer
        RETURN Self:f_sourceLayerInterface

    
METHOD setOwnerLayerInterface_1(l_sourceLayerInterface) CLASS WeaponLayer
        Self:f_sourceLayerInterface := l_sourceLayerInterface
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS WeaponLayer
   LOCAL l_viewPosition
        l_viewPosition := ::getViewPosition_0()
        Self:f_animationInterface:paintXY_3( l_graphics, JR_I32( l_viewPosition:getX_0() - ::getHalfWidth_0() ), JR_I32( l_viewPosition:getY_0() - ::getHalfHeight_0() ) )
    RETURN NIL

    
METHOD paintThreed_1(l_graphics) CLASS WeaponLayer
   LOCAL l_viewPosition
        l_viewPosition := ::getViewPosition_0()
        Self:f_animationInterface:paintThreedXYZ_4( l_graphics, JR_I32( l_viewPosition:getX_0() - ::getHalfWidth_0() ), JR_I32( l_viewPosition:getY_0() - ::getHalfHeight_0() ), JR_I32( l_viewPosition:getZ_0() - ::getHalfDepth_0() ) )
    RETURN NIL

    
METHOD getMovement_0() CLASS WeaponLayer
        RETURN Self:f_movement

    
METHOD setMovement_1(l_movement) CLASS WeaponLayer
        Self:f_movement := l_movement
    RETURN NIL

    
METHOD getType_0() CLASS WeaponLayer
        RETURN WeaponLayer_jcls():getStaticType_0()

    
METHOD getStaticType_0() CLASS WeaponLayer_jstatics
        RETURN 0

    
METHOD getMultiPlayerType_0() CLASS WeaponLayer
        RETURN Self:f_multiPlayerType

    
METHOD setWeaponPropertiesP_1(l_weaponProperties) CLASS WeaponLayer
        Self:f_weaponProperties := l_weaponProperties
    RETURN NIL

    
METHOD getWeaponPropertiesP_0() CLASS WeaponLayer
        RETURN Self:f_weaponProperties

    
METHOD implmentsTickableInterface_0() CLASS WeaponLayer
        RETURN .T.

    
METHOD set_1_GL(l_gl) CLASS WeaponLayer
        Self:f_initAnimationInterface:set_1( l_gl )
    RETURN NIL


METHOD set_1_CombatProperties(a1) CLASS WeaponLayer
    RETURN __objSendMsg( ::MultiPlayerGameLayer, "set_1_CombatProperties", a1 )

METHOD set_1_CombatUpdatePlayer(a1) CLASS WeaponLayer
    RETURN __objSendMsg( ::MultiPlayerGameLayer, "set_1_CombatUpdatePlayer", a1 )

METHOD set_1(a1) CLASS WeaponLayer
    IF JR_IsA(a1, "CombatProperties")
        RETURN ::set_1_CombatProperties(a1)
    ENDIF
    IF JR_IsA(a1, "CombatUpdatePlayer")
        RETURN ::set_1_CombatUpdatePlayer(a1)
    ENDIF
    RETURN ::set_1_GL(a1)


