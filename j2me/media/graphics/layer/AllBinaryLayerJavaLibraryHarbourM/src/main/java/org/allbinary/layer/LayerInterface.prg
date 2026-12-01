// Generated Code Do Not Modify
// package org.allbinary.layer
#include "hbclass.ch"

CREATE CLASS LayerInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_LayerInterface_0()
   METHOD getHeight_0()
   METHOD getWidth_0()
   METHOD getHalfHeight_0()
   METHOD getHalfWidth_0()
   METHOD getXP_0()
   METHOD getYP_0()
   METHOD getZP_0()
   METHOD getX2_0()
   METHOD getY2_0()
   METHOD getZ2_0()
   METHOD isVisible_0()
   METHOD moveDXYZ_3(l_dx, l_dy, l_dz)
   METHOD setVisible_1(l_visible)
   METHOD implmentsTickableInterface_0()
   METHOD implmentsCollidableInterface_0()
   METHOD implmentsGameInputInterface_0()
   METHOD implmentsArtificialIntelligenceC_16872615ec()
   METHOD getType_0()
ENDCLASS

CREATE CLASS LayerInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LayerInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LayerInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LayerInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS LayerInterface
   RETURN " NamedInterface PaintableInterface GroupInterfaceCompositeInterface PositionInterface " + ::JObject:jifaces()

METHOD jinit_LayerInterface_0() CLASS LayerInterface
   RETURN Self

    
METHOD getHeight_0() CLASS LayerInterface
   Break( JR_AbstractMethod( "getHeight" ) )
   RETURN NIL

    
METHOD getWidth_0() CLASS LayerInterface
   Break( JR_AbstractMethod( "getWidth" ) )
   RETURN NIL

    
METHOD getHalfHeight_0() CLASS LayerInterface
   Break( JR_AbstractMethod( "getHalfHeight" ) )
   RETURN NIL

    
METHOD getHalfWidth_0() CLASS LayerInterface
   Break( JR_AbstractMethod( "getHalfWidth" ) )
   RETURN NIL

    
METHOD getXP_0() CLASS LayerInterface
   Break( JR_AbstractMethod( "getXP" ) )
   RETURN NIL

    
METHOD getYP_0() CLASS LayerInterface
   Break( JR_AbstractMethod( "getYP" ) )
   RETURN NIL

    
METHOD getZP_0() CLASS LayerInterface
   Break( JR_AbstractMethod( "getZP" ) )
   RETURN NIL

    
METHOD getX2_0() CLASS LayerInterface
   Break( JR_AbstractMethod( "getX2" ) )
   RETURN NIL

    
METHOD getY2_0() CLASS LayerInterface
   Break( JR_AbstractMethod( "getY2" ) )
   RETURN NIL

    
METHOD getZ2_0() CLASS LayerInterface
   Break( JR_AbstractMethod( "getZ2" ) )
   RETURN NIL

    
METHOD isVisible_0() CLASS LayerInterface
   Break( JR_AbstractMethod( "isVisible" ) )
   RETURN NIL

    
METHOD moveDXYZ_3(l_dx, l_dy, l_dz) CLASS LayerInterface
   Break( JR_AbstractMethod( "moveDXYZ" ) )
   RETURN NIL

    
METHOD setVisible_1(l_visible) CLASS LayerInterface
   Break( JR_AbstractMethod( "setVisible" ) )
   RETURN NIL

    
METHOD implmentsTickableInterface_0() CLASS LayerInterface
   Break( JR_AbstractMethod( "implmentsTickableInterface" ) )
   RETURN NIL

    
METHOD implmentsCollidableInterface_0() CLASS LayerInterface
   Break( JR_AbstractMethod( "implmentsCollidableInterface" ) )
   RETURN NIL

    
METHOD implmentsGameInputInterface_0() CLASS LayerInterface
   Break( JR_AbstractMethod( "implmentsGameInputInterface" ) )
   RETURN NIL

    
METHOD implmentsArtificialIntelligenceC_16872615ec() CLASS LayerInterface
   Break( JR_AbstractMethod( "implmentsArtificialIntelligenceC_5f64095cfb" ) )
   RETURN NIL

    
METHOD getType_0() CLASS LayerInterface
   Break( JR_AbstractMethod( "getType" ) )
   RETURN NIL



