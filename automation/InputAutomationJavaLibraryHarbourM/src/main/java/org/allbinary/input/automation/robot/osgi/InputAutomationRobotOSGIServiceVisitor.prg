// Generated Code Do Not Modify
// package org.allbinary.input.automation.robot.osgi
#include "hbclass.ch"

CREATE CLASS InputAutomationRobotOSGIServiceVisitor INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   MESSAGE initFields_InputAutomationRobotO_7ea8de4979 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_InputAutomationRobotOSGISe_89de4b54a3 METHOD jm2()
   METHOD visit_1_Any(l_anyType)
   MESSAGE visit_1_OSGIServiceInterface METHOD jm3(l_osgiServiceInterface)
   METHOD visit_1(a1)
ENDCLASS

CREATE CLASS InputAutomationRobotOSGIServiceVisitor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InputAutomationRobotOSGIServiceVisitor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputAutomationRobotOSGIServiceVisitor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputAutomationRobotOSGIServiceVisitor_jstatics
   RETURN Self

METHOD jm1() CLASS InputAutomationRobotOSGIServiceVisitor
   InputAutomationRobotOSGIServiceVisitor_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS InputAutomationRobotOSGIServiceVisitor
   RETURN " OSGIServiceVisitorInterface " + ::JObject:jifaces()

    
METHOD jm2() CLASS InputAutomationRobotOSGIServiceVisitor
   ::JObject:jinit_JObject_0()
   ::initFields_InputAutomationRobotO_7ea8de4979()
   RETURN Self

    
METHOD visit_1_Any(l_anyType) CLASS InputAutomationRobotOSGIServiceVisitor
        RETURN ::visit_1( l_anyType )

    
METHOD jm3(l_osgiServiceInterface) CLASS InputAutomationRobotOSGIServiceVisitor
   LOCAL l_inputAutomationRobotServiceInterface, l_inputRobotInterfaceArray, l_index, jvforN68961, jvrv, jvx := "", jvcN68792, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"visit" )
            l_inputAutomationRobotServiceInterface := l_osgiServiceInterface
            l_inputRobotInterfaceArray := l_inputAutomationRobotServiceInterface:getInputRobotInterfaceArray_0()
            l_index := 0
            jvforN68961 := .T.
            DO WHILE IIF( jvforN68961, ( jvforN68961 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_inputRobotInterfaceArray ) ) )
                Self:f_logUtil:putF_3( ( e"Adding: " + l_inputRobotInterfaceArray[ l_index + 1 ]:getName_0() ), Self, e"visit" )
                InputRobotFactory_jcls():getInstance_0():add_1( l_inputRobotInterfaceArray[ l_index + 1 ] )
            ENDDO
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68792
            IF ValType( jvcN68792 ) != "C"
                jvcN68792 := JR_Caught( jvcN68792 )
                IF JR_InstanceOf( jvcN68792, "Exception" )
                l_e := jvcN68792
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"visit", l_e )
            RETURN .F.
                ELSE
                    Break( jvcN68792 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL


METHOD visit_1(a1) CLASS InputAutomationRobotOSGIServiceVisitor
    IF JR_IsA(a1, "OSGIServiceInterface")
        RETURN ::visit_1_OSGIServiceInterface(a1)
    ENDIF
    RETURN ::visit_1_Any(a1)


