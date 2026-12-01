// Generated Code Do Not Modify
// package org.allbinary.game.ag.layer.pickup.life
#include "hbclass.ch"

CREATE CLASS LifeLayer INHERIT AllBinaryLayer
   METHOD initFields_LifeLayer()
   METHOD jifaces()
   METHOD jinit_LifeLayer_0()
   METHOD paint_1(l_graphics)
   METHOD visit_1(l_lifeInterface)
ENDCLASS

CREATE CLASS LifeLayer_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LifeLayer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LifeLayer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LifeLayer_jstatics
   RETURN Self

METHOD initFields_LifeLayer() CLASS LifeLayer
   LifeLayer_jcls()
   RETURN Self

METHOD jifaces() CLASS LifeLayer
   RETURN " LifeVisitorInterface " + ::AllBinaryLayer:jifaces()

    
METHOD jinit_LifeLayer_0() CLASS LifeLayer
        ::AllBinaryLayer:jinit_AllBinaryLayer_3( StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Rectangle():jinit_Rectangle_3( PointFactory_jcls():getInstance_0():f_ZERO_ZERO, 0, 0 ), ViewPosition_jcls():getInstanceD_0() )
        ::initFields_LifeLayer()
   RETURN Self

    
METHOD paint_1(l_graphics) CLASS LifeLayer
    RETURN NIL

    
METHOD visit_1(l_lifeInterface) CLASS LifeLayer
        l_lifeInterface:add_1( JR_I16( 1 ) )
    RETURN NIL



