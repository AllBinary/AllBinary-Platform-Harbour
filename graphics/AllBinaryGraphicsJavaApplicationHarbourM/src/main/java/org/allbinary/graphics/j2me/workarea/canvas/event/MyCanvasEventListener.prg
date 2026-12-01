// Generated Code Do Not Modify
// package org.allbinary.graphics.j2me.workarea.canvas.event
#include "hbclass.ch"

CREATE CLASS MyCanvasEventListener INHERIT JObject
   METHOD jinit_MyCanvasEventListener_0()
   METHOD delete_1(l_evt)
   METHOD duplicate_1(l_evt)
   METHOD select_1(l_evt)
   METHOD rotate_1(l_evt)
   METHOD explode_1(l_evt)
   METHOD autoExplode_1(l_evt)
   METHOD center_1(l_evt)
ENDCLASS

CREATE CLASS MyCanvasEventListener_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MyCanvasEventListener_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MyCanvasEventListener_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MyCanvasEventListener_jstatics
   RETURN Self

METHOD jinit_MyCanvasEventListener_0() CLASS MyCanvasEventListener
   RETURN Self

    
METHOD delete_1(l_evt) CLASS MyCanvasEventListener
   Break( JR_AbstractMethod( "delete" ) )
   RETURN NIL

    
METHOD duplicate_1(l_evt) CLASS MyCanvasEventListener
   Break( JR_AbstractMethod( "duplicate" ) )
   RETURN NIL

    
METHOD select_1(l_evt) CLASS MyCanvasEventListener
   Break( JR_AbstractMethod( "select" ) )
   RETURN NIL

    
METHOD rotate_1(l_evt) CLASS MyCanvasEventListener
   Break( JR_AbstractMethod( "rotate" ) )
   RETURN NIL

    
METHOD explode_1(l_evt) CLASS MyCanvasEventListener
   Break( JR_AbstractMethod( "explode" ) )
   RETURN NIL

    
METHOD autoExplode_1(l_evt) CLASS MyCanvasEventListener
   Break( JR_AbstractMethod( "autoExplode" ) )
   RETURN NIL

    
METHOD center_1(l_evt) CLASS MyCanvasEventListener
   Break( JR_AbstractMethod( "center" ) )
   RETURN NIL



