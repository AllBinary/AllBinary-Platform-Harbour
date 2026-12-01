// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles
#include "hbclass.ch"

CREATE CLASS OpenGLFeatureUtil INHERIT JObject
   VAR f_anyThreed INIT .F.
   METHOD initFields_OpenGLFeatureUtil()
   METHOD jinit_OpenGLFeatureUtil_0()
   METHOD isAnyThreed_0()
ENDCLASS

CREATE CLASS OpenGLFeatureUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION OpenGLFeatureUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OpenGLFeatureUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OpenGLFeatureUtil_jstatics
    ::f_instance := OpenGLFeatureUtil():jinit_OpenGLFeatureUtil_0()
   RETURN Self

METHOD initFields_OpenGLFeatureUtil() CLASS OpenGLFeatureUtil
   OpenGLFeatureUtil_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS OpenGLFeatureUtil_jstatics
        RETURN OpenGLFeatureUtil_jcls():f_instance

    
METHOD jinit_OpenGLFeatureUtil_0() CLASS OpenGLFeatureUtil
   LOCAL l_openGLConfiguration, l_features, l_openGLFeatureFactory
   ::JObject:jinit_JObject_0()
   ::initFields_OpenGLFeatureUtil()
        l_openGLConfiguration := OpenGLConfiguration_jcls():getInstance_0()
        l_features := Features_jcls():getInstance_0()
        l_openGLFeatureFactory := OpenGLFeatureFactory_jcls():getInstance_0()
        Self:f_anyThreed := ( l_openGLConfiguration:isOpenGL_0() .AND. (( l_features:isFeature_1( l_openGLFeatureFactory:f_OPENGL_2D_AND_3D ) .OR. l_features:isFeature_1( l_openGLFeatureFactory:f_OPENGL_3D ) )) )
   RETURN Self

    
METHOD isAnyThreed_0() CLASS OpenGLFeatureUtil
        RETURN Self:f_anyThreed



