// Generated Code Do Not Modify
// package org.allbinary.input.automation.actions.script.condition.processors.input
#include "hbclass.ch"

CREATE CLASS InputAutomationTypeDefaultComboB_cbe420ea69 INHERIT JObject
   MESSAGE initFields_InputAutomationTypeDe_578790e615 METHOD jm1()
   MESSAGE jinit_InputAutomationTypeDefault_9a6fb4713f METHOD jm2()
ENDCLASS

CREATE CLASS InputAutomationTypeDefaultComboB_cbe420ea69_jstatics
   METHOD jclinit()
   MESSAGE getInstance_0 METHOD jm1()
ENDCLASS

FUNCTION InputAutomationTypeDefaultComboB_cbe420ea69_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputAutomationTypeDefaultComboB_cbe420ea69_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputAutomationTypeDefaultComboB_cbe420ea69_jstatics
   RETURN Self

METHOD jm1() CLASS InputAutomationTypeDefaultComboB_cbe420ea69
   InputAutomationTypeDefaultComboB_cbe420ea69_jcls()
   RETURN Self

    
METHOD jm2() CLASS InputAutomationTypeDefaultComboB_cbe420ea69
   ::JObject:jinit_JObject_0()
   ::initFields_InputAutomationTypeDe_578790e615()
   RETURN Self

    
METHOD jm1() CLASS InputAutomationTypeDefaultComboB_cbe420ea69_jstatics
   LOCAL l_defaultComboBoxModel, l_set, l_nameArray, l_size, l_index, jvforN67205
        l_defaultComboBoxModel := DefaultComboBoxModel():jinit_DefaultComboBoxModel_0()
        l_set := InputRobotFactory_jcls():getInstance_0():get_0():keySet_0()
        l_nameArray := l_set:toArray_0()
        l_size := Len( l_nameArray )
        l_index := 0
        jvforN67205 := .T.
        DO WHILE IIF( jvforN67205, ( jvforN67205 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_defaultComboBoxModel:addElement_1( l_nameArray[ l_index + 1 ] )
        ENDDO
        RETURN l_defaultComboBoxModel



