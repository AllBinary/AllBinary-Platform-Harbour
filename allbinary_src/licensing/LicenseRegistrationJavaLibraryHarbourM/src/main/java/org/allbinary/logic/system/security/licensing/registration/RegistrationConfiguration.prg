// Generated Code Do Not Modify
// package org.allbinary.logic.system.security.licensing.registration
#include "hbclass.ch"

CREATE CLASS RegistrationConfiguration INHERIT JObject
   VAR f_logUtil
   VAR f_registrationCode
   VAR f_NAME
   VAR f_FILE
   METHOD initFields_RegistrationConfiguration()
   METHOD jinit_RegistrationConfiguration_0()
   METHOD read_0()
   METHOD write_0()
   METHOD toString_0()
   METHOD setRegistrationCode_1(l_registrationCode)
   METHOD getRegistrationCode_0()
ENDCLASS

CREATE CLASS RegistrationConfiguration_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION RegistrationConfiguration_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RegistrationConfiguration_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RegistrationConfiguration_jstatics
    ::f_SINGLETON := RegistrationConfiguration():jinit_RegistrationConfiguration_0()
   RETURN Self

METHOD initFields_RegistrationConfiguration() CLASS RegistrationConfiguration
   RegistrationConfiguration_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_registrationCode := e"No Registration Code"
    ::f_NAME := e"registrationid"
    ::f_FILE := e"Registration.dat"
   RETURN Self

    
METHOD jinit_RegistrationConfiguration_0() CLASS RegistrationConfiguration
   LOCAL jvcN70795, l_e, l_commonStrings
   ::JObject:jinit_JObject_0()
   ::initFields_RegistrationConfiguration()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF FileFactory_jcls():getInstance_0():isFile_1( Self:f_FILE )
                ::read_0()
            ELSE
                ::write_0()
            ENDIF
        RECOVER USING jvcN70795
            IF ValType( jvcN70795 ) != "C"
                jvcN70795 := JR_Caught( jvcN70795 )
                IF JR_InstanceOf( jvcN70795, "Exception" )
                l_e := jvcN70795
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_CONSTRUCTOR, l_e )
                ELSE
                    Break( jvcN70795 )
                ENDIF
            ENDIF
        END SEQUENCE
   RETURN Self

    
METHOD getInstance_0() CLASS RegistrationConfiguration_jstatics
        RETURN RegistrationConfiguration_jcls():f_SINGLETON

    
METHOD read_0() CLASS RegistrationConfiguration
   LOCAL l_fileInputStreamFactory, l_fileInputStream, l_dataInputStream
        l_fileInputStreamFactory := FileStreamFactory_jcls():getInstance_0()
        l_fileInputStream := l_fileInputStreamFactory:getFileInputStreamInstance_2( StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Self:f_FILE )
        l_dataInputStream := DataInputStream():jinit_DataInputStream_1( l_fileInputStream )
        ::setRegistrationCode_1( l_dataInputStream:readUTF_0() )
        PreLogUtil_jcls():put_3( StringMaker():jinit_StringMaker_0():append_1( e"Read Configuration: " ):append_1( ::toString_0() ):toString_0(), Self, e"read" )
    RETURN NIL

    
METHOD write_0() CLASS RegistrationConfiguration
   LOCAL l_dataOutputStream, l_fileInputStreamFactory, l_fileOutputStream, jvcN71482
        l_dataOutputStream := NIL
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"Write Configuration: " ):append_1( ::toString_0() ):toString_0(), Self, e"write" )
            l_fileInputStreamFactory := FileStreamFactory_jcls():getInstance_0()
            l_fileOutputStream := l_fileInputStreamFactory:getFileOutputStreamInstance_2( StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Self:f_FILE )
            l_dataOutputStream := AbDataOutputStream():jinit_AbDataOutputStream_1( l_fileOutputStream )
            l_dataOutputStream:writeUTF_1( ::getRegistrationCode_0() )
            l_dataOutputStream:flush_0()
        RECOVER USING jvcN71482
            IF ValType( jvcN71482 ) != "C"
                Break( jvcN71482 )
            ENDIF
        ALWAYS
            StreamUtil_jcls():getInstance_0():close_1( l_dataOutputStream )
        END SEQUENCE
    RETURN NIL

    
METHOD toString_0() CLASS RegistrationConfiguration
        RETURN StringMaker():jinit_StringMaker_0():append_1( e"Registration Code: " ):append_1( ::getRegistrationCode_0() ):toString_0()

    
METHOD setRegistrationCode_1(l_registrationCode) CLASS RegistrationConfiguration
        Self:f_registrationCode := l_registrationCode
    RETURN NIL

    
METHOD getRegistrationCode_0() CLASS RegistrationConfiguration
        RETURN Self:f_registrationCode



