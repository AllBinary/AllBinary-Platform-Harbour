// Generated Code Do Not Modify
// package org.allbinary.media.image
#include "hbclass.ch"

CREATE CLASS ImageCompleteUtil INHERIT JObject
   METHOD initFields_ImageCompleteUtil()
   METHOD jinit_ImageCompleteUtil_0()
   METHOD waitForImage_2(l_image, l_name)
ENDCLASS

CREATE CLASS ImageCompleteUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ImageCompleteUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageCompleteUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageCompleteUtil_jstatics
    ::f_instance := ImageCompleteUtil():jinit_ImageCompleteUtil_0()
   RETURN Self

METHOD initFields_ImageCompleteUtil() CLASS ImageCompleteUtil
   ImageCompleteUtil_jcls()
   RETURN Self

METHOD jinit_ImageCompleteUtil_0() CLASS ImageCompleteUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ImageCompleteUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS ImageCompleteUtil_jstatics
        RETURN ImageCompleteUtil_jcls():f_instance

    
METHOD waitForImage_2(l_image, l_name) CLASS ImageCompleteUtil
    RETURN NIL



