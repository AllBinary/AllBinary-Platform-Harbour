// Generated Code Do Not Modify
// package org.allbinary.game.combat
#include "hbclass.ch"

CREATE CLASS CombatBaseBehavior INHERIT JObject
   VAR f_damageableBaseBehavior
   VAR f_destroyableBaseBehavior
   VAR f_readyForExplosion INIT .F.
   METHOD initFields_CombatBaseBehavior()
   METHOD jinit_CombatBaseBehavior_2(l_damageableBaseBehavior, l_destroyableBaseBehavior)
   METHOD getDamageableBaseBehavior_0()
   METHOD getDestroyableBaseBehavior_0()
   METHOD isReadyForExplosion_0()
   METHOD setReadyForExplosion_1(l_readyForExplosion)
ENDCLASS

CREATE CLASS CombatBaseBehavior_jstatics
   VAR f_NULL_COMBAT_BEHAVIOR
   METHOD jclinit()
ENDCLASS

FUNCTION CombatBaseBehavior_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CombatBaseBehavior_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CombatBaseBehavior_jstatics
    ::f_NULL_COMBAT_BEHAVIOR := CombatBaseBehavior():jinit_CombatBaseBehavior_2( DamageableBaseBehavior_jcls():getInstance_0(), DestroyableBaseBehavior_jcls():getInstance_0() )
   RETURN Self

METHOD initFields_CombatBaseBehavior() CLASS CombatBaseBehavior
   CombatBaseBehavior_jcls()
   RETURN Self

    
METHOD jinit_CombatBaseBehavior_2(l_damageableBaseBehavior, l_destroyableBaseBehavior) CLASS CombatBaseBehavior
   ::JObject:jinit_JObject_0()
   ::initFields_CombatBaseBehavior()
        Self:f_damageableBaseBehavior := l_damageableBaseBehavior
        Self:f_destroyableBaseBehavior := l_destroyableBaseBehavior
   RETURN Self

    
METHOD getDamageableBaseBehavior_0() CLASS CombatBaseBehavior
        RETURN Self:f_damageableBaseBehavior

    
METHOD getDestroyableBaseBehavior_0() CLASS CombatBaseBehavior
        RETURN Self:f_destroyableBaseBehavior

    
METHOD isReadyForExplosion_0() CLASS CombatBaseBehavior
        RETURN Self:f_readyForExplosion

    
METHOD setReadyForExplosion_1(l_readyForExplosion) CLASS CombatBaseBehavior
        Self:f_readyForExplosion := l_readyForExplosion
    RETURN NIL



