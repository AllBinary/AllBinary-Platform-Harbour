// Generated Code Do Not Modify
// package org.allbinary.logic.system.loader
#include "hbclass.ch"

CREATE CLASS AbeFactory INHERIT JObject
   VAR f_logUtil
   VAR f_useCustomLoader INIT .F.
   METHOD initFields_AbeFactory()
   METHOD jinit_AbeFactory_0()
   METHOD getInstance_2(l_abeClientInformation, l_className)
   METHOD getInstance_4(l_abeClientInformation, l_className, l_classes, l_params)
   METHOD getClass_2(l_abeClientInformation, l_className)
ENDCLASS

CREATE CLASS AbeFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AbeFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AbeFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AbeFactory_jstatics
    ::f_instance := AbeFactory():jinit_AbeFactory_0()
   RETURN Self

METHOD initFields_AbeFactory() CLASS AbeFactory
   AbeFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_useCustomLoader := .F.
   RETURN Self

    
METHOD getInstance_0() CLASS AbeFactory_jstatics
        RETURN AbeFactory_jcls():f_instance

    
METHOD jinit_AbeFactory_0() CLASS AbeFactory
   ::JObject:jinit_JObject_0()
   ::initFields_AbeFactory()
   RETURN Self

    
METHOD getInstance_2(l_abeClientInformation, l_className) CLASS AbeFactory
   LOCAL jvrv, jvx := "", jvcN69516, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := ::getClass_2( l_abeClientInformation, l_className ):newInstance_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69516
            IF ValType( jvcN69516 ) != "C"
                jvcN69516 := JR_Caught( jvcN69516 )
                IF JR_InstanceOf( jvcN69516, "LicensingException" )
                l_e := jvcN69516
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_LOADERERROR )
                Self:f_logUtil:put_4( ( e"Failure for: " + l_className ), Self, e"getInstance(classname)", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN69516, "Exception" )
                l_e := jvcN69516
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_LOADERERROR )
                Self:f_logUtil:put_4( ( e"Failure for: " + l_className ), Self, e"getInstance(classname)", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN69516 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getInstance_4(l_abeClientInformation, l_className, l_classes, l_params) CLASS AbeFactory
   LOCAL l_constructor, l_parent, l_loader, l_myClass, jvrv, jvx := "", jvcN70018, l_e, l_stringBuffer
        l_constructor := NIL
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_parent := WebappClassLoaderInfo_jcls():getLoader_0()
            IF Self:f_useCustomLoader
                l_loader := AbeClassLoader():jinit_AbeClassLoader_2( l_parent, AbKeys_jcls():getInstance_0():getKey_2( l_abeClientInformation, l_className ) )
                l_myClass := l_loader:loadClass_1( l_className )
                l_constructor := l_myClass:getConstructor_1( l_classes )
                jvrv := l_constructor:newInstance_1( l_params )
                jvx := "r"
                Break( JR_Esc() )
            ELSE
                l_myClass := l_parent:loadClass_1( l_className )
                l_constructor := l_myClass:getConstructor_1( l_classes )
                jvrv := l_constructor:newInstance_1( l_params )
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
        RECOVER USING jvcN70018
            IF ValType( jvcN70018 ) != "C"
                jvcN70018 := JR_Caught( jvcN70018 )
                IF JR_InstanceOf( jvcN70018, "LicensingException" )
                l_e := jvcN70018
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_LOADERERROR )
                l_stringBuffer := StringMaker():jinit_StringMaker_0()
                l_stringBuffer:append_1( e"Failure for: " )
                l_stringBuffer:append_1( l_className )
                l_stringBuffer:append_1( CommonSeps_jcls():getInstance_0():f_SPACE )
                l_stringBuffer:append_1( ConstructorUtil_jcls():view_2( l_constructor, CommonSeps_jcls():getInstance_0():f_NEW_LINE ) )
                Self:f_logUtil:put_4( l_stringBuffer:toString_0(), Self, e"getInstance(className,params)", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN70018, "Exception" )
                l_e := jvcN70018
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_LOADERERROR )
                l_stringBuffer := StringMaker():jinit_StringMaker_0()
                l_stringBuffer:append_1( e"Failure for: " )
                l_stringBuffer:append_1( l_className )
                l_stringBuffer:append_1( CommonSeps_jcls():getInstance_0():f_SPACE )
                l_stringBuffer:append_1( ConstructorUtil_jcls():view_2( l_constructor, CommonSeps_jcls():getInstance_0():f_NEW_LINE ) )
                Self:f_logUtil:put_4( l_stringBuffer:toString_0(), Self, e"getInstance(className,params)", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN70018 )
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

    
METHOD getClass_2(l_abeClientInformation, l_className) CLASS AbeFactory
   LOCAL l_parent, l_loader, l_c, jvrv, jvx := "", jvcN71346, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_parent := WebappClassLoaderInfo_jcls():getLoader_0()
            IF Self:f_useCustomLoader
                l_loader := AbeClassLoader():jinit_AbeClassLoader_2( l_parent, AbKeys_jcls():getInstance_0():getKey_2( l_abeClientInformation, l_className ) )
                l_c := l_loader:loadClass_1( l_className )
                jvrv := l_c
                jvx := "r"
                Break( JR_Esc() )
            ELSE
                l_c := l_parent:loadClass_1( l_className )
                jvrv := l_c
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
        RECOVER USING jvcN71346
            IF ValType( jvcN71346 ) != "C"
                jvcN71346 := JR_Caught( jvcN71346 )
                IF JR_InstanceOf( jvcN71346, "LicensingException" )
                l_e := jvcN71346
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_LOADERERROR )
                Self:f_logUtil:put_4( ( e"Failure for: " + l_className ), Self, e"getClass(className)", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN71346, "Exception" )
                l_e := jvcN71346
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_LOADERERROR )
                Self:f_logUtil:put_4( ( e"Failure for: " + l_className ), Self, e"getClass(className)", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN71346 )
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



