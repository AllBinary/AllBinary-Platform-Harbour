// Generated Code Do Not Modify
// package org.allbinary.game.ag.ai
#include "hbclass.ch"

CREATE CLASS ReverseVelocityBoundsVisitor INHERIT JObject
   VAR f_logUtil
   VAR f_velocityInterface
   VAR f_layerInterface
   MESSAGE initFields_ReverseVelocityBoundsVisitor METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_ReverseVelocityBoundsVisitor_1 METHOD jm2(l_layerInterface)
   METHOD getX_0()
   METHOD getY_0()
   METHOD minX_0()
   METHOD maxX_0()
   METHOD minY_0()
   METHOD maxY_0()
ENDCLASS

CREATE CLASS ReverseVelocityBoundsVisitor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ReverseVelocityBoundsVisitor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ReverseVelocityBoundsVisitor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ReverseVelocityBoundsVisitor_jstatics
   RETURN Self

METHOD jm1() CLASS ReverseVelocityBoundsVisitor
   ReverseVelocityBoundsVisitor_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS ReverseVelocityBoundsVisitor
   RETURN " BoundsVisitorInterface " + ::JObject:jifaces()

    
METHOD jm2(l_layerInterface) CLASS ReverseVelocityBoundsVisitor
   LOCAL l_velocityInterfaceCompositeInterface
   ::JObject:jinit_JObject_0()
   ::initFields_ReverseVelocityBoundsVisitor()
        Self:f_layerInterface := l_layerInterface
        l_velocityInterfaceCompositeInterface := l_layerInterface
        Self:f_velocityInterface := l_velocityInterfaceCompositeInterface:getVelocityProperties_0()
   RETURN Self

    
METHOD getX_0() CLASS ReverseVelocityBoundsVisitor
        RETURN Self:f_layerInterface:getXP_0()

    
METHOD getY_0() CLASS ReverseVelocityBoundsVisitor
        RETURN Self:f_layerInterface:getYP_0()

    
METHOD minX_0() CLASS ReverseVelocityBoundsVisitor
        IF ( Self:f_velocityInterface:getVelocityXBasicDecimalP_0():getUnscaled_0() < 0 )
            Self:f_velocityInterface:getVelocityXBasicDecimalP_0():multiplyint_1( JR_I32( - ( 1 ) ) )
        ENDIF
    RETURN NIL

    
METHOD maxX_0() CLASS ReverseVelocityBoundsVisitor
        IF ( Self:f_velocityInterface:getVelocityXBasicDecimalP_0():getUnscaled_0() > 0 )
            Self:f_velocityInterface:getVelocityXBasicDecimalP_0():multiplyint_1( JR_I32( - ( 1 ) ) )
        ENDIF
    RETURN NIL

    
METHOD minY_0() CLASS ReverseVelocityBoundsVisitor
        IF ( Self:f_velocityInterface:getVelocityYBasicDecimalP_0():getUnscaled_0() < 0 )
            Self:f_velocityInterface:getVelocityYBasicDecimalP_0():multiplyint_1( JR_I32( - ( 1 ) ) )
        ENDIF
    RETURN NIL

    
METHOD maxY_0() CLASS ReverseVelocityBoundsVisitor
        IF ( Self:f_velocityInterface:getVelocityYBasicDecimalP_0():getUnscaled_0() > 0 )
            Self:f_velocityInterface:getVelocityYBasicDecimalP_0():multiplyint_1( JR_I32( - ( 1 ) ) )
        ENDIF
    RETURN NIL



