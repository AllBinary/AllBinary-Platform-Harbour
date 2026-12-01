// Generated Code Do Not Modify
// package org.allbinary.media.image
#include "hbclass.ch"

CREATE CLASS ImageSwtUtil INHERIT JObject
   METHOD initFields_ImageSwtUtil()
   METHOD jinit_ImageSwtUtil_0()
ENDCLASS

CREATE CLASS ImageSwtUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ImageSwtUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageSwtUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageSwtUtil_jstatics
    ::f_instance := ImageSwtUtil():jinit_ImageSwtUtil_0()
   RETURN Self

METHOD initFields_ImageSwtUtil() CLASS ImageSwtUtil
   ImageSwtUtil_jcls()
   RETURN Self

METHOD jinit_ImageSwtUtil_0() CLASS ImageSwtUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ImageSwtUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS ImageSwtUtil_jstatics
        RETURN ImageSwtUtil_jcls():f_instance



