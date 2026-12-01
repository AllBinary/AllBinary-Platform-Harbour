// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.generic
#include "hbclass.ch"

CREATE CLASS InputAutomationGenericModuleServiceFactory INHERIT InputAutomationModuleServiceFactory
   VAR f_logUtil
   MESSAGE initFields_InputAutomationGeneri_a9888498c8 METHOD jm1()
   MESSAGE jinit_InputAutomationGenericModu_428c6587b2 METHOD jm2()
ENDCLASS

CREATE CLASS InputAutomationGenericModuleServiceFactory_jstatics
   VAR f_inputAutomationGenericModuleServiceFactory
   METHOD jclinit()
   MESSAGE getInstance_0 METHOD jm1()
ENDCLASS

FUNCTION InputAutomationGenericModuleServiceFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputAutomationGenericModuleServiceFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputAutomationGenericModuleServiceFactory_jstatics
    ::f_inputAutomationGenericModuleServiceFactory := InputAutomationGenericModuleServiceFactory():jinit_InputAutomationGenericModu_428c6587b2()
   RETURN Self

METHOD jm1() CLASS InputAutomationGenericModuleServiceFactory
   InputAutomationGenericModuleServiceFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2() CLASS InputAutomationGenericModuleServiceFactory
   LOCAL l_inputAutomationModuleInterfaceArray, jvcN67652, l_e
   ::InputAutomationModuleServiceFactory:jinit_InputAutomationModuleServiceFactory_0()
   ::initFields_InputAutomationGeneri_a9888498c8()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_inputAutomationModuleInterfaceArray := JR_NewArray( 1, NIL )
            l_inputAutomationModuleInterfaceArray[ 1 ] := GenericModuleFactory():jinit_GenericModuleFactory_0()
            ::setInputAutomationModuleInterfaceArray_1( l_inputAutomationModuleInterfaceArray )
        RECOVER USING jvcN67652
            IF ValType( jvcN67652 ) != "C"
                jvcN67652 := JR_Caught( jvcN67652 )
                IF JR_InstanceOf( jvcN67652, "Exception" )
                l_e := jvcN67652
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_CONSTRUCTOR, l_e )
                ELSE
                    Break( jvcN67652 )
                ENDIF
            ENDIF
        END SEQUENCE
   RETURN Self

    
METHOD jm1() CLASS InputAutomationGenericModuleServiceFactory_jstatics
        RETURN InputAutomationGenericModuleServiceFactory_jcls():f_inputAutomationGenericModuleServiceFactory



