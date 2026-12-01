// Generated Code Do Not Modify
// package org.allbinary.input.automation.robot.osgi
#include "hbclass.ch"

CREATE CLASS InputAutomationRobotBundleActivator INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_inputRobotInterface
   VAR f_serviceFactory
   MESSAGE initFields_InputAutomationRobotB_75d4c244b9 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_InputAutomationRobotBundleActivator_0 METHOD jm2()
   METHOD init_0()
   METHOD registerAsService_1(l_bundleContext)
   MESSAGE getInputAutomationRobotChangeListener_1 METHOD jm3(l_context)
   METHOD addRobots_1(l_context)
   METHOD removeRobots_1(l_context)
   METHOD start_1(l_context)
   METHOD stop_1(l_context)
   METHOD getServiceFactory_0()
   METHOD setServiceFactory_1(l_serviceObject)
   METHOD getInputRobotInterface_0()
   METHOD setInputRobotInterface_1(l_inputRobotInterface)
ENDCLASS

CREATE CLASS InputAutomationRobotBundleActivator_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InputAutomationRobotBundleActivator_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputAutomationRobotBundleActivator_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputAutomationRobotBundleActivator_jstatics
   RETURN Self

METHOD jm1() CLASS InputAutomationRobotBundleActivator
   InputAutomationRobotBundleActivator_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS InputAutomationRobotBundleActivator
   RETURN " BundleActivator " + ::JObject:jifaces()

    
METHOD jm2() CLASS InputAutomationRobotBundleActivator
   ::JObject:jinit_JObject_0()
   ::initFields_InputAutomationRobotB_75d4c244b9()
        ::init_0()
   RETURN Self

    
METHOD init_0() CLASS InputAutomationRobotBundleActivator
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD registerAsService_1(l_bundleContext) CLASS InputAutomationRobotBundleActivator
        OSGIActivatorUtil_jcls():registerAsService_3( l_bundleContext, ::getServiceFactory_0(), JR_ClassOf( "InputAutomationRobotServiceInterface" ):getName_0() )
    RETURN NIL

    
METHOD jm3(l_context) CLASS InputAutomationRobotBundleActivator
   LOCAL l_serviceReference, l_inputAutomationRobotChangeListener
        l_serviceReference := l_context:getServiceReference_1( JR_ClassOf( "InputAutomationRobotChangeListener" ):getName_0() )
        IF ( l_serviceReference != NIL )
            l_inputAutomationRobotChangeListener := l_context:getService_1( l_serviceReference )
            IF ( l_inputAutomationRobotChangeListener == NIL )
                Break( JR_Throwable( Exception():jinit_Exception_1( e"No Service For ServiceReference" ) ) )
            ENDIF
            RETURN l_inputAutomationRobotChangeListener
        ELSE
            Self:f_logUtil:putF_3( ( e"No ServiceReference: " + JR_ClassOf( "InputAutomationRobotChangeListener" ):getName_0() ), Self, e"getInputAutomationRobotChangeListener" )
            RETURN NIL
        ENDIF
    RETURN NIL

    
METHOD addRobots_1(l_context) CLASS InputAutomationRobotBundleActivator
   LOCAL l_inputAutomationRobotChangeListener, l_index, jvforN69425, l_inputAutomationRobotChangeEvent, jvcN69292, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"addRobots" )
            l_inputAutomationRobotChangeListener := ::getInputAutomationRobotChangeListener_1( l_context )
            IF ( l_inputAutomationRobotChangeListener != NIL )
                l_index := 0
                jvforN69425 := .T.
                DO WHILE IIF( jvforN69425, ( jvforN69425 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( ::getInputRobotInterface_0() ) ) )
                    l_inputAutomationRobotChangeEvent := InputAutomationRobotUtil_jcls():getChangeEvent_1( ::getInputRobotInterface_0()[ l_index + 1 ] )
                    l_inputAutomationRobotChangeListener:onAdd_1( l_inputAutomationRobotChangeEvent )
                ENDDO
            ENDIF
        RECOVER USING jvcN69292
            IF ValType( jvcN69292 ) != "C"
                jvcN69292 := JR_Caught( jvcN69292 )
                IF JR_InstanceOf( jvcN69292, "Exception" )
                l_e := jvcN69292
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_EXCEPTION, Self, e"addModules" )
                ELSE
                    Break( jvcN69292 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD removeRobots_1(l_context) CLASS InputAutomationRobotBundleActivator
   LOCAL l_inputAutomationRobotChangeListener, l_index, jvforN69878, l_inputAutomationRobotChangeEvent, jvcN69745, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"removeRobots" )
            l_inputAutomationRobotChangeListener := ::getInputAutomationRobotChangeListener_1( l_context )
            IF ( l_inputAutomationRobotChangeListener != NIL )
                l_index := 0
                jvforN69878 := .T.
                DO WHILE IIF( jvforN69878, ( jvforN69878 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( ::getInputRobotInterface_0() ) ) )
                    l_inputAutomationRobotChangeEvent := InputAutomationRobotUtil_jcls():getChangeEvent_1( ::getInputRobotInterface_0()[ l_index + 1 ] )
                    l_inputAutomationRobotChangeListener:onRemove_1( l_inputAutomationRobotChangeEvent )
                ENDDO
            ENDIF
        RECOVER USING jvcN69745
            IF ValType( jvcN69745 ) != "C"
                jvcN69745 := JR_Caught( jvcN69745 )
                IF JR_InstanceOf( jvcN69745, "Exception" )
                l_e := jvcN69745
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_EXCEPTION, Self, e"removeRobots" )
                ELSE
                    Break( jvcN69745 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD start_1(l_context) CLASS InputAutomationRobotBundleActivator
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_START )
        ::addRobots_1( l_context )
        ::registerAsService_1( l_context )
    RETURN NIL

    
METHOD stop_1(l_context) CLASS InputAutomationRobotBundleActivator
        Self:f_logUtil:putF_3( e"Stop", Self, Self:f_commonStrings:f_START )
        ::removeRobots_1( l_context )
    RETURN NIL

    
METHOD getServiceFactory_0() CLASS InputAutomationRobotBundleActivator
        RETURN Self:f_serviceFactory

    
METHOD setServiceFactory_1(l_serviceObject) CLASS InputAutomationRobotBundleActivator
        Self:f_serviceFactory := l_serviceObject
    RETURN NIL

    
METHOD getInputRobotInterface_0() CLASS InputAutomationRobotBundleActivator
        RETURN Self:f_inputRobotInterface

    
METHOD setInputRobotInterface_1(l_inputRobotInterface) CLASS InputAutomationRobotBundleActivator
        Self:f_inputRobotInterface := l_inputRobotInterface
    RETURN NIL



