// Generated Code Do Not Modify
// package org.allbinary.graphics.j2me.workarea.tools
#include "hbclass.ch"

CREATE CLASS LinesGraphicItemFactory INHERIT JObject
   METHOD initFields_LinesGraphicItemFactory()
   METHOD jifaces()
   METHOD jinit_LinesGraphicItemFactory_0()
   METHOD getInstance_1(l_canvasJPanel)
ENDCLASS

CREATE CLASS LinesGraphicItemFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LinesGraphicItemFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LinesGraphicItemFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LinesGraphicItemFactory_jstatics
   RETURN Self

METHOD initFields_LinesGraphicItemFactory() CLASS LinesGraphicItemFactory
   LinesGraphicItemFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS LinesGraphicItemFactory
   RETURN " GraphicsItemInterfaceFactoryInterface " + ::JObject:jifaces()

METHOD jinit_LinesGraphicItemFactory_0() CLASS LinesGraphicItemFactory
   ::JObject:jinit_JObject_0()
   ::initFields_LinesGraphicItemFactory()
   RETURN Self

    
METHOD getInstance_1(l_canvasJPanel) CLASS LinesGraphicItemFactory
        RETURN LinesGraphicItem():jinit_LinesGraphicItem_0()



