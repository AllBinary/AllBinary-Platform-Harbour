// Generated Code Do Not Modify
// package org.allbinary.graphics.j2me.workarea.tools
#include "hbclass.ch"

CREATE CLASS GraphicItemBuilder INHERIT JObject
   METHOD initFields_GraphicItemBuilder()
   METHOD jinit_GraphicItemBuilder_0()
ENDCLASS

CREATE CLASS GraphicItemBuilder_jstatics
   METHOD jclinit()
   METHOD getInstance_1(l_node)
ENDCLASS

FUNCTION GraphicItemBuilder_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GraphicItemBuilder_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GraphicItemBuilder_jstatics
   RETURN Self

METHOD initFields_GraphicItemBuilder() CLASS GraphicItemBuilder
   GraphicItemBuilder_jcls()
   RETURN Self

    
METHOD jinit_GraphicItemBuilder_0() CLASS GraphicItemBuilder
   ::JObject:jinit_JObject_0()
   ::initFields_GraphicItemBuilder()
   RETURN Self

    
METHOD getInstance_1(l_node) CLASS GraphicItemBuilder_jstatics
   LOCAL l_graphicItemName
        l_graphicItemName := l_node:getNodeName_0()
        IF ( l_graphicItemName:compareTo_1( PointsDomUtil_jcls():getInstance_0():f_LINES ) == 0 )
            RETURN LinesGraphicItem():jinit_LinesGraphicItem_1( l_node )
        ELSE
            Break( JR_Throwable( Exception():jinit_Exception_1( ( e"Graphic Item Does Not Exist: " + l_graphicItemName ) ) ) )
        ENDIF
    RETURN NIL



