// Generated Code Do Not Modify
// package org.allbinary.media.image
#include "hbclass.ch"

CREATE CLASS ImageJ2SEUtil INHERIT JObject
   VAR f_TRANSPARENT_COLOR
   METHOD initFields_ImageJ2SEUtil()
   METHOD jinit_ImageJ2SEUtil_0()
ENDCLASS

CREATE CLASS ImageJ2SEUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ImageJ2SEUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageJ2SEUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageJ2SEUtil_jstatics
    ::f_instance := ImageJ2SEUtil():jinit_ImageJ2SEUtil_0()
   RETURN Self

METHOD initFields_ImageJ2SEUtil() CLASS ImageJ2SEUtil
   ImageJ2SEUtil_jcls()
    ::f_TRANSPARENT_COLOR := Color():jinit_Color_4( 0, 0, 0, 0 )
   RETURN Self

METHOD jinit_ImageJ2SEUtil_0() CLASS ImageJ2SEUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ImageJ2SEUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS ImageJ2SEUtil_jstatics
        RETURN ImageJ2SEUtil_jcls():f_instance



