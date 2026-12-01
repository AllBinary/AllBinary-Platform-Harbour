// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS BufferedGameCanvasPaintHelper INHERIT ProcessPaintable
   VAR f_gameCanvas
   VAR f_offScreenImage
   VAR f_previousImage
   VAR f_circularIndexUtil
   VAR f_drawCircularIndexUtil
   VAR f_anchor INIT 0
   MESSAGE initFields_BufferedGameCanvasPaintHelper METHOD jm1()
   MESSAGE jinit_BufferedGameCanvasPaintHelper_1 METHOD jm2(l_gameCanvas)
   METHOD process_0()
   METHOD paint_1(l_graphics)
ENDCLASS

CREATE CLASS BufferedGameCanvasPaintHelper_jstatics
   VAR f_MAX_IMAGES INIT 4
   METHOD jclinit()
ENDCLASS

FUNCTION BufferedGameCanvasPaintHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BufferedGameCanvasPaintHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BufferedGameCanvasPaintHelper_jstatics
   RETURN Self

METHOD jm1() CLASS BufferedGameCanvasPaintHelper
   BufferedGameCanvasPaintHelper_jcls()
    ::f_gameCanvas := NullCanvas_jcls():f_NULL_CANVAS
    ::f_offScreenImage := JR_NewArray( BufferedGameCanvasPaintHelper_jcls():f_MAX_IMAGES, NIL )
    ::f_previousImage := NullImage_jcls():f_NULL_IMAGE
    ::f_circularIndexUtil := CircularIndexUtil_jcls():createInstance_1( BufferedGameCanvasPaintHelper_jcls():f_MAX_IMAGES )
    ::f_drawCircularIndexUtil := CircularIndexUtil_jcls():createInstanceAt_2( JR_I32( BufferedGameCanvasPaintHelper_jcls():f_MAX_IMAGES - 1 ), BufferedGameCanvasPaintHelper_jcls():f_MAX_IMAGES )
    ::f_anchor := Anchor_jcls():f_TOP_LEFT
   RETURN Self

    
METHOD jm2(l_gameCanvas) CLASS BufferedGameCanvasPaintHelper
   ::ProcessPaintable:jinit_ProcessPaintable_0()
   ::initFields_BufferedGameCanvasPaintHelper()
        Break( JR_Throwable( Exception():jinit_Exception_1( e"No Longer Used" ) ) )

    
METHOD process_0() CLASS BufferedGameCanvasPaintHelper
   LOCAL l_myCanvas
        l_myCanvas := (Self:f_gameCanvas)
        l_myCanvas:draw_1( Self:f_offScreenImage[ Self:f_circularIndexUtil:getIndex_0() + 1 ]:getGraphics_0() )
        Self:f_circularIndexUtil:next_0()
        Self:f_drawCircularIndexUtil:next_0()
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS BufferedGameCanvasPaintHelper
        Self:f_previousImage := Self:f_offScreenImage[ Self:f_drawCircularIndexUtil:getIndex_0() + 1 ]
        l_graphics:drawImage_4( Self:f_previousImage, 0, 0, Self:f_anchor )
    RETURN NIL



