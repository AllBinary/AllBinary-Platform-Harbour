// Generated Code Do Not Modify
// package bundle.input.automation.module
#include "hbclass.ch"

CREATE CLASS InputAutomationModuleService INHERIT JObject
   VAR f_inputAutomationModuleInterfaceArray
   MESSAGE initFields_InputAutomationModuleService METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_InputAutomationModuleService_1 METHOD jm2(l_inputAutomationModuleInterfaceArray)
   MESSAGE getInputAutomationModuleInterfaceArray_0 METHOD jm3()
   MESSAGE setInputAutomationModuleInterfaceArray_1 METHOD jm4(l_inputAutomationModuleInterfaceArray)
ENDCLASS

CREATE CLASS InputAutomationModuleService_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InputAutomationModuleService_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputAutomationModuleService_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputAutomationModuleService_jstatics
   RETURN Self

METHOD jm1() CLASS InputAutomationModuleService
   InputAutomationModuleService_jcls()
   RETURN Self

METHOD jifaces() CLASS InputAutomationModuleService
   RETURN " InputAutomationModuleServiceInterface " + ::JObject:jifaces()

    
METHOD jm2(l_inputAutomationModuleInterfaceArray) CLASS InputAutomationModuleService
   ::JObject:jinit_JObject_0()
   ::initFields_InputAutomationModuleService()
        ::setInputAutomationModuleInterfaceArray_1( l_inputAutomationModuleInterfaceArray )
   RETURN Self

    
METHOD jm3() CLASS InputAutomationModuleService
        RETURN Self:f_inputAutomationModuleInterfaceArray

    
METHOD jm4(l_inputAutomationModuleInterfaceArray) CLASS InputAutomationModuleService
        Self:f_inputAutomationModuleInterfaceArray := l_inputAutomationModuleInterfaceArray
    RETURN NIL



