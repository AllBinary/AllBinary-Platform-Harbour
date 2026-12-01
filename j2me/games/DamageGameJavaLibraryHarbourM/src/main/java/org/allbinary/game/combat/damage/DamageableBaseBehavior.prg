// Generated Code Do Not Modify
// package org.allbinary.game.combat.damage
#include "hbclass.ch"

CREATE CLASS DamageableBaseBehavior INHERIT JObject
   METHOD initFields_DamageableBaseBehavior()
   METHOD jifaces()
   METHOD jinit_DamageableBaseBehavior_0()
   METHOD getName_0()
   METHOD damage_2(l_damage, l_damageType)
   METHOD getDamage_1(l_damageType)
ENDCLASS

CREATE CLASS DamageableBaseBehavior_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION DamageableBaseBehavior_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DamageableBaseBehavior_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DamageableBaseBehavior_jstatics
    ::f_instance := DamageableBaseBehavior():jinit_DamageableBaseBehavior_0()
   RETURN Self

METHOD initFields_DamageableBaseBehavior() CLASS DamageableBaseBehavior
   DamageableBaseBehavior_jcls()
   RETURN Self

METHOD jifaces() CLASS DamageableBaseBehavior
   RETURN " DamageableInterface " + ::JObject:jifaces()

METHOD jinit_DamageableBaseBehavior_0() CLASS DamageableBaseBehavior
   ::JObject:jinit_JObject_0()
   ::initFields_DamageableBaseBehavior()
   RETURN Self

    
METHOD getInstance_0() CLASS DamageableBaseBehavior_jstatics
        RETURN DamageableBaseBehavior_jcls():f_instance

    
METHOD getName_0() CLASS DamageableBaseBehavior
        RETURN JR_GetClass( Self ):getName_0()

    
METHOD damage_2(l_damage, l_damageType) CLASS DamageableBaseBehavior
    RETURN NIL

    
METHOD getDamage_1(l_damageType) CLASS DamageableBaseBehavior
        RETURN 6000



