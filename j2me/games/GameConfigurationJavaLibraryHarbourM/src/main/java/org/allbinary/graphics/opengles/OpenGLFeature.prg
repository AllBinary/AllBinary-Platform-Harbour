// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles
#include "hbclass.ch"

CREATE CLASS OpenGLFeature INHERIT Feature
   METHOD initFields_OpenGLFeature()
   METHOD jinit_OpenGLFeature_1(l_name)
ENDCLASS

CREATE CLASS OpenGLFeature_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OpenGLFeature_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OpenGLFeature_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OpenGLFeature_jstatics
   RETURN Self

METHOD initFields_OpenGLFeature() CLASS OpenGLFeature
   OpenGLFeature_jcls()
   RETURN Self

    
METHOD jinit_OpenGLFeature_1(l_name) CLASS OpenGLFeature
        ::Feature:jinit_Feature_1( l_name )
        ::initFields_OpenGLFeature()
   RETURN Self



