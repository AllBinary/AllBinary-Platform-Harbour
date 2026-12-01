// Generated Code Do Not Modify
// package bundle.input.automation.robot
#include "hbclass.ch"

CREATE CLASS InputAutomationRobotChangeListener INHERIT JObject
   MESSAGE jinit_InputAutomationRobotChangeListener_0 METHOD jm1()
   METHOD onAdd_1(l_inputAutomationRobotChangeEvent)
   METHOD onRemove_1(l_inputAutomationRobotChangeEvent)
ENDCLASS

CREATE CLASS InputAutomationRobotChangeListener_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InputAutomationRobotChangeListener_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputAutomationRobotChangeListener_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputAutomationRobotChangeListener_jstatics
   RETURN Self

METHOD jm1() CLASS InputAutomationRobotChangeListener
   RETURN Self

    
METHOD onAdd_1(l_inputAutomationRobotChangeEvent) CLASS InputAutomationRobotChangeListener
   Break( JR_AbstractMethod( "onAdd" ) )
   RETURN NIL

    
METHOD onRemove_1(l_inputAutomationRobotChangeEvent) CLASS InputAutomationRobotChangeListener
   Break( JR_AbstractMethod( "onRemove" ) )
   RETURN NIL



