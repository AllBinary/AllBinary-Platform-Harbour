// Generated Code Do Not Modify
// package org.allbinary.image
#include "hbclass.ch"

CREATE CLASS PreResourceImageUtil INHERIT JObject
   METHOD initFields_PreResourceImageUtil()
   METHOD jinit_PreResourceImageUtil_0()
   METHOD encapsulate_1(l_image)
   METHOD updateGL_2(l_gl, l_image)
   METHOD update_2(l_graphics, l_image)
ENDCLASS

CREATE CLASS PreResourceImageUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION PreResourceImageUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PreResourceImageUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PreResourceImageUtil_jstatics
    ::f_instance := PreResourceImageUtil():jinit_PreResourceImageUtil_0()
   RETURN Self

METHOD initFields_PreResourceImageUtil() CLASS PreResourceImageUtil
   PreResourceImageUtil_jcls()
   RETURN Self

METHOD jinit_PreResourceImageUtil_0() CLASS PreResourceImageUtil
   ::JObject:jinit_JObject_0()
   ::initFields_PreResourceImageUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS PreResourceImageUtil_jstatics
        RETURN PreResourceImageUtil_jcls():f_instance

    
METHOD encapsulate_1(l_image) CLASS PreResourceImageUtil
        RETURN l_image

    
METHOD updateGL_2(l_gl, l_image) CLASS PreResourceImageUtil
    RETURN NIL

    
METHOD update_2(l_graphics, l_image) CLASS PreResourceImageUtil
    RETURN NIL



