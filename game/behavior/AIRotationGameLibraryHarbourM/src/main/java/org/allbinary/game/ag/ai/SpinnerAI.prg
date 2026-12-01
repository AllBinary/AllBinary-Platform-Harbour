// Generated Code Do Not Modify
// package org.allbinary.game.ag.ai
#include "hbclass.ch"

CREATE CLASS SpinnerAI INHERIT BasicAI
   VAR f_isEven INIT .F.
   VAR f_direction
   METHOD initFields_SpinnerAI()
   METHOD jinit_SpinnerAI_3(l_direction, l_ownerLayerInterface, l_gameInput)
   METHOD processAI_1(l_allBinaryLayerManager)
ENDCLASS

CREATE CLASS SpinnerAI_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SpinnerAI_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SpinnerAI_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SpinnerAI_jstatics
   RETURN Self

METHOD initFields_SpinnerAI() CLASS SpinnerAI
   SpinnerAI_jcls()
   RETURN Self

    
METHOD jinit_SpinnerAI_3(l_direction, l_ownerLayerInterface, l_gameInput) CLASS SpinnerAI
        ::BasicAI:jinit_BasicAI_2( l_ownerLayerInterface, l_gameInput )
        ::initFields_SpinnerAI()
        Self:f_direction := l_direction
   RETURN Self

    
METHOD processAI_1(l_allBinaryLayerManager) CLASS SpinnerAI
        IF Self:f_isEven
            ::BasicAI:processKeyAI_1( Self:f_direction[ 1 ] )
            Self:f_isEven := .F.
        ELSE
            ::BasicAI:processKeyAI_1( Canvas_jcls():f_KEY_NUM1 )
            Self:f_isEven := .T.
        ENDIF
    RETURN NIL



