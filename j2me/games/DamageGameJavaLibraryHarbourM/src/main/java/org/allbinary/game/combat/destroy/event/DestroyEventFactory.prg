// Generated Code Do Not Modify
// package org.allbinary.game.combat.destroy.event
#include "hbclass.ch"

CREATE CLASS DestroyEventFactory INHERIT JObject
   VAR f_combatGameCanvas
   METHOD initFields_DestroyEventFactory()
   METHOD jifaces()
   METHOD jinit_DestroyEventFactory_1(l_combatGameCanvas)
   METHOD getInstance_0()
ENDCLASS

CREATE CLASS DestroyEventFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DestroyEventFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DestroyEventFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DestroyEventFactory_jstatics
   RETURN Self

METHOD initFields_DestroyEventFactory() CLASS DestroyEventFactory
   DestroyEventFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS DestroyEventFactory
   RETURN " AllBinaryEventObjectFactoryInterface " + ::JObject:jifaces()

    
METHOD jinit_DestroyEventFactory_1(l_combatGameCanvas) CLASS DestroyEventFactory
   ::JObject:jinit_JObject_0()
   ::initFields_DestroyEventFactory()
        Self:f_combatGameCanvas := l_combatGameCanvas
   RETURN Self

    
METHOD getInstance_0() CLASS DestroyEventFactory
        RETURN DestroyedEvent():jinit_DestroyedEvent_1( Self:f_combatGameCanvas )



