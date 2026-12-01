// Generated Code Do Not Modify
// package org.allbinary.logic.system.security.licensing
#include "hbclass.ch"

CREATE CLASS LockedResources INHERIT JObject
   VAR f_LOCKED_DEMO_GAME_FEATURE_RESOURCE
   METHOD initFields_LockedResources()
   METHOD jinit_LockedResources_0()
ENDCLASS

CREATE CLASS LockedResources_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION LockedResources_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LockedResources_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LockedResources_jstatics
    ::f_instance := LockedResources():jinit_LockedResources_0()
   RETURN Self

METHOD initFields_LockedResources() CLASS LockedResources
   LockedResources_jcls()
    ::f_LOCKED_DEMO_GAME_FEATURE_RESOURCE := e"/locked_demo_game_feature_64_by_64.png"
   RETURN Self

METHOD jinit_LockedResources_0() CLASS LockedResources
   ::JObject:jinit_JObject_0()
   ::initFields_LockedResources()
   RETURN Self

    
METHOD getInstance_0() CLASS LockedResources_jstatics
        RETURN LockedResources_jcls():f_instance



