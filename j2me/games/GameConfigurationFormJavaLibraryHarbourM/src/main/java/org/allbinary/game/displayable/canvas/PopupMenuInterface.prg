// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS PopupMenuInterface INHERIT JObject
   METHOD jinit_PopupMenuInterface_0()
   METHOD popupMenu_0()
   METHOD closeMenu_0()
   METHOD toggleMenu_0()
ENDCLASS

CREATE CLASS PopupMenuInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PopupMenuInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PopupMenuInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PopupMenuInterface_jstatics
   RETURN Self

METHOD jinit_PopupMenuInterface_0() CLASS PopupMenuInterface
   RETURN Self

    
METHOD popupMenu_0() CLASS PopupMenuInterface
   Break( JR_AbstractMethod( "popupMenu" ) )
   RETURN NIL

    
METHOD closeMenu_0() CLASS PopupMenuInterface
   Break( JR_AbstractMethod( "closeMenu" ) )
   RETURN NIL

    
METHOD toggleMenu_0() CLASS PopupMenuInterface
   Break( JR_AbstractMethod( "toggleMenu" ) )
   RETURN NIL



