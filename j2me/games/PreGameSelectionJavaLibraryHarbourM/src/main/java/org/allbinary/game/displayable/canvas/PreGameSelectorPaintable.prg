// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS PreGameSelectorPaintable INHERIT InitUpdatePaintable
   VAR f_title
   VAR f_canvasDrawLineString
   VAR f_preGameScrollSelectionForm
   METHOD initFields_PreGameSelectorPaintable()
   METHOD jinit_PreGameSelectorPaintable_2(l_title, l_preGameScrollSelectionForm)
   METHOD update_0()
   METHOD paint_1(l_graphics)
   METHOD getPreGameSelectionForm_0()
ENDCLASS

CREATE CLASS PreGameSelectorPaintable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PreGameSelectorPaintable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PreGameSelectorPaintable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PreGameSelectorPaintable_jstatics
   RETURN Self

METHOD initFields_PreGameSelectorPaintable() CLASS PreGameSelectorPaintable
   PreGameSelectorPaintable_jcls()
   RETURN Self

    
METHOD jinit_PreGameSelectorPaintable_2(l_title, l_preGameScrollSelectionForm) CLASS PreGameSelectorPaintable
   LOCAL l_displayInfo
   ::InitUpdatePaintable:jinit_InitUpdatePaintable_0()
   ::initFields_PreGameSelectorPaintable()
        Self:f_title := l_title
        l_displayInfo := DisplayInfoSingleton_jcls():getInstance_0()
        Self:f_canvasDrawLineString := CanvasDrawLineString():jinit_CanvasDrawLineString_2( l_displayInfo:getLastHalfWidth_0(), 0 )
        Self:f_preGameScrollSelectionForm := l_preGameScrollSelectionForm
   RETURN Self

    
METHOD update_0() CLASS PreGameSelectorPaintable
   LOCAL l_displayInfo
        l_displayInfo := DisplayInfoSingleton_jcls():getInstance_0()
        Self:f_canvasDrawLineString := CanvasDrawLineString():jinit_CanvasDrawLineString_2( l_displayInfo:getLastHalfWidth_0(), 0 )
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS PreGameSelectorPaintable
        l_graphics:setColor_1( BasicColorFactory_jcls():getInstance_0():f_WHITE:intValue_0() )
        Self:f_canvasDrawLineString:paint_3( l_graphics, ::f_title, 0 )
        ::getPreGameSelectionForm_0():paint_1( l_graphics )
    RETURN NIL

    
METHOD getPreGameSelectionForm_0() CLASS PreGameSelectorPaintable
        RETURN Self:f_preGameScrollSelectionForm



