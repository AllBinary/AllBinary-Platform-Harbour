// Generated Code Do Not Modify
// package org.allbinary.game.combat.damage
#include "hbclass.ch"

CREATE CLASS DamageableInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_DamageableInterface_0()
   METHOD damage_2(l_damage, l_damageType)
   METHOD getDamage_1(l_damageType)
ENDCLASS

CREATE CLASS DamageableInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DamageableInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DamageableInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DamageableInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS DamageableInterface
   RETURN " NamedInterface " + ::JObject:jifaces()

METHOD jinit_DamageableInterface_0() CLASS DamageableInterface
   RETURN Self

    
METHOD damage_2(l_damage, l_damageType) CLASS DamageableInterface
   Break( JR_AbstractMethod( "damage" ) )
   RETURN NIL

    
METHOD getDamage_1(l_damageType) CLASS DamageableInterface
   Break( JR_AbstractMethod( "getDamage" ) )
   RETURN NIL



