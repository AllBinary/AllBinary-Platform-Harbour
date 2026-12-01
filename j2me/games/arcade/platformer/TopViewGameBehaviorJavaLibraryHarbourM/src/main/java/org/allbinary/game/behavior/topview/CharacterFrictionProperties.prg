// Generated Code Do Not Modify
// package org.allbinary.game.behavior.topview
#include "hbclass.ch"

CREATE CLASS CharacterFrictionProperties INHERIT FrictionProperties
   VAR f_WATER_FRICTION_NOMINATOR INIT 0
   VAR f_AIR_FRICTION_NOMINATOR INIT 0
   VAR f_COLLISION_FRICTION_NOMINATOR INIT 0
   MESSAGE initFields_CharacterFrictionProperties METHOD jm1()
   METHOD jinit_CharacterFrictionProperties_3(l_airFriction, l_waterFriction, l_collisionFriction)
   METHOD getWATER_FRICTION_NOMINATOR_0()
   METHOD getAIR_FRICTION_NOMINATOR_0()
   METHOD getCOLLISION_FRICTION_NOMINATOR_0()
ENDCLASS

CREATE CLASS CharacterFrictionProperties_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CharacterFrictionProperties_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CharacterFrictionProperties_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CharacterFrictionProperties_jstatics
   RETURN Self

METHOD jm1() CLASS CharacterFrictionProperties
   CharacterFrictionProperties_jcls()
   RETURN Self

    
METHOD jinit_CharacterFrictionProperties_3(l_airFriction, l_waterFriction, l_collisionFriction) CLASS CharacterFrictionProperties
   ::FrictionProperties:jinit_FrictionProperties_0()
   ::initFields_CharacterFrictionProperties()
        Self:f_AIR_FRICTION_NOMINATOR := JR_I32( FrictionData_jcls():getFrictionDenominator_0() - l_airFriction )
        Self:f_COLLISION_FRICTION_NOMINATOR := JR_I32( FrictionData_jcls():getFrictionDenominator_0() - l_collisionFriction )
        Self:f_WATER_FRICTION_NOMINATOR := JR_I32( FrictionData_jcls():getFrictionDenominator_0() - l_waterFriction )
   RETURN Self

    
METHOD getWATER_FRICTION_NOMINATOR_0() CLASS CharacterFrictionProperties
        RETURN Self:f_WATER_FRICTION_NOMINATOR

    
METHOD getAIR_FRICTION_NOMINATOR_0() CLASS CharacterFrictionProperties
        RETURN Self:f_AIR_FRICTION_NOMINATOR

    
METHOD getCOLLISION_FRICTION_NOMINATOR_0() CLASS CharacterFrictionProperties
        RETURN Self:f_COLLISION_FRICTION_NOMINATOR



