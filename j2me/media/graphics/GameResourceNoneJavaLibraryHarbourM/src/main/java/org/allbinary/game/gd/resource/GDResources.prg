// Generated Code Do Not Modify
// package org.allbinary.game.gd.resource
#include "hbclass.ch"

CREATE CLASS GDResources INHERIT JObject
   VAR f_resourceStringArray
   VAR f_currentLayoutRequiredTotal INIT 0
   METHOD initFields_GDResources()
   METHOD jinit_GDResources_0()
ENDCLASS

CREATE CLASS GDResources_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GDResources_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GDResources_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GDResources_jstatics
    ::f_instance := GDResources():jinit_GDResources_0()
   RETURN Self

METHOD initFields_GDResources() CLASS GDResources
   GDResources_jcls()
    ::f_resourceStringArray := {  }
   RETURN Self

METHOD jinit_GDResources_0() CLASS GDResources
   ::JObject:jinit_JObject_0()
   ::initFields_GDResources()
   RETURN Self

    
METHOD getInstance_0() CLASS GDResources_jstatics
        RETURN GDResources_jcls():f_instance



