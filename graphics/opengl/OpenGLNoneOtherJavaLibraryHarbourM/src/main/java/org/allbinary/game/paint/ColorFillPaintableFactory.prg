// Generated Code Do Not Modify
// package org.allbinary.game.paint
#include "hbclass.ch"

CREATE CLASS ColorFillPaintableFactory INHERIT JObject
   METHOD initFields_ColorFillPaintableFactory()
   METHOD jinit_ColorFillPaintableFactory_0()
   METHOD getInstance_2(l_basicColor, l_forThreedCanvas)
ENDCLASS

CREATE CLASS ColorFillPaintableFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ColorFillPaintableFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ColorFillPaintableFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ColorFillPaintableFactory_jstatics
    ::f_instance := ColorFillPaintableFactory():jinit_ColorFillPaintableFactory_0()
   RETURN Self

METHOD initFields_ColorFillPaintableFactory() CLASS ColorFillPaintableFactory
   ColorFillPaintableFactory_jcls()
   RETURN Self

METHOD jinit_ColorFillPaintableFactory_0() CLASS ColorFillPaintableFactory
   ::JObject:jinit_JObject_0()
   ::initFields_ColorFillPaintableFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS ColorFillPaintableFactory_jstatics
        RETURN ColorFillPaintableFactory_jcls():f_instance

    
METHOD getInstance_2(l_basicColor, l_forThreedCanvas) CLASS ColorFillPaintableFactory
   LOCAL l_operatingSystem
        l_operatingSystem := OperatingSystemFactory_jcls():getInstance_0():getOperatingSystemInstance_0()
        IF l_operatingSystem:isOverScan_0()
            RETURN OverScanColorFillPaintable():jinit_OverScanColorFillPaintable_1( l_basicColor )
        ELSE
            RETURN ColorFillPaintable():jinit_ColorFillPaintable_1( l_basicColor )
        ENDIF
    RETURN NIL



