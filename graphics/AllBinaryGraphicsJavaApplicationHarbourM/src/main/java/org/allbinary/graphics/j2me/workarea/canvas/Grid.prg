// Generated Code Do Not Modify
// package org.allbinary.graphics.j2me.workarea.canvas
#include "hbclass.ch"

CREATE CLASS Grid INHERIT JObject
   VAR f_grid
   VAR f_isGridOn INIT .F.
   VAR f_isGridPossible INIT .F.
   VAR f_zoom INIT 0
   VAR f_isChanged INIT .F.
   METHOD initFields_Grid()
   METHOD jinit_Grid_0()
   METHOD jinit_Grid_1(l_grid)
   METHOD isGridOn_0()
   METHOD isGridPossible_0()
   METHOD getGrid_0()
   METHOD getZoom_0()
   METHOD showGrid_1(l_value)
   METHOD setZoom_1(l_zoom)
ENDCLASS

CREATE CLASS Grid_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Grid_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Grid_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Grid_jstatics
   RETURN Self

METHOD initFields_Grid() CLASS Grid
   Grid_jcls()
    ::f_isGridOn := .T.
    ::f_isGridPossible := .F.
    ::f_zoom := 3
    ::f_isChanged := .T.
   RETURN Self

    
METHOD jinit_Grid_0() CLASS Grid
   ::JObject:jinit_JObject_0()
   ::initFields_Grid()
   RETURN Self

    
METHOD jinit_Grid_1(l_grid) CLASS Grid
   ::JObject:jinit_JObject_0()
   ::initFields_Grid()
        Self:f_grid := l_grid:f_grid
        ::showGrid_1( l_grid:f_isGridOn )
        Self:f_isGridPossible := l_grid:f_isGridPossible
        ::setZoom_1( l_grid:getZoom_0() )
   RETURN Self

    
METHOD isGridOn_0() CLASS Grid
        RETURN Self:f_isGridOn

    
METHOD isGridPossible_0() CLASS Grid
        RETURN Self:f_isGridPossible

    
METHOD getGrid_0() CLASS Grid
        RETURN Self:f_grid

    
METHOD getZoom_0() CLASS Grid
        RETURN Self:f_zoom

    
METHOD showGrid_1(l_value) CLASS Grid
        Self:f_isGridOn := l_value
    RETURN NIL

    
METHOD setZoom_1(l_zoom) CLASS Grid
        Self:f_zoom := l_zoom
        IF ( Self:f_zoom < 1 )
            l_zoom := 1
        ENDIF
        Self:f_isChanged := .T.
    RETURN NIL



