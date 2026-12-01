// Generated Code Do Not Modify
// package org.allbinary.game.ag.layer.pickup.life
#include "hbclass.ch"

CREATE CLASS LifeResources INHERIT JObject
   VAR f_RESOURCE
   METHOD initFields_LifeResources()
   METHOD jinit_LifeResources_0()
ENDCLASS

CREATE CLASS LifeResources_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION LifeResources_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LifeResources_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LifeResources_jstatics
    ::f_SINGLETON := LifeResources():jinit_LifeResources_0()
   RETURN Self

METHOD initFields_LifeResources() CLASS LifeResources
   LifeResources_jcls()
    ::f_RESOURCE := e"life_drop_20_by_20.png"
   RETURN Self

    
METHOD jinit_LifeResources_0() CLASS LifeResources
   ::JObject:jinit_JObject_0()
   ::initFields_LifeResources()
   RETURN Self

    
METHOD getInstance_0() CLASS LifeResources_jstatics
        RETURN LifeResources_jcls():f_SINGLETON



