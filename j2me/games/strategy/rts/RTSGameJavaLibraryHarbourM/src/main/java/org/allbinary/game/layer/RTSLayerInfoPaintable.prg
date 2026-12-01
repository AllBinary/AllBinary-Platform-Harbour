// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS RTSLayerInfoPaintable INHERIT InitUpdatePaintable
   VAR f_initUpdatePaintable
   METHOD initFields_RTSLayerInfoPaintable()
   METHOD jinit_RTSLayerInfoPaintable_0()
   METHOD update_0()
   METHOD paint_1(l_graphics)
   METHOD updateRTSLayerInfoInit_1(l_hudPaintable)
   METHOD updateRTSLayerInfoSelection_1(l_hudPaintable)
ENDCLASS

CREATE CLASS RTSLayerInfoPaintable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RTSLayerInfoPaintable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RTSLayerInfoPaintable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RTSLayerInfoPaintable_jstatics
   RETURN Self

METHOD initFields_RTSLayerInfoPaintable() CLASS RTSLayerInfoPaintable
   RTSLayerInfoPaintable_jcls()
    ::f_initUpdatePaintable := NullInitUpdatePaintable_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_RTSLayerInfoPaintable_0() CLASS RTSLayerInfoPaintable
   ::InitUpdatePaintable:jinit_InitUpdatePaintable_0()
   ::initFields_RTSLayerInfoPaintable()
   RETURN Self

    
METHOD update_0() CLASS RTSLayerInfoPaintable
        Self:f_initUpdatePaintable:update_0()
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS RTSLayerInfoPaintable
        Self:f_initUpdatePaintable:paint_1( l_graphics )
    RETURN NIL

    
METHOD updateRTSLayerInfoInit_1(l_hudPaintable) CLASS RTSLayerInfoPaintable
        Self:f_initUpdatePaintable := l_hudPaintable
    RETURN NIL

    
METHOD updateRTSLayerInfoSelection_1(l_hudPaintable) CLASS RTSLayerInfoPaintable
        l_hudPaintable:updateSelectionInfo_0()
        Self:f_initUpdatePaintable := l_hudPaintable
    RETURN NIL



