// Generated Code Do Not Modify
// package org.allbinary.input.automation.robot
#include "hbclass.ch"

CREATE CLASS InputRobotFactory INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_hashtable
   VAR f_helpSetListenerInterface
   METHOD initFields_InputRobotFactory()
   METHOD jinit_InputRobotFactory_0()
   METHOD addListener_1(l_helpSetListenerInterface)
   METHOD add_1(l_inputRobotInterface)
   METHOD loadLibraries_0()
   METHOD unloadLibraries_0()
   METHOD get_0()
   METHOD get_1(l_name)
ENDCLASS

CREATE CLASS InputRobotFactory_jstatics
   VAR f_inputRobotFactory
   METHOD jclinit()
   METHOD getInstance_0()
   METHOD loadLibraries_1(l_collection)
   METHOD loadLibrary_1(l_inputRobotInterface)
ENDCLASS

FUNCTION InputRobotFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputRobotFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputRobotFactory_jstatics
    ::f_inputRobotFactory := InputRobotFactory():jinit_InputRobotFactory_0()
   RETURN Self

METHOD initFields_InputRobotFactory() CLASS InputRobotFactory
   InputRobotFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_hashtable := StdUtil_jcls():getInstance_0():createHashtable_0()
   RETURN Self

    
METHOD getInstance_0() CLASS InputRobotFactory_jstatics
        RETURN InputRobotFactory_jcls():f_inputRobotFactory

    
METHOD jinit_InputRobotFactory_0() CLASS InputRobotFactory
   LOCAL l_graphenv, l_screens, l_inputRobotInterface, l_i, jvforN70409, jvcN70269, l_e
   ::JObject:jinit_JObject_0()
   ::initFields_InputRobotFactory()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_graphenv := GraphicsEnvironment_jcls():getLocalGraphicsEnvironment_0()
            l_screens := l_graphenv:getScreenDevices_0()
            l_inputRobotInterface := NIL
            l_i := 0
            jvforN70409 := .T.
            DO WHILE IIF( jvforN70409, ( jvforN70409 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < Len( l_screens ) ) )
                l_inputRobotInterface := InputRobot():jinit_InputRobot_1( l_screens[ l_i + 1 ] )
                Self:f_logUtil:putF_3( ( e"Adding Robot: " + l_inputRobotInterface:getName_0() ), Self, e"getRobots" )
                ::get_0():put_2( l_inputRobotInterface:getName_0(), l_inputRobotInterface )
            ENDDO
            Self:f_logUtil:putF_3( ( e"Number Of Robots: " + JR_Str( Self:f_hashtable:size_0() ) ), Self, e"getRobots" )
        RECOVER USING jvcN70269
            IF ValType( jvcN70269 ) != "C"
                jvcN70269 := JR_Caught( jvcN70269 )
                IF JR_InstanceOf( jvcN70269, "Exception" )
                l_e := jvcN70269
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_CONSTRUCTOR )
                ELSE
                    Break( jvcN70269 )
                ENDIF
            ENDIF
        END SEQUENCE
   RETURN Self

    
METHOD addListener_1(l_helpSetListenerInterface) CLASS InputRobotFactory
        Self:f_helpSetListenerInterface := l_helpSetListenerInterface
    RETURN NIL

    
METHOD add_1(l_inputRobotInterface) CLASS InputRobotFactory
   LOCAL l_helpSet, l_helpSetEvent
        Self:f_logUtil:putF_3( ( e"Adding InputRobotInterface: " + l_inputRobotInterface:getName_0() ), Self, e"add" )
        ::get_0():put_2( l_inputRobotInterface:getName_0(), l_inputRobotInterface )
        l_helpSet := l_inputRobotInterface:getHelpSet_0()
        IF ( Self:f_helpSetListenerInterface != NIL )
            IF ( l_helpSet != NIL )
                IF ( ! JavaHelpSetNotifier_jcls():isNotified_1( l_helpSet ) )
                    l_helpSetEvent := HelpSetEvent():jinit_HelpSetEvent_3( Self, l_helpSet, HelpSetEvent_jcls():f_HELPSET_ADDED )
                    Self:f_helpSetListenerInterface:helpSetAdded_1( l_helpSetEvent )
                ENDIF
            ELSE
                Self:f_logUtil:putF_3( ( e"Null HelpSet For: " + l_inputRobotInterface:getName_0() ), Self, e"add" )
            ENDIF
        ELSE
            Self:f_logUtil:putF_3( e"No HelpSet Listener", Self, e"add" )
        ENDIF
    RETURN NIL

    
METHOD loadLibraries_0() CLASS InputRobotFactory
   LOCAL l_set, l_nameArray, l_size, l_index, jvforN71661, l_inputRobotInterface
        l_set := ::get_0():keySet_0()
        Self:f_logUtil:putF_3( e"Loading Libraries", Self, e"loadLibraries" )
        l_nameArray := l_set:toArray_0()
        l_size := Len( l_nameArray )
        l_index := 0
        jvforN71661 := .T.
        DO WHILE IIF( jvforN71661, ( jvforN71661 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_inputRobotInterface := InputRobotFactory_jcls():getInstance_0():get_1( l_nameArray[ l_index + 1 ] )
            InputRobotFactory_jcls():loadLibrary_1( l_inputRobotInterface )
        ENDDO
    RETURN NIL

    
METHOD loadLibraries_1(l_collection) CLASS InputRobotFactory_jstatics
   LOCAL l_logUtil, l_iterator
        l_logUtil := LogUtil_jcls():getInstance_0()
        l_logUtil:putF_3( e"Loading Libraries", e"InputRobotFactory", e"loadLibraries" )
        l_iterator := l_collection:iterator_0()
        DO WHILE l_iterator:hasNext_0()
            InputRobotFactory_jcls():loadLibrary_1( l_iterator:next_0() )
        ENDDO
    RETURN NIL

    
METHOD loadLibrary_1(l_inputRobotInterface) CLASS InputRobotFactory_jstatics
   LOCAL l_logUtil, l_securedNativeLibraryInterface
        l_logUtil := LogUtil_jcls():getInstance_0()
        IF InterfaceUtil_jcls():isImplemented_2( JR_ClassOf( "SecuredNativeLibraryInterface" ), l_inputRobotInterface )
            l_logUtil:putF_3( ( e"Loading Library: " + l_inputRobotInterface:getName_0() ), e"InputRobotFactory", e"loadLibraries" )
            l_securedNativeLibraryInterface := l_inputRobotInterface
            l_securedNativeLibraryInterface:load_0()
        ENDIF
    RETURN NIL

    
METHOD unloadLibraries_0() CLASS InputRobotFactory
   LOCAL l_set, l_inputRobotInterface, l_inputRobotArray, l_size, l_index, jvforN72679, l_securedNativeLibraryInterface
        Self:f_logUtil:putF_3( e"Unloading Libraries", Self, e"unloadLibraries" )
        l_set := ::get_0():keySet_0()
        l_inputRobotInterface := NIL
        l_inputRobotArray := l_set:toArray_0()
        l_size := Len( l_inputRobotArray )
        l_index := 0
        jvforN72679 := .T.
        DO WHILE IIF( jvforN72679, ( jvforN72679 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_inputRobotInterface := ::get_1( l_inputRobotArray[ l_index + 1 ] )
            IF InterfaceUtil_jcls():isImplemented_2( JR_ClassOf( "SecuredNativeLibraryInterface" ), l_inputRobotInterface )
                Self:f_logUtil:putF_3( ( e"Unloading Library: " + l_inputRobotInterface:getName_0() ), Self, e"unloadLibraries" )
                l_securedNativeLibraryInterface := l_inputRobotInterface
                l_securedNativeLibraryInterface:unload_0()
            ENDIF
        ENDDO
    RETURN NIL

    
METHOD get_0() CLASS InputRobotFactory
        RETURN Self:f_hashtable

    
METHOD get_1(l_name) CLASS InputRobotFactory
        Self:f_logUtil:putF_3( ( e"Getting Robot: " + l_name ), Self, e"getRobots" )
        RETURN Self:f_hashtable:get_1( l_name )



