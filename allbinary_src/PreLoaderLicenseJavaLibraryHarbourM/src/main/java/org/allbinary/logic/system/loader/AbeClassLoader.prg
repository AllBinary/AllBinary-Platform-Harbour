// Generated Code Do Not Modify
// package org.allbinary.logic.system.loader
#include "hbclass.ch"

CREATE CLASS AbeClassLoader INHERIT ClassLoader
   VAR f_logUtil
   VAR f_abCryptUtil
   VAR f_LOAD_CLASS
   VAR f_ENCRYPTED_EXTENSION
   VAR f_key
   METHOD initFields_AbeClassLoader()
   METHOD jinit_AbeClassLoader_2(l_parent, l_key)
   METHOD findLoadedClass1_1(l_name)
   METHOD loadClass_1(l_name)
   METHOD loadClass_2(l_name, l_resolve)
   METHOD loadClassBytesFromFile_1(l_name)
   METHOD oldLoadClass_2(l_name, l_resolve)
ENDCLASS

CREATE CLASS AbeClassLoader_jstatics
   VAR f_classes
   VAR f_PATH
   METHOD jclinit()
ENDCLASS

FUNCTION AbeClassLoader_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AbeClassLoader_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AbeClassLoader_jstatics
    ::f_classes := StdUtil_jcls():getInstance_0():createHashMap_0()
   RETURN Self

METHOD initFields_AbeClassLoader() CLASS AbeClassLoader
   AbeClassLoader_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_abCryptUtil := AbCryptUtil_jcls():getInstance_0()
    ::f_LOAD_CLASS := e"loadClass"
    ::f_ENCRYPTED_EXTENSION := ( AbPathData_jcls():getInstance_0():f_EXTENSION_SEP + e"abc" )
   RETURN Self

    
METHOD jinit_AbeClassLoader_2(l_parent, l_key) CLASS AbeClassLoader
        ::ClassLoader:jinit_ClassLoader_1( l_parent )
        ::initFields_AbeClassLoader()
        Self:f_key := l_key
        AbeClassLoader_jcls():f_PATH := ( URLGLOBALS_jcls():getWebappPath_0() + e"WEB-INF/classes/" )
   RETURN Self

    
METHOD findLoadedClass1_1(l_name) CLASS AbeClassLoader
        RETURN AbeClassLoader_jcls():f_classes:get_1( l_name )

    
METHOD loadClass_1(l_name) CLASS AbeClassLoader
        RETURN ::loadClass_2( l_name, .F. )

    
METHOD loadClass_2(l_name, l_resolve) CLASS AbeClassLoader
   LOCAL l_loadedWith, l_logBuffer, l_myClass, l_normalClass, jvrv, jvx := "", jvcN71329, l_e, l_classBytes, jvcN71142
        l_loadedWith := e"findLoadedClass1"
        l_logBuffer := LogBuffer():jinit_LogBuffer_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_myClass := ::findLoadedClass1_1( l_name )
            IF ( l_myClass == NIL )
                BEGIN SEQUENCE WITH {| e | Break( e ) }
                    l_loadedWith := e"super.loadClass"
                    l_normalClass := ::ClassLoader:loadClass_2( l_name, l_resolve )
                    IF ( l_normalClass != NIL )
                        jvrv := l_normalClass
                        jvx := "r"
                        Break( JR_Esc() )
                    ENDIF
                RECOVER USING jvcN71329
                    IF ValType( jvcN71329 ) != "C"
                        jvcN71329 := JR_Caught( jvcN71329 )
                        IF JR_InstanceOf( jvcN71329, "ClassNotFoundException" )
                        l_e := jvcN71329
                    l_logBuffer:add_1( LogFactory_jcls():getInstance_4( ( ( ( e"Failed to Load Class: " + l_name ) + e"\nwith: " ) + l_loadedWith ), Self, Self:f_LOAD_CLASS, l_e ) )
                        ELSEIF JR_InstanceOf( jvcN71329, "Exception" )
                        l_e := jvcN71329
                    l_logBuffer:add_1( LogFactory_jcls():getInstance_4( ( ( ( e"Failed to Load Class: " + l_name ) + e"\nwith: " ) + l_loadedWith ), Self, Self:f_LOAD_CLASS, l_e ) )
                        ELSEIF JR_InstanceOf( jvcN71329, "NoClassDefFoundError" )
                        l_e := jvcN71329
                    l_logBuffer:add_1( LogFactory_jcls():getInstanceF_3( ( ( ( e"NoClassDefFoundError Failed Loaded Class: " + l_name ) + e"\nwith: " ) + l_loadedWith ), Self, Self:f_LOAD_CLASS ) )
                        ELSE
                            Break( jvcN71329 )
                        ENDIF
                    ENDIF
                END SEQUENCE
                IF jvx == "r"
                    Break( JR_Esc() )
                ENDIF
                l_classBytes := ::loadClassBytesFromFile_1( l_name )
                IF ( l_classBytes == NIL )
                    Break( JR_Throwable( ClassNotFoundException():jinit_ClassNotFoundException_1( ( ( ( e"My Bytes not loaded for: " + l_name ) + e"\nwith: " ) + e"loadClassBytes" ) ) ) )
                ENDIF
                l_myClass := ::defineClass_4( l_name, l_classBytes, 0, Len( l_classBytes ) )
                IF ( l_myClass == NIL )
                    Break( JR_Throwable( ClassNotFoundException():jinit_ClassNotFoundException_1( ( ( ( e"My Class Not Defineable for: " + l_name ) + e"\nwith: " ) + e"loadClassBytes" ) ) ) )
                ENDIF
                AbeClassLoader_jcls():f_classes:put_2( l_name, l_myClass )
            ELSE
                l_logBuffer:add_1( LogFactory_jcls():getInstanceF_3( ( ( ( e"Already Loaded: " + l_name ) + e"\nwith: " ) + l_loadedWith ), Self, Self:f_LOAD_CLASS ) )
            ENDIF
            ::resolveClass_1( l_myClass )
            jvrv := l_myClass
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71142
            IF ValType( jvcN71142 ) != "C"
                jvcN71142 := JR_Caught( jvcN71142 )
                IF JR_InstanceOf( jvcN71142, "Exception" )
                l_e := jvcN71142
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_LOADERERROR )
                l_logBuffer:logAll_0()
                Self:f_logUtil:put_4( ( ( ( e"Failure loading: " + l_name ) + e"\nwith: " ) + l_loadedWith ), Self, Self:f_LOAD_CLASS, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN71142 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD loadClassBytesFromFile_1(l_name) CLASS AbeClassLoader
   LOCAL l_in, l_cname, l_decrypted, jvrv, jvx := "", jvcN72596, l_e, l_loadedWith
        l_in := NIL
        l_cname := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_cname := ( ( AbeClassLoader_jcls():f_PATH + l_name:replace_2( 46, AbPathData_jcls():getInstance_0():f_SEPARATORCHAR ) ) + Self:f_ENCRYPTED_EXTENSION )
            l_in := FileInputStream():jinit_FileInputStream_1( l_cname )
            l_decrypted := Self:f_abCryptUtil:decrypt_2( l_in, Self:f_key )
            jvrv := l_decrypted
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72596
            IF ValType( jvcN72596 ) != "C"
                jvcN72596 := JR_Caught( jvcN72596 )
                IF JR_InstanceOf( jvcN72596, "IOException" )
                l_e := jvcN72596
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_LOADERERROR )
                Self:f_logUtil:put_4( ( ( ( e"(Before LogBuffer Output) Failure loading Encrypted: " + l_name ) + e" File: " ) + l_cname ), e"AbeClassLoader", e"loadClassBytes", l_e )
            ENDIF
            StreamUtil_jcls():getInstance_0():close_1( l_in )
                ELSEIF JR_InstanceOf( jvcN72596, "Exception" )
                l_e := jvcN72596
            l_loadedWith := e"loadClassBytes"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_LOADERERROR )
                Self:f_logUtil:put_4( ( ( ( ( ( e"(Before LogBuffer Output) Failed to Loaded Class: " + l_name ) + e" File: " ) + l_cname ) + e"\nwith: " ) + l_loadedWith ), Self, e"loadClassBytes", l_e )
            ENDIF
                ELSEIF JR_InstanceOf( jvcN72596, "NoClassDefFoundError" )
                l_e := jvcN72596
            l_loadedWith := e"loadClassBytes"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_LOADERERROR )
                Self:f_logUtil:putF_3( ( ( ( ( ( e"(Before LogBuffer Output) NoClassDefFoundError Failed Loaded Class: " + l_name ) + e" File: " ) + l_cname ) + e"\nwith: " ) + l_loadedWith ), Self, e"loadClassBytes" )
            ENDIF
                ELSE
                    Break( jvcN72596 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        RETURN NIL

    
METHOD oldLoadClass_2(l_name, l_resolve) CLASS AbeClassLoader
   LOCAL l_loadedWith, l_myClass, l_normalClass, jvrv, jvx := "", jvcN73832, l_e, l_classBytes, jvcN73599
        l_loadedWith := e"findLoadedClass1"
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_myClass := ::findLoadedClass1_1( l_name )
            IF ( l_myClass == NIL )
                BEGIN SEQUENCE WITH {| e | Break( e ) }
                    l_loadedWith := e"super.loadClass"
                    l_normalClass := ::ClassLoader:loadClass_2( l_name, l_resolve )
                    IF ( l_normalClass != NIL )
                        jvrv := l_normalClass
                        jvx := "r"
                        Break( JR_Esc() )
                    ENDIF
                RECOVER USING jvcN73832
                    IF ValType( jvcN73832 ) != "C"
                        jvcN73832 := JR_Caught( jvcN73832 )
                        IF JR_InstanceOf( jvcN73832, "ClassNotFoundException" )
                        l_e := jvcN73832
                    IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_LOADER )
                        Self:f_logUtil:putF_3( ( ( ( e"Failed Loaded Class: " + l_name ) + e" with: " ) + l_loadedWith ), Self, Self:f_LOAD_CLASS )
                    ENDIF
                        ELSEIF JR_InstanceOf( jvcN73832, "Exception" )
                        l_e := jvcN73832
                    IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_LOADER )
                        Self:f_logUtil:putF_3( ( ( ( e"Failed Loaded Class: " + l_name ) + e" with: " ) + l_loadedWith ), Self, Self:f_LOAD_CLASS )
                    ENDIF
                        ELSEIF JR_InstanceOf( jvcN73832, "NoClassDefFoundError" )
                        l_e := jvcN73832
                    IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_LOADER )
                        Self:f_logUtil:putF_3( ( ( ( e"Failed Loaded Class: " + l_name ) + e" with: " ) + l_loadedWith ), Self, Self:f_LOAD_CLASS )
                    ENDIF
                        ELSE
                            Break( jvcN73832 )
                        ENDIF
                    ENDIF
                END SEQUENCE
                IF jvx == "r"
                    Break( JR_Esc() )
                ENDIF
                l_loadedWith := e"loadClassBytes"
                l_classBytes := ::loadClassBytesFromFile_1( l_name )
                IF ( l_classBytes == NIL )
                    Break( JR_Throwable( ClassNotFoundException():jinit_ClassNotFoundException_1( ( e"Bytes not loaded for: " + l_name ) ) ) )
                ENDIF
                l_myClass := ::defineClass_4( l_name, l_classBytes, 0, Len( l_classBytes ) )
                IF ( l_myClass == NIL )
                    Break( JR_Throwable( ClassNotFoundException():jinit_ClassNotFoundException_1( ( e"Class Not Defineable for: " + l_name ) ) ) )
                ENDIF
                AbeClassLoader_jcls():f_classes:put_2( l_name, l_myClass )
            ELSE
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_LOADER )
                    Self:f_logUtil:putF_3( ( ( ( e"Already Loaded: " + l_name ) + e" with: " ) + l_loadedWith ), Self, Self:f_LOAD_CLASS )
                ENDIF
            ENDIF
            ::resolveClass_1( l_myClass )
            jvrv := l_myClass
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN73599
            IF ValType( jvcN73599 ) != "C"
                jvcN73599 := JR_Caught( jvcN73599 )
                IF JR_InstanceOf( jvcN73599, "Exception" )
                l_e := jvcN73599
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_LOADERERROR )
                Self:f_logUtil:put_4( ( e"Failure loading: " + l_name ), e"AbeClassLoader", Self:f_LOAD_CLASS, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN73599 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



