// Generated Code Do Not Modify
// package org.allbinary.math
#include "hbclass.ch"

CREATE CLASS PositionStrings INHERIT JObject
   VAR f_X
   VAR f_Y
   VAR f_X_LABEL
   VAR f_Y_LABEL
   VAR f_Z_LABEL
   VAR f_DX_LABEL
   VAR f_DY_LABEL
   VAR f_DZ_LABEL
   METHOD initFields_PositionStrings()
   METHOD jinit_PositionStrings_0()
ENDCLASS

CREATE CLASS PositionStrings_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION PositionStrings_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PositionStrings_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PositionStrings_jstatics
    ::f_instance := PositionStrings():jinit_PositionStrings_0()
   RETURN Self

METHOD initFields_PositionStrings() CLASS PositionStrings
   PositionStrings_jcls()
    ::f_X := e"x"
    ::f_Y := e"y"
    ::f_X_LABEL := e"x: "
    ::f_Y_LABEL := e"y: "
    ::f_Z_LABEL := e"z: "
    ::f_DX_LABEL := e"dx: "
    ::f_DY_LABEL := e"dy: "
    ::f_DZ_LABEL := e"dz: "
   RETURN Self

METHOD jinit_PositionStrings_0() CLASS PositionStrings
   ::JObject:jinit_JObject_0()
   ::initFields_PositionStrings()
   RETURN Self

    
METHOD getInstance_0() CLASS PositionStrings_jstatics
        RETURN PositionStrings_jcls():f_instance



