// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS DemoCanvasProgressUtil INHERIT JObject
   METHOD initFields_DemoCanvasProgressUtil()
   METHOD jinit_DemoCanvasProgressUtil_0()
ENDCLASS

CREATE CLASS DemoCanvasProgressUtil_jstatics
   METHOD jclinit()
   METHOD showProgress_1(l_demoCanvas)
   MESSAGE showProgressOptionallyInTheBackground_2 METHOD jm1(l_demoCanvas, l_background)
ENDCLASS

FUNCTION DemoCanvasProgressUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DemoCanvasProgressUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DemoCanvasProgressUtil_jstatics
   RETURN Self

METHOD initFields_DemoCanvasProgressUtil() CLASS DemoCanvasProgressUtil
   DemoCanvasProgressUtil_jcls()
   RETURN Self

METHOD jinit_DemoCanvasProgressUtil_0() CLASS DemoCanvasProgressUtil
   ::JObject:jinit_JObject_0()
   ::initFields_DemoCanvasProgressUtil()
   RETURN Self

    
METHOD showProgress_1(l_demoCanvas) CLASS DemoCanvasProgressUtil_jstatics
        DemoCanvasProgressUtil_jcls():showProgressOptionallyInTheBackground_2( l_demoCanvas, .F. )
    RETURN NIL

    
METHOD jm1(l_demoCanvas, l_background) CLASS DemoCanvasProgressUtil_jstatics
   LOCAL l_progressCanvas, l_paintableArray
        l_progressCanvas := ProgressCanvasFactory_jcls():getInstance_0()
        l_progressCanvas:startBackground_1( l_background )
        l_paintableArray := JR_NewArray( 2, NIL )
        l_paintableArray[ 1 ] := l_progressCanvas
        l_paintableArray[ 2 ] := l_demoCanvas:getDefaultPaintableInterface_0()
        l_demoCanvas:setDefaultPaintableInterface_1( PaintableComposite():jinit_PaintableComposite_1( l_paintableArray ) )
        l_demoCanvas:setPaintableInterface_1( l_demoCanvas:getDefaultPaintableInterface_0() )
    RETURN NIL



