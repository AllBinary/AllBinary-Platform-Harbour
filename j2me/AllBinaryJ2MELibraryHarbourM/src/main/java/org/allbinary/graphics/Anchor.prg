// Generated Code Do Not Modify
// package org.allbinary.graphics
#include "hbclass.ch"

CREATE CLASS Anchor INHERIT JObject
   METHOD initFields_Anchor()
   METHOD jinit_Anchor_0()
ENDCLASS

CREATE CLASS Anchor_jstatics
   VAR f_TOP_LEFT INIT 0
   METHOD jclinit()
ENDCLASS

FUNCTION Anchor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Anchor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Anchor_jstatics
    ::f_TOP_LEFT := hb_bitAnd( Graphics_jcls():f_TOP, Graphics_jcls():f_LEFT )
   RETURN Self

METHOD initFields_Anchor() CLASS Anchor
   Anchor_jcls()
   RETURN Self

METHOD jinit_Anchor_0() CLASS Anchor
   ::JObject:jinit_JObject_0()
   ::initFields_Anchor()
   RETURN Self



