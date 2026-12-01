// Generated Code Do Not Modify
// package org.allbinary.animation.image
#include "hbclass.ch"

CREATE CLASS ScaleBaseProcessor INHERIT JObject
   METHOD initFields_ScaleBaseProcessor()
   METHOD jinit_ScaleBaseProcessor_0()
   METHOD update_8(l_originalImage, l_originalImageArray, l_imageToShowArray, l_index, l_scaleX, l_scaleY, l_maxScaleX, l_maxScaleY)
ENDCLASS

CREATE CLASS ScaleBaseProcessor_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ScaleBaseProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ScaleBaseProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ScaleBaseProcessor_jstatics
    ::f_instance := ScaleBaseProcessor():jinit_ScaleBaseProcessor_0()
   RETURN Self

METHOD initFields_ScaleBaseProcessor() CLASS ScaleBaseProcessor
   ScaleBaseProcessor_jcls()
   RETURN Self

METHOD jinit_ScaleBaseProcessor_0() CLASS ScaleBaseProcessor
   ::JObject:jinit_JObject_0()
   ::initFields_ScaleBaseProcessor()
   RETURN Self

    
METHOD getInstance_0() CLASS ScaleBaseProcessor_jstatics
        RETURN ScaleBaseProcessor_jcls():f_instance

    
METHOD update_8(l_originalImage, l_originalImageArray, l_imageToShowArray, l_index, l_scaleX, l_scaleY, l_maxScaleX, l_maxScaleY) CLASS ScaleBaseProcessor
    RETURN NIL



