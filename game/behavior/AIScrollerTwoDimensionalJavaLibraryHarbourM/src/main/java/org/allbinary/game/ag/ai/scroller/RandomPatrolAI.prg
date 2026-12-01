// Generated Code Do Not Modify
// package org.allbinary.game.ag.ai.scroller
#include "hbclass.ch"

CREATE CLASS RandomPatrolAI INHERIT BasePatrolAI
   VAR f_changedDirection INIT .F.
   METHOD initFields_RandomPatrolAI()
   METHOD jinit_RandomPatrolAI_3(l_hashtable, l_ownerLayerInterface, l_gameInput)
   METHOD updateRandomDistance_0()
   METHOD processAI_1(l_allBinaryLayerManager)
   METHOD nextDirection_0()
ENDCLASS

CREATE CLASS RandomPatrolAI_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RandomPatrolAI_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RandomPatrolAI_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RandomPatrolAI_jstatics
   RETURN Self

METHOD initFields_RandomPatrolAI() CLASS RandomPatrolAI
   RandomPatrolAI_jcls()
    ::f_changedDirection := .T.
   RETURN Self

    
METHOD jinit_RandomPatrolAI_3(l_hashtable, l_ownerLayerInterface, l_gameInput) CLASS RandomPatrolAI
        ::BasePatrolAI:jinit_BasePatrolAI_3( l_hashtable, l_ownerLayerInterface, l_gameInput )
        ::initFields_RandomPatrolAI()
        ::updateRandomDistance_0()
   RETURN Self

    
METHOD updateRandomDistance_0() CLASS RandomPatrolAI
        Self:f_currentDistance := MyRandomFactory_jcls():getInstance_0():getAbsoluteNextInt_1( Self:f_maxDistance:intValue_0() )
    RETURN NIL

    
METHOD processAI_1(l_allBinaryLayerManager) CLASS RandomPatrolAI
        ::BasePatrolAI:update_0()
        ::BasePatrolAI:processKeyAI_1( Self:f_keyDirection )
        IF Self:f_changedDirection
            ::BasePatrolAI:processKeyAI_1( Canvas_jcls():f_KEY_NUM1 )
            ::updateRandomDistance_0()
            Self:f_changedDirection := .F.
        ENDIF
    RETURN NIL

    
METHOD nextDirection_0() CLASS RandomPatrolAI
        ::BasePatrolAI:nextDirection_0()
        Self:f_changedDirection := .T.
    RETURN NIL



