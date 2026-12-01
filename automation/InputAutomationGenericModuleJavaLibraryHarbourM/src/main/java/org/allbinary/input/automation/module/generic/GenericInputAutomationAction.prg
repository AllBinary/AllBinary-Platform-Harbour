// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.generic
#include "hbclass.ch"

CREATE CLASS GenericInputAutomationAction INHERIT JObject
   MESSAGE initFields_GenericInputAutomationAction METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_GenericInputAutomationAction_0 METHOD jm2()
   METHOD test_0()
   METHOD getInputRobotInterfaceArray_0()
ENDCLASS

CREATE CLASS GenericInputAutomationAction_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GenericInputAutomationAction_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GenericInputAutomationAction_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GenericInputAutomationAction_jstatics
   RETURN Self

METHOD jm1() CLASS GenericInputAutomationAction
   GenericInputAutomationAction_jcls()
   RETURN Self

METHOD jifaces() CLASS GenericInputAutomationAction
   RETURN " InputAutomationActionInterface " + ::JObject:jifaces()

    
METHOD jm2() CLASS GenericInputAutomationAction
   ::JObject:jinit_JObject_0()
   ::initFields_GenericInputAutomationAction()
   RETURN Self

    
METHOD test_0() CLASS GenericInputAutomationAction
    RETURN NIL

    
METHOD getInputRobotInterfaceArray_0() CLASS GenericInputAutomationAction
        RETURN NIL



