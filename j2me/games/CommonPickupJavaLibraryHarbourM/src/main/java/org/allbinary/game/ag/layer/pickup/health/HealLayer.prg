// Generated Code Do Not Modify
// package org.allbinary.game.ag.layer.pickup.health
#include "hbclass.ch"

CREATE CLASS HealLayer INHERIT AllBinaryLayer
   METHOD initFields_HealLayer()
   METHOD jifaces()
   METHOD jinit_HealLayer_0()
   METHOD paint_1(l_graphics)
   METHOD visit_1(l_healthInterface)
ENDCLASS

CREATE CLASS HealLayer_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HealLayer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HealLayer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HealLayer_jstatics
   RETURN Self

METHOD initFields_HealLayer() CLASS HealLayer
   HealLayer_jcls()
   RETURN Self

METHOD jifaces() CLASS HealLayer
   RETURN " HealthVisitorInterface " + ::AllBinaryLayer:jifaces()

    
METHOD jinit_HealLayer_0() CLASS HealLayer
        ::AllBinaryLayer:jinit_AllBinaryLayer_3( StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Rectangle():jinit_Rectangle_3( PointFactory_jcls():getInstance_0():f_ZERO_ZERO, 0, 0 ), ViewPosition_jcls():getInstanceD_0() )
        ::initFields_HealLayer()
   RETURN Self

    
METHOD paint_1(l_graphics) CLASS HealLayer
    RETURN NIL

    
METHOD visit_1(l_healthInterface) CLASS HealLayer
        IF l_healthInterface:isAlive_0()
            l_healthInterface:healMax_0()
        ELSE
            Self:f_logUtil:putF_3( e"Heal attempt on dead: Does not currently occur", Self, e"visit" )
        ENDIF
    RETURN NIL



