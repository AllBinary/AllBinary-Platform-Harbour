// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.osgi
#include "hbclass.ch"

CREATE CLASS InputAutomationModuleOSGIServiceVisitor INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   MESSAGE initFields_InputAutomationModule_b7db6c8a9b METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_InputAutomationModuleOSGIS_5b39ca18f3 METHOD jm2()
   METHOD visit_1_Any(l_anyType)
   MESSAGE visit_1_OSGIServiceInterface METHOD jm3(l_osgiServiceInterface)
   METHOD visit_1(a1)
ENDCLASS

CREATE CLASS InputAutomationModuleOSGIServiceVisitor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InputAutomationModuleOSGIServiceVisitor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputAutomationModuleOSGIServiceVisitor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputAutomationModuleOSGIServiceVisitor_jstatics
   RETURN Self

METHOD jm1() CLASS InputAutomationModuleOSGIServiceVisitor
   InputAutomationModuleOSGIServiceVisitor_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS InputAutomationModuleOSGIServiceVisitor
   RETURN " OSGIServiceVisitorInterface " + ::JObject:jifaces()

    
METHOD jm2() CLASS InputAutomationModuleOSGIServiceVisitor
   ::JObject:jinit_JObject_0()
   ::initFields_InputAutomationModule_b7db6c8a9b()
   RETURN Self

    
METHOD visit_1_Any(l_anyType) CLASS InputAutomationModuleOSGIServiceVisitor
        RETURN ::visit_1( l_anyType )

    
METHOD jm3(l_osgiServiceInterface) CLASS InputAutomationModuleOSGIServiceVisitor
   LOCAL l_inputAutomationModuleService, l_inputAutomationModuleInterfaceArray, l_index, jvforN68834, jvrv, jvx := "", jvcN68717, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_inputAutomationModuleService := l_osgiServiceInterface
            l_inputAutomationModuleInterfaceArray := l_inputAutomationModuleService:getInputAutomationModuleInterfaceArray_0()
            l_index := 0
            jvforN68834 := .T.
            DO WHILE IIF( jvforN68834, ( jvforN68834 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_inputAutomationModuleInterfaceArray ) ) )
                InputAutomationJFrame_jcls():getInstance_0():onAdd_1( InputAutomationConfigurationUtil_jcls():getChangeEvent_1( l_inputAutomationModuleInterfaceArray[ l_index + 1 ] ) )
            ENDDO
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68717
            IF ValType( jvcN68717 ) != "C"
                jvcN68717 := JR_Caught( jvcN68717 )
                IF JR_InstanceOf( jvcN68717, "Exception" )
                l_e := jvcN68717
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"visit", l_e )
            RETURN .F.
                ELSE
                    Break( jvcN68717 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL


METHOD visit_1(a1) CLASS InputAutomationModuleOSGIServiceVisitor
    IF JR_IsA(a1, "OSGIServiceInterface")
        RETURN ::visit_1_OSGIServiceInterface(a1)
    ENDIF
    RETURN ::visit_1_Any(a1)


