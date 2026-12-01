// Generated Code Do Not Modify
// package min3d.core
#include "hbclass.ch"

CREATE CLASS Renderer INHERIT JObject
   METHOD jinit_Renderer_0()
   METHOD onSurfaceCreated_2(l_gl, l_config)
   METHOD onSurfaceChanged_3(l_gl, l_width, l_height)
   METHOD onDrawFrame_1(l_gl)
ENDCLASS

CREATE CLASS Renderer_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Renderer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Renderer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Renderer_jstatics
   RETURN Self

METHOD jinit_Renderer_0() CLASS Renderer
   RETURN Self

    
METHOD onSurfaceCreated_2(l_gl, l_config) CLASS Renderer
   Break( JR_AbstractMethod( "onSurfaceCreated" ) )
   RETURN NIL

    
METHOD onSurfaceChanged_3(l_gl, l_width, l_height) CLASS Renderer
   Break( JR_AbstractMethod( "onSurfaceChanged" ) )
   RETURN NIL

    
METHOD onDrawFrame_1(l_gl) CLASS Renderer
   Break( JR_AbstractMethod( "onDrawFrame" ) )
   RETURN NIL



