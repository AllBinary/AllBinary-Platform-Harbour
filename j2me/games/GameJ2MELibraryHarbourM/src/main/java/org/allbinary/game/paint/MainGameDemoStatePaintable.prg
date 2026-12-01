// Generated Code Do Not Modify
// package org.allbinary.game.paint
#include "hbclass.ch"

CREATE CLASS MainGameDemoStatePaintable INHERIT Paintable
   VAR f_ownershipPaintableInterface
   VAR f_menuPaintableInterface
   MESSAGE initFields_MainGameDemoStatePaintable METHOD jm1()
   METHOD jinit_MainGameDemoStatePaintable_2(l_ownershipPaintableInterface, l_menuPaintableInterface)
   METHOD paint_1(l_graphics)
   METHOD getOwnershipPaintableInterface_0()
   METHOD getMenuPaintableInterface_0()
ENDCLASS

CREATE CLASS MainGameDemoStatePaintable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MainGameDemoStatePaintable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MainGameDemoStatePaintable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MainGameDemoStatePaintable_jstatics
   RETURN Self

METHOD jm1() CLASS MainGameDemoStatePaintable
   MainGameDemoStatePaintable_jcls()
   RETURN Self

    
METHOD jinit_MainGameDemoStatePaintable_2(l_ownershipPaintableInterface, l_menuPaintableInterface) CLASS MainGameDemoStatePaintable
   ::Paintable:jinit_Paintable_0()
   ::initFields_MainGameDemoStatePaintable()
        Self:f_ownershipPaintableInterface := l_ownershipPaintableInterface
        Self:f_menuPaintableInterface := l_menuPaintableInterface
   RETURN Self

    
METHOD paint_1(l_graphics) CLASS MainGameDemoStatePaintable
        Self:f_menuPaintableInterface:paint_1( l_graphics )
        Self:f_ownershipPaintableInterface:paint_1( l_graphics )
    RETURN NIL

    
METHOD getOwnershipPaintableInterface_0() CLASS MainGameDemoStatePaintable
        RETURN Self:f_ownershipPaintableInterface

    
METHOD getMenuPaintableInterface_0() CLASS MainGameDemoStatePaintable
        RETURN Self:f_menuPaintableInterface



