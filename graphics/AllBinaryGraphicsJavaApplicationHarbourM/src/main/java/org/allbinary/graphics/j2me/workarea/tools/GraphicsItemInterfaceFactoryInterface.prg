// Generated Code Do Not Modify
// package org.allbinary.graphics.j2me.workarea.tools
#include "hbclass.ch"

CREATE CLASS GraphicsItemInterfaceFactoryInterface INHERIT JObject
   MESSAGE jinit_GraphicsItemInterfaceFacto_cbae490691 METHOD jm1()
   METHOD getInstance_1(l_canvasJPanel)
ENDCLASS

CREATE CLASS GraphicsItemInterfaceFactoryInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GraphicsItemInterfaceFactoryInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GraphicsItemInterfaceFactoryInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GraphicsItemInterfaceFactoryInterface_jstatics
   RETURN Self

METHOD jm1() CLASS GraphicsItemInterfaceFactoryInterface
   RETURN Self

    
METHOD getInstance_1(l_canvasJPanel) CLASS GraphicsItemInterfaceFactoryInterface
   Break( JR_AbstractMethod( "getInstance" ) )
   RETURN NIL



