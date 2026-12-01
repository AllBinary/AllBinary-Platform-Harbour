// Generated Code Do Not Modify
// package org.allbinary.graphics
#include "hbclass.ch"

CREATE CLASS ResizableListenerInterface INHERIT JObject
   METHOD jinit_ResizableListenerInterface_0()
   METHOD onResizable_1(l_isResizable)
ENDCLASS

CREATE CLASS ResizableListenerInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ResizableListenerInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ResizableListenerInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ResizableListenerInterface_jstatics
   RETURN Self

METHOD jinit_ResizableListenerInterface_0() CLASS ResizableListenerInterface
   RETURN Self

    
METHOD onResizable_1(l_isResizable) CLASS ResizableListenerInterface
   Break( JR_AbstractMethod( "onResizable" ) )
   RETURN NIL



