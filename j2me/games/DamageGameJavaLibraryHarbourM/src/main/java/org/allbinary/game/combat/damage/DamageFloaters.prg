// Generated Code Do Not Modify
// package org.allbinary.game.combat.damage
#include "hbclass.ch"

CREATE CLASS DamageFloaters INHERIT Paintable
   METHOD initFields_DamageFloaters()
   METHOD jinit_DamageFloaters_0()
   METHOD add_1(l_damage)
ENDCLASS

CREATE CLASS DamageFloaters_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION DamageFloaters_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DamageFloaters_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DamageFloaters_jstatics
    ::f_SINGLETON := DamageFloaters():jinit_DamageFloaters_0()
   RETURN Self

METHOD initFields_DamageFloaters() CLASS DamageFloaters
   DamageFloaters_jcls()
   RETURN Self

METHOD jinit_DamageFloaters_0() CLASS DamageFloaters
   ::Paintable:jinit_Paintable_0()
   ::initFields_DamageFloaters()
   RETURN Self

    
METHOD getInstance_0() CLASS DamageFloaters_jstatics
        RETURN DamageFloaters_jcls():f_SINGLETON

    
METHOD add_1(l_damage) CLASS DamageFloaters
    RETURN NIL



