// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS SideScrollerAnimation INHERIT JObject
   METHOD initFields_SideScrollerAnimation()
   METHOD jinit_SideScrollerAnimation_0()
   METHOD jump_0()
   METHOD walk_0()
   METHOD run_0()
   METHOD crouch_0()
ENDCLASS

CREATE CLASS SideScrollerAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SideScrollerAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SideScrollerAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SideScrollerAnimation_jstatics
   RETURN Self

METHOD initFields_SideScrollerAnimation() CLASS SideScrollerAnimation
   SideScrollerAnimation_jcls()
   RETURN Self

    
METHOD jinit_SideScrollerAnimation_0() CLASS SideScrollerAnimation
   ::JObject:jinit_JObject_0()
   ::initFields_SideScrollerAnimation()
   RETURN Self

    
METHOD jump_0() CLASS SideScrollerAnimation
    RETURN NIL

    
METHOD walk_0() CLASS SideScrollerAnimation
    RETURN NIL

    
METHOD run_0() CLASS SideScrollerAnimation
    RETURN NIL

    
METHOD crouch_0() CLASS SideScrollerAnimation
    RETURN NIL



