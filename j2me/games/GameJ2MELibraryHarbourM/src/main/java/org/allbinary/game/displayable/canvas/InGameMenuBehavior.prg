// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS InGameMenuBehavior INHERIT BaseMenuBehavior
   METHOD initFields_InGameMenuBehavior()
   METHOD jinit_InGameMenuBehavior_0()
   METHOD onDisplayChangeEvent_2(l_allBinaryGameCanvas, l_displayChangeEvent)
   METHOD initSpecialPaint_1(l_allBinaryGameCanvas)
   METHOD initMenu_1(l_allBinaryGameCanvas)
   METHOD updateMenu_1(l_allBinaryGameCanvas)
   METHOD popupMenu_1(l_allBinaryGameCanvas)
   METHOD closeMenu_1(l_allBinaryGameCanvas)
ENDCLASS

CREATE CLASS InGameMenuBehavior_jstatics
   VAR f_instanceC
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION InGameMenuBehavior_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InGameMenuBehavior_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InGameMenuBehavior_jstatics
    ::f_instanceC := InGameMenuBehavior():jinit_InGameMenuBehavior_0()
   RETURN Self

METHOD initFields_InGameMenuBehavior() CLASS InGameMenuBehavior
   InGameMenuBehavior_jcls()
   RETURN Self

METHOD jinit_InGameMenuBehavior_0() CLASS InGameMenuBehavior
   ::BaseMenuBehavior:jinit_BaseMenuBehavior_0()
   ::initFields_InGameMenuBehavior()
   RETURN Self

    
METHOD getInstance_0() CLASS InGameMenuBehavior_jstatics
        RETURN InGameMenuBehavior_jcls():f_instanceC

    
METHOD onDisplayChangeEvent_2(l_allBinaryGameCanvas, l_displayChangeEvent) CLASS InGameMenuBehavior
        l_allBinaryGameCanvas:updateMenuFromEvent_1( l_displayChangeEvent )
    RETURN NIL

    
METHOD initSpecialPaint_1(l_allBinaryGameCanvas) CLASS InGameMenuBehavior
        l_allBinaryGameCanvas:setNonBotPaintableP_1( GameCanvasNonBotPaintable():jinit_GameCanvasNonBotPaintable_1( l_allBinaryGameCanvas ) )
    RETURN NIL

    
METHOD initMenu_1(l_allBinaryGameCanvas) CLASS InGameMenuBehavior
        l_allBinaryGameCanvas:initMenu2_0()
    RETURN NIL

    
METHOD updateMenu_1(l_allBinaryGameCanvas) CLASS InGameMenuBehavior
        l_allBinaryGameCanvas:initMenu2_0()
    RETURN NIL

    
METHOD popupMenu_1(l_allBinaryGameCanvas) CLASS InGameMenuBehavior
        l_allBinaryGameCanvas:popupMenu2_0()
    RETURN NIL

    
METHOD closeMenu_1(l_allBinaryGameCanvas) CLASS InGameMenuBehavior
        l_allBinaryGameCanvas:closeMenu2_0()
    RETURN NIL



