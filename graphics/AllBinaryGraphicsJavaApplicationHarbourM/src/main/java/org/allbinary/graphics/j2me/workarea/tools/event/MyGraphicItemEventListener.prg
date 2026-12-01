// Generated Code Do Not Modify
// package org.allbinary.graphics.j2me.workarea.tools.event
#include "hbclass.ch"

CREATE CLASS MyGraphicItemEventListener INHERIT JObject
   METHOD jinit_MyGraphicItemEventListener_0()
   METHOD delete_1(l_evt)
   METHOD duplicate_1(l_evt)
   METHOD rotate_1(l_evt)
   METHOD highlight_1(l_evt)
   METHOD deselect_1(l_evt)
ENDCLASS

CREATE CLASS MyGraphicItemEventListener_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MyGraphicItemEventListener_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MyGraphicItemEventListener_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MyGraphicItemEventListener_jstatics
   RETURN Self

METHOD jinit_MyGraphicItemEventListener_0() CLASS MyGraphicItemEventListener
   RETURN Self

    
METHOD delete_1(l_evt) CLASS MyGraphicItemEventListener
   Break( JR_AbstractMethod( "delete" ) )
   RETURN NIL

    
METHOD duplicate_1(l_evt) CLASS MyGraphicItemEventListener
   Break( JR_AbstractMethod( "duplicate" ) )
   RETURN NIL

    
METHOD rotate_1(l_evt) CLASS MyGraphicItemEventListener
   Break( JR_AbstractMethod( "rotate" ) )
   RETURN NIL

    
METHOD highlight_1(l_evt) CLASS MyGraphicItemEventListener
   Break( JR_AbstractMethod( "highlight" ) )
   RETURN NIL

    
METHOD deselect_1(l_evt) CLASS MyGraphicItemEventListener
   Break( JR_AbstractMethod( "deselect" ) )
   RETURN NIL



