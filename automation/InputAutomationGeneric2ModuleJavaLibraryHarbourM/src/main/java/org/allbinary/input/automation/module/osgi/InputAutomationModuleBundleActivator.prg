// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.osgi
#include "hbclass.ch"

CREATE CLASS InputAutomationModuleBundleActivator INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_inputAutomationModuleInterface
   VAR f_serviceFactory
   MESSAGE initFields_InputAutomationModule_0a6d3666d7 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_InputAutomationModuleBundleActivator_0 METHOD jm2()
   METHOD init_0()
   MESSAGE getInputAutomationConfigurationM_3531008948 METHOD jm3(l_context)
   METHOD addModules_1(l_context)
   METHOD registerAsService_1(l_bundleContext)
   METHOD removeModules_1(l_context)
   METHOD start_1(l_context)
   METHOD stop_1(l_context)
   MESSAGE getInputAutomationModuleInterface_0 METHOD jm4()
   MESSAGE setInputAutomationModuleInterface_1 METHOD jm5(l_inputAutomationModuleInterface)
   METHOD getServiceFactory_0()
   METHOD setServiceFactory_1(l_serviceObject)
ENDCLASS

CREATE CLASS InputAutomationModuleBundleActivator_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InputAutomationModuleBundleActivator_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputAutomationModuleBundleActivator_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputAutomationModuleBundleActivator_jstatics
   RETURN Self

METHOD jm1() CLASS InputAutomationModuleBundleActivator
   InputAutomationModuleBundleActivator_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS InputAutomationModuleBundleActivator
   RETURN " BundleActivator " + ::JObject:jifaces()

    
METHOD jm2() CLASS InputAutomationModuleBundleActivator
   ::JObject:jinit_JObject_0()
   ::initFields_InputAutomationModule_0a6d3666d7()
        ::init_0()
   RETURN Self

    
METHOD init_0() CLASS InputAutomationModuleBundleActivator
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD jm3(l_context) CLASS InputAutomationModuleBundleActivator
   LOCAL l_serviceReference, l_inputAutomationConfigurationMo_06a0f03bbd
        l_serviceReference := l_context:getServiceReference_1( JR_ClassOf( "InputAutomationConfigurationModu_bacc22a9aa" ):getName_0() )
        IF ( l_serviceReference != NIL )
            l_inputAutomationConfigurationMo_06a0f03bbd := l_context:getService_1( l_serviceReference )
            IF ( l_inputAutomationConfigurationMo_06a0f03bbd == NIL )
                Break( JR_Throwable( Exception():jinit_Exception_1( e"No Service For ServiceReference" ) ) )
            ENDIF
            RETURN l_inputAutomationConfigurationMo_06a0f03bbd
        ELSE
            Self:f_logUtil:putF_3( ( e"No ServiceReference: " + JR_ClassOf( "InputAutomationConfigurationModu_bacc22a9aa" ):getName_0() ), Self, e"addModules" )
            RETURN NIL
        ENDIF
    RETURN NIL

    
METHOD addModules_1(l_context) CLASS InputAutomationModuleBundleActivator
   LOCAL l_inputAutomationConfigurationMo_06a0f03bbd, l_index, jvforN68928, l_inputAutomationConfigurationMo_ed39008031, jvcN68795, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"addModules" )
            l_inputAutomationConfigurationMo_06a0f03bbd := ::getInputAutomationConfigurationM_3531008948( l_context )
            IF ( l_inputAutomationConfigurationMo_06a0f03bbd != NIL )
                l_index := 0
                jvforN68928 := .T.
                DO WHILE IIF( jvforN68928, ( jvforN68928 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( ::getInputAutomationModuleInterface_0() ) ) )
                    l_inputAutomationConfigurationMo_ed39008031 := InputAutomationConfigurationUtil_jcls():getChangeEvent_1( ::getInputAutomationModuleInterface_0()[ l_index + 1 ] )
                    l_inputAutomationConfigurationMo_06a0f03bbd:onAdd_1( l_inputAutomationConfigurationMo_ed39008031 )
                ENDDO
            ENDIF
        RECOVER USING jvcN68795
            IF ValType( jvcN68795 ) != "C"
                jvcN68795 := JR_Caught( jvcN68795 )
                IF JR_InstanceOf( jvcN68795, "Exception" )
                l_e := jvcN68795
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_EXCEPTION, Self, e"addModules" )
                ELSE
                    Break( jvcN68795 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD registerAsService_1(l_bundleContext) CLASS InputAutomationModuleBundleActivator
        OSGIActivatorUtil_jcls():registerAsService_3( l_bundleContext, ::getServiceFactory_0(), JR_ClassOf( "InputAutomationModuleServiceInterface" ):getName_0() )
    RETURN NIL

    
METHOD removeModules_1(l_context) CLASS InputAutomationModuleBundleActivator
   LOCAL l_inputAutomationConfigurationMo_06a0f03bbd, l_index, jvforN69497, l_inputAutomationConfigurationMo_ed39008031, jvcN69364, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"removeModules" )
            l_inputAutomationConfigurationMo_06a0f03bbd := ::getInputAutomationConfigurationM_3531008948( l_context )
            IF ( l_inputAutomationConfigurationMo_06a0f03bbd != NIL )
                l_index := 0
                jvforN69497 := .T.
                DO WHILE IIF( jvforN69497, ( jvforN69497 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( ::getInputAutomationModuleInterface_0() ) ) )
                    l_inputAutomationConfigurationMo_ed39008031 := InputAutomationConfigurationUtil_jcls():getChangeEvent_1( ::getInputAutomationModuleInterface_0()[ l_index + 1 ] )
                    l_inputAutomationConfigurationMo_06a0f03bbd:onRemove_1( l_inputAutomationConfigurationMo_ed39008031 )
                ENDDO
            ENDIF
        RECOVER USING jvcN69364
            IF ValType( jvcN69364 ) != "C"
                jvcN69364 := JR_Caught( jvcN69364 )
                IF JR_InstanceOf( jvcN69364, "Exception" )
                l_e := jvcN69364
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_EXCEPTION, Self, e"removeModules" )
                ELSE
                    Break( jvcN69364 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD start_1(l_context) CLASS InputAutomationModuleBundleActivator
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_START )
        ::addModules_1( l_context )
        ::registerAsService_1( l_context )
    RETURN NIL

    
METHOD stop_1(l_context) CLASS InputAutomationModuleBundleActivator
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"stop" )
        ::removeModules_1( l_context )
    RETURN NIL

    
METHOD jm4() CLASS InputAutomationModuleBundleActivator
        RETURN Self:f_inputAutomationModuleInterface

    
METHOD jm5(l_inputAutomationModuleInterface) CLASS InputAutomationModuleBundleActivator
        Self:f_inputAutomationModuleInterface := l_inputAutomationModuleInterface
    RETURN NIL

    
METHOD getServiceFactory_0() CLASS InputAutomationModuleBundleActivator
        RETURN Self:f_serviceFactory

    
METHOD setServiceFactory_1(l_serviceObject) CLASS InputAutomationModuleBundleActivator
        Self:f_serviceFactory := l_serviceObject
    RETURN NIL



