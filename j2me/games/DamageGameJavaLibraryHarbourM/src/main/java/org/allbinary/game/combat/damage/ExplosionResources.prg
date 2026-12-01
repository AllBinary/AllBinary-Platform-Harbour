// Generated Code Do Not Modify
// package org.allbinary.game.combat.damage
#include "hbclass.ch"

CREATE CLASS ExplosionResources INHERIT JObject
   VAR f_EXPLOSION_90_RESOURCE
   VAR f_EXPLOSION_60_RESOURCE
   VAR f_HALF_EXPLOSION_RESOURCE
   VAR f_THIRD_EXPLOSION_RESOURCE
   METHOD initFields_ExplosionResources()
   METHOD jinit_ExplosionResources_0()
ENDCLASS

CREATE CLASS ExplosionResources_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ExplosionResources_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ExplosionResources_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ExplosionResources_jstatics
    ::f_instance := ExplosionResources():jinit_ExplosionResources_0()
   RETURN Self

METHOD initFields_ExplosionResources() CLASS ExplosionResources
   ExplosionResources_jcls()
    ::f_EXPLOSION_90_RESOURCE := e"/explosion_sprite_90_by_90.png"
    ::f_EXPLOSION_60_RESOURCE := e"/explosion_sprite_60_by_60.png"
    ::f_HALF_EXPLOSION_RESOURCE := e"/explosion_sprite_30_by_30.png"
    ::f_THIRD_EXPLOSION_RESOURCE := e"/explosion_sprite_15_by_15.png"
   RETURN Self

    
METHOD getInstance_0() CLASS ExplosionResources_jstatics
        RETURN ExplosionResources_jcls():f_instance

    
METHOD jinit_ExplosionResources_0() CLASS ExplosionResources
   ::JObject:jinit_JObject_0()
   ::initFields_ExplosionResources()
   RETURN Self



