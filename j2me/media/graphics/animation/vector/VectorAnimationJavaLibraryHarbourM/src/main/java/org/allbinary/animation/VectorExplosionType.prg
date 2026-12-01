// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS VectorExplosionType INHERIT JObject
   METHOD initFields_VectorExplosionType()
   METHOD jinit_VectorExplosionType_0()
ENDCLASS

CREATE CLASS VectorExplosionType_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION VectorExplosionType_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := VectorExplosionType_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS VectorExplosionType_jstatics
   RETURN Self

METHOD initFields_VectorExplosionType() CLASS VectorExplosionType
   VectorExplosionType_jcls()
   RETURN Self

METHOD jinit_VectorExplosionType_0() CLASS VectorExplosionType
   ::JObject:jinit_JObject_0()
   ::initFields_VectorExplosionType()
   RETURN Self



