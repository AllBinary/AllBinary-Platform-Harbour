// Generated Code Do Not Modify
// package org.allbinary.game.ai
#include "hbclass.ch"

CREATE CLASS ArtificialIntelligenceInterfaceF_a38fa465ea INHERIT JObject
   MESSAGE jinit_ArtificialIntelligenceInte_a92c8c5a56 METHOD jm1()
   METHOD getInstance_3(l_hashtable, l_ownerLayerInterface, l_gameInput)
ENDCLASS

CREATE CLASS ArtificialIntelligenceInterfaceF_a38fa465ea_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ArtificialIntelligenceInterfaceF_a38fa465ea_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ArtificialIntelligenceInterfaceF_a38fa465ea_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ArtificialIntelligenceInterfaceF_a38fa465ea_jstatics
   RETURN Self

METHOD jm1() CLASS ArtificialIntelligenceInterfaceF_a38fa465ea
   RETURN Self

    
METHOD getInstance_3(l_hashtable, l_ownerLayerInterface, l_gameInput) CLASS ArtificialIntelligenceInterfaceF_a38fa465ea
   Break( JR_AbstractMethod( "getInstance" ) )
   RETURN NIL



