// Generated Code Do Not Modify
// package org.allbinary
#include "hbclass.ch"

CREATE CLASS ThreedResources INHERIT JObject
   METHOD initFields_ThreedResources()
   METHOD jinit_ThreedResources_0()
   METHOD add_0()
ENDCLASS

CREATE CLASS ThreedResources_jstatics
   VAR f_threedResources
   METHOD jclinit()
   METHOD getThreedResources_0()
ENDCLASS

FUNCTION ThreedResources_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ThreedResources_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ThreedResources_jstatics
    ::f_threedResources := ThreedResources():jinit_ThreedResources_0()
   RETURN Self

METHOD initFields_ThreedResources() CLASS ThreedResources
   ThreedResources_jcls()
   RETURN Self

METHOD jinit_ThreedResources_0() CLASS ThreedResources
   ::JObject:jinit_JObject_0()
   ::initFields_ThreedResources()
   RETURN Self

    
METHOD getThreedResources_0() CLASS ThreedResources_jstatics
        RETURN ThreedResources_jcls():f_threedResources

    
METHOD add_0() CLASS ThreedResources
    RETURN NIL



