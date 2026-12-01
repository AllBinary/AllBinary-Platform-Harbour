// Generated Code Do Not Modify
// package org.allbinary.game.ag.ai
#include "hbclass.ch"

CREATE CLASS UpDownVectorAI INHERIT BasicAI
   VAR f_velocityInterface
   VAR f_index INIT 0
   METHOD initFields_UpDownVectorAI()
   METHOD jinit_UpDownVectorAI_2(l_ownerLayerInterface, l_gameInput)
   METHOD processAI_1(l_allBinaryLayerManager)
ENDCLASS

CREATE CLASS UpDownVectorAI_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UpDownVectorAI_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UpDownVectorAI_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UpDownVectorAI_jstatics
   RETURN Self

METHOD initFields_UpDownVectorAI() CLASS UpDownVectorAI
   UpDownVectorAI_jcls()
    ::f_index := 0
   RETURN Self

    
METHOD jinit_UpDownVectorAI_2(l_ownerLayerInterface, l_gameInput) CLASS UpDownVectorAI
   LOCAL l_velocityInterfaceCompositeInterface
        ::BasicAI:jinit_BasicAI_2( l_ownerLayerInterface, l_gameInput )
        ::initFields_UpDownVectorAI()
        l_velocityInterfaceCompositeInterface := ::getOwnerLayerInterface_0()
        Self:f_velocityInterface := l_velocityInterfaceCompositeInterface:getVelocityProperties_0()
        Self:f_velocityInterface:getVelocityYBasicDecimalP_0():setint_1( 0 )
   RETURN Self

    
METHOD processAI_1(l_allBinaryLayerManager) CLASS UpDownVectorAI
   LOCAL l_y, l_basicDecimal
        l_y := JR_I32( ::getOwnerLayerInterface_0():getHeight_0() * 270 )
        IF ( Self:f_index < 5 )
            l_basicDecimal := Self:f_velocityInterface:getVelocityYBasicDecimalP_0()
            l_basicDecimal:setint_1( 0 )
            l_basicDecimal:addint_1( l_y )
            Self:f_index++
        ELSEIF ( Self:f_index < 10 )
            l_basicDecimal := Self:f_velocityInterface:getVelocityYBasicDecimalP_0()
            l_basicDecimal:setint_1( 0 )
            l_basicDecimal:subtractint_1( l_y )
            Self:f_index++
        ELSE
            Self:f_index := 0
            ::processAI_1( l_allBinaryLayerManager )
        ENDIF
    RETURN NIL



