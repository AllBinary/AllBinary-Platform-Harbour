// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles.shader
#include "hbclass.ch"

CREATE CLASS ModelViewProjection INHERIT JObject
   METHOD initFields_ModelViewProjection()
   METHOD jinit_ModelViewProjection_0()
   METHOD get_0()
ENDCLASS

CREATE CLASS ModelViewProjection_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ModelViewProjection_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ModelViewProjection_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ModelViewProjection_jstatics
    ::f_instance := ModelViewProjection():jinit_ModelViewProjection_0()
   RETURN Self

METHOD initFields_ModelViewProjection() CLASS ModelViewProjection
   ModelViewProjection_jcls()
   RETURN Self

METHOD jinit_ModelViewProjection_0() CLASS ModelViewProjection
   ::JObject:jinit_JObject_0()
   ::initFields_ModelViewProjection()
   RETURN Self

    
METHOD getInstance_0() CLASS ModelViewProjection_jstatics
        RETURN ModelViewProjection_jcls():f_instance

    
METHOD get_0() CLASS ModelViewProjection
        RETURN NullUtil_jcls():getInstance_0():f_NULL_FLOAT_ARRAY



