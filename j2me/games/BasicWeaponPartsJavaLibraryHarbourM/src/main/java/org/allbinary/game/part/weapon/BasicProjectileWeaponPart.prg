// Generated Code Do Not Modify
// package org.allbinary.game.part.weapon
#include "hbclass.ch"

CREATE CLASS BasicProjectileWeaponPart INHERIT BasicWeaponPart
   VAR f_weaponLayerCircularStaticPool
   METHOD initFields_BasicProjectileWeaponPart()
   METHOD jinit_BasicProjectileWeaponPart_6(l_animationInterface, l_sourceLayerInterface, l_weaponLayerCircularStaticPool, l_weaponProperties, l_scoreableInterface, l_relativeRelationship)
   METHOD processScore_5(l_allbinaryLayerManager, l_angle, l_otherAngle, l_weaponProperties, l_scoreableInterface)
ENDCLASS

CREATE CLASS BasicProjectileWeaponPart_jstatics
   METHOD jclinit()
   MESSAGE createBasicProjectileWeaponPart_2 METHOD jm1(l_animationInterface, l_weaponLayerCircularStaticPool)
ENDCLASS

FUNCTION BasicProjectileWeaponPart_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicProjectileWeaponPart_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicProjectileWeaponPart_jstatics
   RETURN Self

METHOD initFields_BasicProjectileWeaponPart() CLASS BasicProjectileWeaponPart
   BasicProjectileWeaponPart_jcls()
   RETURN Self

    
METHOD jm1(l_animationInterface, l_weaponLayerCircularStaticPool) CLASS BasicProjectileWeaponPart_jstatics
        RETURN BasicProjectileWeaponPart():jinit_BasicProjectileWeaponPart_6( l_animationInterface, AllBinaryLayer_jcls():f_NULL_ALLBINARY_LAYER, l_weaponLayerCircularStaticPool, WeaponProperties_jcls():f_NULL_WEAPON_PROPERTIES, NoScoreable_jcls():getInstance_0(), RelativeRelationship_jcls():f_NULL_RELATIVE_RELATIONSHIP )

    
METHOD jinit_BasicProjectileWeaponPart_6(l_animationInterface, l_sourceLayerInterface, l_weaponLayerCircularStaticPool, l_weaponProperties, l_scoreableInterface, l_relativeRelationship) CLASS BasicProjectileWeaponPart
        ::BasicWeaponPart:jinit_BasicWeaponPart_5( l_animationInterface, l_sourceLayerInterface, l_weaponProperties, l_scoreableInterface, l_relativeRelationship )
        ::initFields_BasicProjectileWeaponPart()
        Self:f_weaponLayerCircularStaticPool := l_weaponLayerCircularStaticPool
   RETURN Self

    
METHOD processScore_5(l_allbinaryLayerManager, l_angle, l_otherAngle, l_weaponProperties, l_scoreableInterface) CLASS BasicProjectileWeaponPart
   LOCAL l_weaponLayer
        l_weaponLayer := Self:f_weaponLayerCircularStaticPool:getInstanceWeaponLayer_8( ::getOwnerLayerInterface_0(), Self:f_relativeRelationship:getX_0(), Self:f_relativeRelationship:getY_0(), Self:f_relativeRelationship:getZ_0(), l_angle, l_otherAngle, l_weaponProperties, l_scoreableInterface )
        l_allbinaryLayerManager:append_1( l_weaponLayer )
    RETURN NIL



