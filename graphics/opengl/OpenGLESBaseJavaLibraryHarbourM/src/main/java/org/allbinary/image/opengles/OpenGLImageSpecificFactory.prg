// Generated Code Do Not Modify
// package org.allbinary.image.opengles
#include "hbclass.ch"

CREATE CLASS OpenGLImageSpecificFactory INHERIT JObject
   VAR f_imageFactory
   VAR f_updating INIT .F.
   MESSAGE initFields_OpenGLImageSpecificFactory METHOD jm1()
   METHOD jinit_OpenGLImageSpecificFactory_0()
   METHOD setImageFactory_1(l_imageFactory)
   METHOD getImageFactory_0()
ENDCLASS

CREATE CLASS OpenGLImageSpecificFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION OpenGLImageSpecificFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OpenGLImageSpecificFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OpenGLImageSpecificFactory_jstatics
    ::f_instance := OpenGLImageSpecificFactory():jinit_OpenGLImageSpecificFactory_0()
   RETURN Self

METHOD jm1() CLASS OpenGLImageSpecificFactory
   OpenGLImageSpecificFactory_jcls()
    ::f_imageFactory := OpenGLImageFactory_jcls():f_NULL_OPENGL_IMAGE_FACTORY
    ::f_updating := .F.
   RETURN Self

METHOD jinit_OpenGLImageSpecificFactory_0() CLASS OpenGLImageSpecificFactory
   ::JObject:jinit_JObject_0()
   ::initFields_OpenGLImageSpecificFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS OpenGLImageSpecificFactory_jstatics
        RETURN OpenGLImageSpecificFactory_jcls():f_instance

    
METHOD setImageFactory_1(l_imageFactory) CLASS OpenGLImageSpecificFactory
        Self:f_imageFactory := l_imageFactory
        PreLogUtil_jcls():put_3( StringMaker():jinit_StringMaker_0():append_1( e"Selected Image Factory: " ):append_1( StringUtil_jcls():getInstance_0():toString_1( Self:f_imageFactory ) ):toString_0(), Self, e"setImageFactory" )
    RETURN NIL

    
METHOD getImageFactory_0() CLASS OpenGLImageSpecificFactory
        RETURN Self:f_imageFactory



