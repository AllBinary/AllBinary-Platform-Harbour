// Generated Code Do Not Modify
// package org.allbinary.graphics.threed
#include "hbclass.ch"

CREATE CLASS GLHolder INHERIT JObject
   VAR f_isCreated INIT .F.
   METHOD initFields_GLHolder()
   METHOD jinit_GLHolder_0()
   METHOD runOnSurfaceCreated_1(l_renderer)
   METHOD runOnSurfaceChanged_3(l_renderer, l_width, l_height)
   METHOD run_1(l_renderer)
ENDCLASS

CREATE CLASS GLHolder_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GLHolder_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GLHolder_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GLHolder_jstatics
   RETURN Self

METHOD initFields_GLHolder() CLASS GLHolder
   GLHolder_jcls()
    ::f_isCreated := .T.
   RETURN Self

    
METHOD jinit_GLHolder_0() CLASS GLHolder
   ::JObject:jinit_JObject_0()
   ::initFields_GLHolder()
   RETURN Self

    
METHOD runOnSurfaceCreated_1(l_renderer) CLASS GLHolder
    RETURN NIL

    
METHOD runOnSurfaceChanged_3(l_renderer, l_width, l_height) CLASS GLHolder
    RETURN NIL

    
METHOD run_1(l_renderer) CLASS GLHolder
    RETURN NIL



