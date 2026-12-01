// Generated Code Do Not Modify
// package org.allbinary.media
#include "hbclass.ch"

CREATE CLASS ScaleProperties INHERIT JObject
   VAR f_scaleX INIT 0.0
   VAR f_scaleY INIT 0.0
   VAR f_scaleWidth INIT 0
   VAR f_scaleHeight INIT 0
   VAR f_shouldScale INIT .F.
   METHOD initFields_ScaleProperties()
   METHOD jinit_ScaleProperties_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS ScaleProperties_jstatics
   VAR f_instance
   METHOD jclinit()
ENDCLASS

FUNCTION ScaleProperties_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ScaleProperties_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ScaleProperties_jstatics
    ::f_instance := ScaleProperties():jinit_ScaleProperties_0()
   RETURN Self

METHOD initFields_ScaleProperties() CLASS ScaleProperties
   ScaleProperties_jcls()
    ::f_scaleX := JR_F32( 1.0 )
    ::f_scaleY := JR_F32( 1.0 )
   RETURN Self

METHOD jinit_ScaleProperties_0() CLASS ScaleProperties
   ::JObject:jinit_JObject_0()
   ::initFields_ScaleProperties()
   RETURN Self

    
METHOD toString_0() CLASS ScaleProperties
        RETURN StringMaker():jinit_StringMaker_0():append_1( CommonLabels_jcls():getInstance_0():f_COLON_SEP ):appendboolean_1( Self:f_shouldScale ):append_1( e"scaleX: " ):appendfloat_1( Self:f_scaleX ):append_1( e"scaleY: " ):appendfloat_1( Self:f_scaleY ):append_1( e"scaleWidth: " ):appendint_1( Self:f_scaleWidth ):append_1( e"scaleHeight: " ):appendint_1( Self:f_scaleHeight ):toString_0()



