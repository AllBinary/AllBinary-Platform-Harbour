// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.game
#include "hbclass.ch"

CREATE CLASS BasicGameInputAutomationActionInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_BasicGameInputAutomationAc_77d5817549 METHOD jm1()
   METHOD attack_1(l_rectangle)
   METHOD target_1(l_rectangle)
ENDCLASS

CREATE CLASS BasicGameInputAutomationActionInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicGameInputAutomationActionInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicGameInputAutomationActionInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicGameInputAutomationActionInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS BasicGameInputAutomationActionInterface
   RETURN " InputAutomationActionInterface " + ::JObject:jifaces()

METHOD jm1() CLASS BasicGameInputAutomationActionInterface
   RETURN Self

    
METHOD attack_1(l_rectangle) CLASS BasicGameInputAutomationActionInterface
   Break( JR_AbstractMethod( "attack" ) )
   RETURN NIL

    
METHOD target_1(l_rectangle) CLASS BasicGameInputAutomationActionInterface
   Break( JR_AbstractMethod( "target" ) )
   RETURN NIL



