// Generated Code Do Not Modify
// package org.allbinary.image.opengles
#include "hbclass.ch"

CREATE CLASS OpenGLESImageExclusionUtil INHERIT JObject
   VAR f_list
   MESSAGE initFields_OpenGLESImageExclusionUtil METHOD jm1()
   METHOD jinit_OpenGLESImageExclusionUtil_0()
   METHOD isCustomScaling_1(l_image)
ENDCLASS

CREATE CLASS OpenGLESImageExclusionUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION OpenGLESImageExclusionUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OpenGLESImageExclusionUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OpenGLESImageExclusionUtil_jstatics
    ::f_instance := OpenGLESImageExclusionUtil():jinit_OpenGLESImageExclusionUtil_0()
   RETURN Self

METHOD jm1() CLASS OpenGLESImageExclusionUtil
   OpenGLESImageExclusionUtil_jcls()
    ::f_list := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

METHOD jinit_OpenGLESImageExclusionUtil_0() CLASS OpenGLESImageExclusionUtil
   ::JObject:jinit_JObject_0()
   ::initFields_OpenGLESImageExclusionUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS OpenGLESImageExclusionUtil_jstatics
        RETURN OpenGLESImageExclusionUtil_jcls():f_instance

    
METHOD isCustomScaling_1(l_image) CLASS OpenGLESImageExclusionUtil
        RETURN .F.



