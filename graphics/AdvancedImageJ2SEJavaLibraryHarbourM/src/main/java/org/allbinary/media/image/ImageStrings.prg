// Generated Code Do Not Modify
// package org.allbinary.media.image
#include "hbclass.ch"

CREATE CLASS ImageStrings INHERIT JObject
   VAR f_PNG
   VAR f_PNG_EXTENSION
   METHOD initFields_ImageStrings()
   METHOD jinit_ImageStrings_0()
ENDCLASS

CREATE CLASS ImageStrings_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ImageStrings_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageStrings_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageStrings_jstatics
    ::f_instance := ImageStrings():jinit_ImageStrings_0()
   RETURN Self

METHOD initFields_ImageStrings() CLASS ImageStrings
   ImageStrings_jcls()
    ::f_PNG := e"PNG"
    ::f_PNG_EXTENSION := e".png"
   RETURN Self

METHOD jinit_ImageStrings_0() CLASS ImageStrings
   ::JObject:jinit_JObject_0()
   ::initFields_ImageStrings()
   RETURN Self

    
METHOD getInstance_0() CLASS ImageStrings_jstatics
        RETURN ImageStrings_jcls():f_instance



