// Generated Code Do Not Modify
// package org.allbinary.game.ag.ai
#include "hbclass.ch"

CREATE CLASS NullAI INHERIT ArtificialIntelligence
   METHOD initFields_NullAI()
   METHOD jinit_NullAI_0()
   METHOD processAI_1(l_allBinaryLayerManager)
ENDCLASS

CREATE CLASS NullAI_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NullAI_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullAI_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullAI_jstatics
   RETURN Self

METHOD initFields_NullAI() CLASS NullAI
   NullAI_jcls()
   RETURN Self

    
METHOD jinit_NullAI_0() CLASS NullAI
   ::ArtificialIntelligence:jinit_ArtificialIntelligence_0()
   ::initFields_NullAI()
   RETURN Self

    
METHOD processAI_1(l_allBinaryLayerManager) CLASS NullAI
    RETURN NIL



