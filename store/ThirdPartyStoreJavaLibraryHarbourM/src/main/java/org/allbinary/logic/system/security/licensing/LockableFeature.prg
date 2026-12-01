// Generated Code Do Not Modify
// package org.allbinary.logic.system.security.licensing
#include "hbclass.ch"

CREATE CLASS LockableFeature INHERIT JObject
   VAR f_name
   METHOD initFields_LockableFeature()
   METHOD jinit_LockableFeature_1(l_name)
   METHOD getName_0()
ENDCLASS

CREATE CLASS LockableFeature_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LockableFeature_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LockableFeature_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LockableFeature_jstatics
   RETURN Self

METHOD initFields_LockableFeature() CLASS LockableFeature
   LockableFeature_jcls()
   RETURN Self

    
METHOD jinit_LockableFeature_1(l_name) CLASS LockableFeature
   ::JObject:jinit_JObject_0()
   ::initFields_LockableFeature()
        Self:f_name := l_name
   RETURN Self

    
METHOD getName_0() CLASS LockableFeature
        RETURN Self:f_name



