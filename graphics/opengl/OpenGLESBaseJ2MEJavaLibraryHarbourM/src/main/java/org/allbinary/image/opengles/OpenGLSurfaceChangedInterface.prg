// Generated Code Do Not Modify
// package org.allbinary.image.opengles
#include "hbclass.ch"

CREATE CLASS OpenGLSurfaceChangedInterface INHERIT JObject
   MESSAGE jinit_OpenGLSurfaceChangedInterface_0 METHOD jm1()
   METHOD set_1(l_gl)
ENDCLASS

CREATE CLASS OpenGLSurfaceChangedInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OpenGLSurfaceChangedInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OpenGLSurfaceChangedInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OpenGLSurfaceChangedInterface_jstatics
   RETURN Self

METHOD jm1() CLASS OpenGLSurfaceChangedInterface
   RETURN Self

    
METHOD set_1(l_gl) CLASS OpenGLSurfaceChangedInterface
   Break( JR_AbstractMethod( "set" ) )
   RETURN NIL



