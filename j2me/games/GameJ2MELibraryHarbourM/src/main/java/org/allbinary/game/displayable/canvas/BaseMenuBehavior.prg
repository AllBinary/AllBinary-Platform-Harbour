// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS BaseMenuBehavior INHERIT JObject
   METHOD initFields_BaseMenuBehavior()
   METHOD jinit_BaseMenuBehavior_0()
   METHOD onDisplayChangeEvent_2(l_allBinaryGameCanvas, l_displayChangeEvent)
   METHOD initSpecialPaint_1(l_allBinaryGameCanvas)
   METHOD initMenu_1(l_allBinaryGameCanvas)
   METHOD updateMenu_1(l_allBinaryGameCanvas)
   METHOD popupMenu_1(l_allBinaryGameCanvas)
   METHOD closeMenu_1(l_allBinaryGameCanvas)
ENDCLASS

CREATE CLASS BaseMenuBehavior_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION BaseMenuBehavior_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BaseMenuBehavior_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BaseMenuBehavior_jstatics
    ::f_instance := BaseMenuBehavior():jinit_BaseMenuBehavior_0()
   RETURN Self

METHOD initFields_BaseMenuBehavior() CLASS BaseMenuBehavior
   BaseMenuBehavior_jcls()
   RETURN Self

METHOD jinit_BaseMenuBehavior_0() CLASS BaseMenuBehavior
   ::JObject:jinit_JObject_0()
   ::initFields_BaseMenuBehavior()
   RETURN Self

    
METHOD getInstance_0() CLASS BaseMenuBehavior_jstatics
        RETURN BaseMenuBehavior_jcls():f_instance

    
METHOD onDisplayChangeEvent_2(l_allBinaryGameCanvas, l_displayChangeEvent) CLASS BaseMenuBehavior
    RETURN NIL

    
METHOD initSpecialPaint_1(l_allBinaryGameCanvas) CLASS BaseMenuBehavior
        l_allBinaryGameCanvas:setNonBotPaintableP_1( NullPaintable_jcls():getInstance_0() )
    RETURN NIL

    
METHOD initMenu_1(l_allBinaryGameCanvas) CLASS BaseMenuBehavior
    RETURN NIL

    
METHOD updateMenu_1(l_allBinaryGameCanvas) CLASS BaseMenuBehavior
    RETURN NIL

    
METHOD popupMenu_1(l_allBinaryGameCanvas) CLASS BaseMenuBehavior
    RETURN NIL

    
METHOD closeMenu_1(l_allBinaryGameCanvas) CLASS BaseMenuBehavior
    RETURN NIL



