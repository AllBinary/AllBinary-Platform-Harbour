// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles.renderer
#include "hbclass.ch"

CREATE CLASS AllBinaryRendererBase3 INHERIT JObject
   VAR f_list
   METHOD initFields_AllBinaryRendererBase3()
   METHOD jinit_AllBinaryRendererBase3_0()
   METHOD update_1(l_gl)
   METHOD add_1(l_image)
ENDCLASS

CREATE CLASS AllBinaryRendererBase3_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AllBinaryRendererBase3_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllBinaryRendererBase3_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllBinaryRendererBase3_jstatics
   RETURN Self

METHOD initFields_AllBinaryRendererBase3() CLASS AllBinaryRendererBase3
   AllBinaryRendererBase3_jcls()
    ::f_list := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

METHOD jinit_AllBinaryRendererBase3_0() CLASS AllBinaryRendererBase3
   ::JObject:jinit_JObject_0()
   ::initFields_AllBinaryRendererBase3()
   RETURN Self

    
METHOD update_1(l_gl) CLASS AllBinaryRendererBase3
   LOCAL l_openGLESImage
        DO WHILE ( Self:f_list:size_0() > 0 )
            l_openGLESImage := Self:f_list:removeAt_1( 0 )
            IF ( l_openGLESImage != NIL )
                l_openGLESImage:set_1( l_gl )
            ENDIF
        ENDDO
    RETURN NIL

    
METHOD add_1(l_image) CLASS AllBinaryRendererBase3
        Self:f_list:add_1( l_image )
    RETURN NIL



