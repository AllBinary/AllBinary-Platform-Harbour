// Generated Code Do Not Modify
// package org.allbinary.graphics.j2me.workarea.tools
#include "hbclass.ch"

CREATE CLASS SelectionToolFactory INHERIT JObject
   METHOD initFields_SelectionToolFactory()
   METHOD jifaces()
   METHOD jinit_SelectionToolFactory_0()
   METHOD getInstance_1(l_canvasJPanel)
ENDCLASS

CREATE CLASS SelectionToolFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SelectionToolFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SelectionToolFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SelectionToolFactory_jstatics
   RETURN Self

METHOD initFields_SelectionToolFactory() CLASS SelectionToolFactory
   SelectionToolFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS SelectionToolFactory
   RETURN " GraphicsItemInterfaceFactoryInterface " + ::JObject:jifaces()

METHOD jinit_SelectionToolFactory_0() CLASS SelectionToolFactory
   ::JObject:jinit_JObject_0()
   ::initFields_SelectionToolFactory()
   RETURN Self

    
METHOD getInstance_1(l_canvasJPanel) CLASS SelectionToolFactory
        RETURN SelectionTool():jinit_SelectionTool_1( l_canvasJPanel )



