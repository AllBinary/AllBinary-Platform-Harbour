// Generated Code Do Not Modify
// package bundle.input.automation
#include "hbclass.ch"

CREATE CLASS InputAutomationBundleActivator INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   MESSAGE initFields_InputAutomationBundleActivator METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_InputAutomationBundleActivator_0 METHOD jm2()
   METHOD start_1(l_bundleContext)
   METHOD registerAsService_0()
   METHOD useServices_0()
   METHOD stop_1(l_context)
ENDCLASS

CREATE CLASS InputAutomationBundleActivator_jstatics
   VAR f_moduleManagementThread
   VAR f_bundleContext
   METHOD jclinit()
   METHOD getBundleContext_0()
ENDCLASS

FUNCTION InputAutomationBundleActivator_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputAutomationBundleActivator_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputAutomationBundleActivator_jstatics
   RETURN Self

METHOD jm1() CLASS InputAutomationBundleActivator
   InputAutomationBundleActivator_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS InputAutomationBundleActivator
   RETURN " BundleActivator InputAutomationBundleActivatorListenerInterface " + ::JObject:jifaces()

METHOD jm2() CLASS InputAutomationBundleActivator
   ::JObject:jinit_JObject_0()
   ::initFields_InputAutomationBundleActivator()
   RETURN Self

    
METHOD getBundleContext_0() CLASS InputAutomationBundleActivator_jstatics
        RETURN InputAutomationBundleActivator_jcls():f_bundleContext

    
METHOD start_1(l_bundleContext) CLASS InputAutomationBundleActivator
   LOCAL jvcN70737, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_START )
            InputAutomationBundleActivator_jcls():f_bundleContext := l_bundleContext
            InputAutomationBundleActivator_jcls():f_moduleManagementThread := JThread():jinit_JThread_1( InputAutomationNewBundleRunnable():jinit_InputAutomationNewBundleRunnable_1( Self ) )
            InputAutomationBundleActivator_jcls():f_moduleManagementThread:start_0()
            InputAutomationJFrame_jcls():create_1( Self )
        RECOVER USING jvcN70737
            IF ValType( jvcN70737 ) != "C"
                jvcN70737 := JR_Caught( jvcN70737 )
                IF JR_InstanceOf( jvcN70737, "Exception" )
                l_e := jvcN70737
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_START, l_e )
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN70737 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD registerAsService_0() CLASS InputAutomationBundleActivator
        OSGIActivatorUtil_jcls():registerAsService_3( ::getBundleContext_0(), InputAutomationServiceFactory_jcls():getInstance_0(), JR_ClassOf( "InputAutomationConfigurationModu_bacc22a9aa" ):getName_0() )
        OSGIActivatorUtil_jcls():registerAsService_3( ::getBundleContext_0(), InputAutomationServiceFactory_jcls():getInstance_0(), JR_ClassOf( "InputAutomationRobotChangeListener" ):getName_0() )
    RETURN NIL

    
METHOD useServices_0() CLASS InputAutomationBundleActivator
        InputAutomationRobotServiceConsumer():jinit_InputAutomationRobotServiceConsumer_1( ::getBundleContext_0() ):process_0()
        InputAutomationModuleServiceConsumer():jinit_InputAutomationModuleServiceConsumer_1( ::getBundleContext_0() ):process_0()
    RETURN NIL

    
METHOD stop_1(l_context) CLASS InputAutomationBundleActivator
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"stop" )
        IF ( InputAutomationJFrame_jcls():getInstance_0() != NIL )
            InputAutomationJFrame_jcls():destroy_0()
        ELSE
            Self:f_logUtil:putF_3( e"Nothing to stop", Self, e"stop" )
        ENDIF
    RETURN NIL



