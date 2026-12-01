// Generated Code Do Not Modify
// package org.allbinary.game.part.weapon
#include "hbclass.ch"

CREATE CLASS BasicWeaponPart INHERIT JObject
   VAR f_animationInterface
   VAR f_ownerLayerInterface
   VAR f_weaponProperties
   VAR f_scoreableInterface
   VAR f_relativeRelationship
   METHOD initFields_BasicWeaponPart()
   METHOD jifaces()
   METHOD jinit_BasicWeaponPart_5(l_animationInterface, l_sourceLayerInterface, l_weaponProperties, l_scoreableInterface, l_relativeRelationship)
   METHOD init_4(l_sourceLayerInterface, l_weaponProperties, l_scoreableInterface, l_relativeRelationship)
   METHOD process_3(l_allbinaryLayerManager, l_angle, l_otherAngle)
   METHOD processScore_5(l_allbinaryLayerManager, l_angle, l_otherAngle, l_weaponProperties, l_scoreableInterface)
   METHOD getOwnerLayerInterface_0()
   METHOD setOwnerLayerInterface_1(l_ownerLayerInterface)
   METHOD getAnimationInterface_0()
   METHOD setAnimationInterface_1(l_animationInterface)
   METHOD paint_1(l_graphics)
   METHOD paintThreed_1(l_graphics)
   METHOD getWeaponProperties_0()
   METHOD setWeaponProperties_1(l_weaponProperties)
ENDCLASS

CREATE CLASS BasicWeaponPart_jstatics
   VAR f_NULL_BASIC_WEAPON_PART
   METHOD jclinit()
   METHOD createBasicWeaponPart_1(l_animationInterface)
ENDCLASS

FUNCTION BasicWeaponPart_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicWeaponPart_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicWeaponPart_jstatics
    ::f_NULL_BASIC_WEAPON_PART := BasicWeaponPart_jcls():createBasicWeaponPart_1( NullAnimationFactory_jcls():getFactoryInstance_0():getInstance_1( 0 ) )
   RETURN Self

METHOD initFields_BasicWeaponPart() CLASS BasicWeaponPart
   BasicWeaponPart_jcls()
    ::f_animationInterface := NullAnimationFactory_jcls():getFactoryInstance_0():getInstance_1( 0 )
    ::f_ownerLayerInterface := AllBinaryLayer_jcls():f_NULL_ALLBINARY_LAYER
    ::f_weaponProperties := WeaponProperties_jcls():f_NULL_WEAPON_PROPERTIES
    ::f_scoreableInterface := NoScoreable_jcls():getInstance_0()
    ::f_relativeRelationship := RelativeRelationship_jcls():f_NULL_RELATIVE_RELATIONSHIP
   RETURN Self

METHOD jifaces() CLASS BasicWeaponPart
   RETURN " PartInterface SalvoInterface " + ::JObject:jifaces()

    
METHOD createBasicWeaponPart_1(l_animationInterface) CLASS BasicWeaponPart_jstatics
        RETURN BasicWeaponPart():jinit_BasicWeaponPart_5( l_animationInterface, AllBinaryLayer_jcls():f_NULL_ALLBINARY_LAYER, WeaponProperties_jcls():f_NULL_WEAPON_PROPERTIES, NoScoreable_jcls():getInstance_0(), RelativeRelationship_jcls():f_NULL_RELATIVE_RELATIONSHIP )

    
METHOD jinit_BasicWeaponPart_5(l_animationInterface, l_sourceLayerInterface, l_weaponProperties, l_scoreableInterface, l_relativeRelationship) CLASS BasicWeaponPart
   ::JObject:jinit_JObject_0()
   ::initFields_BasicWeaponPart()
        ::init_4( l_sourceLayerInterface, l_weaponProperties, l_scoreableInterface, l_relativeRelationship )
        ::setAnimationInterface_1( l_animationInterface )
   RETURN Self

    
METHOD init_4(l_sourceLayerInterface, l_weaponProperties, l_scoreableInterface, l_relativeRelationship) CLASS BasicWeaponPart
        ::setOwnerLayerInterface_1( l_sourceLayerInterface )
        ::setWeaponProperties_1( l_weaponProperties )
        Self:f_scoreableInterface := l_scoreableInterface
        Self:f_relativeRelationship := l_relativeRelationship
    RETURN NIL

    
METHOD process_3(l_allbinaryLayerManager, l_angle, l_otherAngle) CLASS BasicWeaponPart
        ::processScore_5( l_allbinaryLayerManager, l_angle, l_otherAngle, ::getWeaponProperties_0(), Self:f_scoreableInterface )
    RETURN NIL

    
METHOD processScore_5(l_allbinaryLayerManager, l_angle, l_otherAngle, l_weaponProperties, l_scoreableInterface) CLASS BasicWeaponPart
        Break( JR_Throwable( Exception():jinit_Exception_1( CommonStrings_jcls():getInstance_0():f_NOT_IMPLEMENTED ) ) )

    
METHOD getOwnerLayerInterface_0() CLASS BasicWeaponPart
        RETURN Self:f_ownerLayerInterface

    
METHOD setOwnerLayerInterface_1(l_ownerLayerInterface) CLASS BasicWeaponPart
        Self:f_ownerLayerInterface := l_ownerLayerInterface
    RETURN NIL

    
METHOD getAnimationInterface_0() CLASS BasicWeaponPart
        RETURN Self:f_animationInterface

    
METHOD setAnimationInterface_1(l_animationInterface) CLASS BasicWeaponPart
        Self:f_animationInterface := l_animationInterface
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS BasicWeaponPart
   LOCAL l_viewPosition, l_viewX, l_viewY
        l_viewPosition := ::getOwnerLayerInterface_0():getViewPosition_0()
        l_viewX := l_viewPosition:getX_0()
        l_viewY := l_viewPosition:getY_0()
        Self:f_animationInterface:paintXY_3( l_graphics, l_viewX, l_viewY )
    RETURN NIL

    
METHOD paintThreed_1(l_graphics) CLASS BasicWeaponPart
    RETURN NIL

    
METHOD getWeaponProperties_0() CLASS BasicWeaponPart
        RETURN Self:f_weaponProperties

    
METHOD setWeaponProperties_1(l_weaponProperties) CLASS BasicWeaponPart
        Self:f_weaponProperties := l_weaponProperties
    RETURN NIL



