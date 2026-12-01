// Generated Code Do Not Modify
// package org.allbinary.device
#include "hbclass.ch"

CREATE CLASS LoadTextures INHERIT JObject
   METHOD initFields_LoadTextures()
   METHOD jinit_LoadTextures_0()
   METHOD load_1(l_gl)
ENDCLASS

CREATE CLASS LoadTextures_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LoadTextures_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LoadTextures_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LoadTextures_jstatics
   RETURN Self

METHOD initFields_LoadTextures() CLASS LoadTextures
   LoadTextures_jcls()
   RETURN Self

METHOD jinit_LoadTextures_0() CLASS LoadTextures
   ::JObject:jinit_JObject_0()
   ::initFields_LoadTextures()
   RETURN Self

    
METHOD load_1(l_gl) CLASS LoadTextures
    RETURN NIL



