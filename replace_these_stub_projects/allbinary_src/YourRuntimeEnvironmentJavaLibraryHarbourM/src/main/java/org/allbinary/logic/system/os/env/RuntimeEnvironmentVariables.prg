// Generated Code Do Not Modify
// package org.allbinary.logic.system.os.env
#include "hbclass.ch"

CREATE CLASS RuntimeEnvironmentVariables INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   MESSAGE initFields_RuntimeEnvironmentVariables METHOD jm1()
   METHOD jinit_RuntimeEnvironmentVariables_0()
   METHOD getTest1_0()
   METHOD getVariable_1(l_var)
   METHOD get_0()
   METHOD getTempDir_0()
   METHOD getLibraryPath_0()
   METHOD getClassPath_0()
   METHOD updateLibraryPath_1(l_libPath)
   METHOD getUserHome_0()
   METHOD getUserDir_0()
   METHOD set_0()
   METHOD setVariable_2(l_var, l_val)
ENDCLASS

CREATE CLASS RuntimeEnvironmentVariables_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RuntimeEnvironmentVariables_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RuntimeEnvironmentVariables_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RuntimeEnvironmentVariables_jstatics
   RETURN Self

METHOD jm1() CLASS RuntimeEnvironmentVariables
   RuntimeEnvironmentVariables_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_RuntimeEnvironmentVariables_0() CLASS RuntimeEnvironmentVariables
   ::JObject:jinit_JObject_0()
   ::initFields_RuntimeEnvironmentVariables()
   RETURN Self

    
METHOD getTest1_0() CLASS RuntimeEnvironmentVariables
        RETURN System_jcls():getProperty_1( e"java.java.home" )

    
METHOD getVariable_1(l_var) CLASS RuntimeEnvironmentVariables
   LOCAL l_environmentVariables
        l_environmentVariables := ::get_0()
        RETURN l_environmentVariables:getProperty_1( l_var )

    
METHOD get_0() CLASS RuntimeEnvironmentVariables
   LOCAL l_process, l_environmentVariables, l_operatingSystemInterface, l_osName, l_linuxCommand, l_windowsCommand, l_solarisCommand, l_operatingSystems, l_processInputStreamReader, l_bufferedReader, l_keyValuePair, l_index, l_key, l_value, jvrv, jvx := "", jvcN69624, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_process := NIL
            l_environmentVariables := Properties():jinit_Properties_0()
            l_operatingSystemInterface := OperatingSystemFactory_jcls():getInstance_0():getOperatingSystemInstance_0()
            l_osName := l_operatingSystemInterface:getName_0()
            l_linuxCommand := e"env"
            l_windowsCommand := e"cmd.exe /c set"
            l_solarisCommand := l_linuxCommand
            l_operatingSystems := OperatingSystems_jcls():getInstance_0()
            IF ( l_osName:compareTo_1( l_operatingSystems:f_LINUX ) == 0 )
                l_process := Runtime_jcls():getRuntime_0():exec_1( l_linuxCommand )
            ELSEIF ( l_osName:indexOf_1( l_operatingSystems:f_WINDOWS ) >= 0 )
                l_process := Runtime_jcls():getRuntime_0():exec_1( l_windowsCommand )
            ELSEIF ( l_osName:compareTo_1( l_operatingSystems:f_SOLARIS ) == 0 )
                l_process := Runtime_jcls():getRuntime_0():exec_1( l_solarisCommand )
            ELSE
                Break( JR_Throwable( Exception():jinit_Exception_0() ) )
            ENDIF
            l_processInputStreamReader := InputStreamReader():jinit_InputStreamReader_1( l_process:getInputStream_0() )
            l_bufferedReader := BufferedReader():jinit_BufferedReader_1( l_processInputStreamReader )
            l_keyValuePair := NIL
            DO WHILE ( (( l_keyValuePair := l_bufferedReader:readLine_0() )) != NIL )
                l_index := l_keyValuePair:indexOf_1( JR_CharString( 61 ) )
                l_key := l_keyValuePair:substring_2( 0, l_index )
                l_value := l_keyValuePair:substring_1( JR_I32( l_index + 1 ) )
                l_environmentVariables:put_2( l_key, l_value )
            ENDDO
            jvrv := l_environmentVariables
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69624
            IF ValType( jvcN69624 ) != "C"
                jvcN69624 := JR_Caught( jvcN69624 )
                IF JR_InstanceOf( jvcN69624, "Exception" )
                l_e := jvcN69624
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_OSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"get()", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN69624 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getTempDir_0() CLASS RuntimeEnvironmentVariables
   LOCAL jvrv, jvx := "", jvcN70884, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := System_jcls():getProperty_1( e"java.io.tmpdir" )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70884
            IF ValType( jvcN70884 ) != "C"
                jvcN70884 := JR_Caught( jvcN70884 )
                IF JR_InstanceOf( jvcN70884, "Exception" )
                l_e := jvcN70884
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_OSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"getTempDir()", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN70884 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getLibraryPath_0() CLASS RuntimeEnvironmentVariables
   LOCAL jvrv, jvx := "", jvcN71122, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := System_jcls():getProperty_1( e"java.library.path" )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71122
            IF ValType( jvcN71122 ) != "C"
                jvcN71122 := JR_Caught( jvcN71122 )
                IF JR_InstanceOf( jvcN71122, "Exception" )
                l_e := jvcN71122
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_OSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"getLibraryPath()", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN71122 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getClassPath_0() CLASS RuntimeEnvironmentVariables
   LOCAL jvrv, jvx := "", jvcN71360, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := System_jcls():getProperty_1( e"java.class.path" )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71360
            IF ValType( jvcN71360 ) != "C"
                jvcN71360 := JR_Caught( jvcN71360 )
                IF JR_InstanceOf( jvcN71360, "Exception" )
                l_e := jvcN71360
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_OSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"getClassPath()", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN71360 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD updateLibraryPath_1(l_libPath) CLASS RuntimeEnvironmentVariables
   LOCAL l_existingPath, jvcN71598, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_existingPath := ::getLibraryPath_0()
            System_jcls():setProperty_2( e"java.library.path", ( ( l_libPath + e":" ) + l_existingPath ) )
        RECOVER USING jvcN71598
            IF ValType( jvcN71598 ) != "C"
                jvcN71598 := JR_Caught( jvcN71598 )
                IF JR_InstanceOf( jvcN71598, "Exception" )
                l_e := jvcN71598
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_OSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"updateLibraryPath()", l_e )
            ENDIF
                ELSE
                    Break( jvcN71598 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD getUserHome_0() CLASS RuntimeEnvironmentVariables
   LOCAL jvrv, jvx := "", jvcN71917, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := System_jcls():getProperty_1( e"user.home" )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71917
            IF ValType( jvcN71917 ) != "C"
                jvcN71917 := JR_Caught( jvcN71917 )
                IF JR_InstanceOf( jvcN71917, "Exception" )
                l_e := jvcN71917
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_OSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"getUserHome()", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN71917 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getUserDir_0() CLASS RuntimeEnvironmentVariables
   LOCAL jvrv, jvx := "", jvcN72155, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := System_jcls():getProperty_1( e"user.dir" )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72155
            IF ValType( jvcN72155 ) != "C"
                jvcN72155 := JR_Caught( jvcN72155 )
                IF JR_InstanceOf( jvcN72155, "Exception" )
                l_e := jvcN72155
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_OSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"getUserDir()", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN72155 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD set_0() CLASS RuntimeEnvironmentVariables
   LOCAL jvcN72393, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
        RECOVER USING jvcN72393
            IF ValType( jvcN72393 ) != "C"
                jvcN72393 := JR_Caught( jvcN72393 )
                IF JR_InstanceOf( jvcN72393, "Exception" )
                l_e := jvcN72393
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_OSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"get()", l_e )
            ENDIF
                ELSE
                    Break( jvcN72393 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD setVariable_2(l_var, l_val) CLASS RuntimeEnvironmentVariables
   LOCAL l_process, l_operatingSystemInterface, l_operatingSystems, l_osName, l_windowsCommand, jvcN72589, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_process := NIL
            l_operatingSystemInterface := OperatingSystemFactory_jcls():getInstance_0():getOperatingSystemInstance_0()
            l_operatingSystems := OperatingSystems_jcls():getInstance_0()
            l_osName := l_operatingSystemInterface:getName_0()
            l_windowsCommand := ( ( ( e"cmd.exe /c set" + l_var ) + e"=" ) + l_val )
            IF ( l_osName:compareTo_1( l_operatingSystems:f_LINUX ) == 0 )
                Break( JR_Throwable( Exception():jinit_Exception_0() ) )
            ELSEIF ( l_osName:indexOf_1( l_operatingSystems:f_WINDOWS ) >= 0 )
                l_process := Runtime_jcls():getRuntime_0():exec_1( l_windowsCommand )
            ELSEIF ( l_osName:compareTo_1( l_operatingSystems:f_SOLARIS ) == 0 )
                Break( JR_Throwable( Exception():jinit_Exception_0() ) )
            ELSE
                Break( JR_Throwable( Exception():jinit_Exception_0() ) )
            ENDIF
        RECOVER USING jvcN72589
            IF ValType( jvcN72589 ) != "C"
                jvcN72589 := JR_Caught( jvcN72589 )
                IF JR_InstanceOf( jvcN72589, "Exception" )
                l_e := jvcN72589
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_OSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"setVariable()", l_e )
            ENDIF
                ELSE
                    Break( jvcN72589 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



