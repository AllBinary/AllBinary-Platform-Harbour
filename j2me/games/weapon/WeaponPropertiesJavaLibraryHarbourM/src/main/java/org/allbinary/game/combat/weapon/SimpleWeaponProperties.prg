// Generated Code Do Not Modify
// package org.allbinary.game.combat.weapon
#include "hbclass.ch"

CREATE CLASS SimpleWeaponProperties INHERIT JObject
   VAR f_damage INIT 0
   VAR f_dissipation INIT 0
   VAR f_range INIT 0
   METHOD initFields_SimpleWeaponProperties()
   METHOD jinit_SimpleWeaponProperties_0()
   METHOD set_1(l_simpleWeaponProperties)
   METHOD setDamage_1(l_damage)
   METHOD getDamage_0()
   METHOD setDissipation_1(l_dissipation)
   METHOD getDissipation_0()
   METHOD getRange_0()
   METHOD setRange_1(l_range)
ENDCLASS

CREATE CLASS SimpleWeaponProperties_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SimpleWeaponProperties_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SimpleWeaponProperties_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SimpleWeaponProperties_jstatics
   RETURN Self

METHOD initFields_SimpleWeaponProperties() CLASS SimpleWeaponProperties
   SimpleWeaponProperties_jcls()
   RETURN Self

METHOD jinit_SimpleWeaponProperties_0() CLASS SimpleWeaponProperties
   ::JObject:jinit_JObject_0()
   ::initFields_SimpleWeaponProperties()
   RETURN Self

    
METHOD set_1(l_simpleWeaponProperties) CLASS SimpleWeaponProperties
        ::setDamage_1( l_simpleWeaponProperties:getDamage_0() )
        ::setDissipation_1( l_simpleWeaponProperties:getDissipation_0() )
        ::setRange_1( l_simpleWeaponProperties:getRange_0() )
    RETURN NIL

    
METHOD setDamage_1(l_damage) CLASS SimpleWeaponProperties
        Self:f_damage := l_damage
    RETURN NIL

    
METHOD getDamage_0() CLASS SimpleWeaponProperties
        RETURN Self:f_damage

    
METHOD setDissipation_1(l_dissipation) CLASS SimpleWeaponProperties
        Self:f_dissipation := l_dissipation
    RETURN NIL

    
METHOD getDissipation_0() CLASS SimpleWeaponProperties
        RETURN Self:f_dissipation

    
METHOD getRange_0() CLASS SimpleWeaponProperties
        RETURN Self:f_range

    
METHOD setRange_1(l_range) CLASS SimpleWeaponProperties
        Self:f_range := l_range
    RETURN NIL



