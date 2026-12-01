// Generated Code Do Not Modify
// package bundle.input.automation.module
#include "hbclass.ch"

CREATE CLASS InputAutomationModuleServiceInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_InputAutomationModuleServi_dec635eb38 METHOD jm1()
   MESSAGE getInputAutomationModuleInterfaceArray_0 METHOD jm2()
ENDCLASS

CREATE CLASS InputAutomationModuleServiceInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InputAutomationModuleServiceInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputAutomationModuleServiceInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputAutomationModuleServiceInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS InputAutomationModuleServiceInterface
   RETURN " OSGIServiceInterface " + ::JObject:jifaces()

METHOD jm1() CLASS InputAutomationModuleServiceInterface
   RETURN Self

    
METHOD jm2() CLASS InputAutomationModuleServiceInterface
   Break( JR_AbstractMethod( "getInputAutomationModuleInterfaceArray" ) )
   RETURN NIL



