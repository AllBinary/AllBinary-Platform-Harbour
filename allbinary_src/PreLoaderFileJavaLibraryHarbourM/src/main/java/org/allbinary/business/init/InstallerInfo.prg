// Generated Code Do Not Modify
// package org.allbinary.business.init
#include "hbclass.ch"

CREATE CLASS InstallerInfo INHERIT JObject
   VAR f_logUtil
   METHOD initFields_InstallerInfo()
   METHOD jinit_InstallerInfo_0()
   METHOD write_0()
   METHOD read_0()
   METHOD setUserName_1(l_userName)
   METHOD setPassword_1(l_password)
   METHOD updateIfNeeded_0()
   METHOD getUserName_0()
   METHOD getPassword_0()
   METHOD isValid_2(l_userName, l_password)
ENDCLASS

CREATE CLASS InstallerInfo_jstatics
   VAR f_instance
   VAR f_INITFILENAME INIT e"installerdata.dat"
   VAR f_PACKAGE
   VAR f_userName
   VAR f_password
   VAR f_hasRead INIT .F.
   METHOD jclinit()
   METHOD setHasRead_1(l_value)
ENDCLASS

FUNCTION InstallerInfo_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InstallerInfo_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InstallerInfo_jstatics
    ::f_instance := InstallerInfo():jinit_InstallerInfo_0()
    ::f_PACKAGE := PATH_GLOBALS_jcls():getInstance_0():f_INIT_PATH
    ::f_userName := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
    ::f_password := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
   RETURN Self

METHOD initFields_InstallerInfo() CLASS InstallerInfo
   InstallerInfo_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_InstallerInfo_0() CLASS InstallerInfo
   ::JObject:jinit_JObject_0()
   ::initFields_InstallerInfo()
   RETURN Self

    
METHOD write_0() CLASS InstallerInfo
   LOCAL l_FILEABPATH, l_newFile, l_dataOutputStream, l_cryptedUserName, l_cryptedPassword, jvcN72784, l_e
        l_FILEABPATH := AbPath():jinit_AbPath_2( ( URLGLOBALS_jcls():getMainPath_0() + InstallerInfo_jcls():f_PACKAGE ), InstallerInfo_jcls():f_INITFILENAME )
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_newFile := AbFile_jcls():createAbFileFromAbPath_1( l_FILEABPATH )
            l_newFile:createNewFile_0()
            l_dataOutputStream := DataOutputStreamFactory_jcls():getInstance_0():getInstanceForAbFile_1( l_newFile )
            l_cryptedUserName := WeakCrypt():jinit_WeakCrypt_1( 1 ):encrypt_1( ::getUserName_0() ):getBytes_0()
            l_cryptedPassword := WeakCrypt():jinit_WeakCrypt_1( 2 ):encrypt_1( ::getPassword_0() ):getBytes_0()
            l_dataOutputStream:writeUTF_1( DatabaseEncoder_jcls():encode_1( l_cryptedUserName ) )
            l_dataOutputStream:writeUTF_1( DatabaseEncoder_jcls():encode_1( l_cryptedPassword ) )
            InstallerInfo_jcls():f_hasRead := .F.
        RECOVER USING jvcN72784
            IF ValType( jvcN72784 ) != "C"
                jvcN72784 := JR_Caught( jvcN72784 )
                IF JR_InstanceOf( jvcN72784, "Exception" )
                l_e := jvcN72784
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_PRELOADERERROR )
                Self:f_logUtil:putF_3( e"Failed", Self, e"write" )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN72784 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD read_0() CLASS InstallerInfo
   LOCAL l_FILEABPATH, l_file, l_iFile, l_iData, l_decryptedUserName, l_decryptedPassword, jvcN73492, l_e
        l_FILEABPATH := AbPath():jinit_AbPath_2( ( URLGLOBALS_jcls():getMainPath_0() + InstallerInfo_jcls():f_PACKAGE ), InstallerInfo_jcls():f_INITFILENAME )
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_file := AbFile_jcls():createAbFileFromAbPath_1( l_FILEABPATH )
            IF l_file:isFile_0()
                l_iFile := AbFileLocalInputStream():jinit_AbFileLocalInputStream_1( l_file )
                l_iData := AbDataInputStream():jinit_AbDataInputStream_1( l_iFile )
                l_decryptedUserName := String_jcls():newString_1( DatabaseEncoder_jcls():decode_1( l_iData:readUTF_0() ) )
                l_decryptedPassword := String_jcls():newString_1( DatabaseEncoder_jcls():decode_1( l_iData:readUTF_0() ) )
                ::setUserName_1( WeakCrypt():jinit_WeakCrypt_1( 1 ):decrypt_1( l_decryptedUserName ) )
                ::setPassword_1( WeakCrypt():jinit_WeakCrypt_1( 2 ):decrypt_1( l_decryptedPassword ) )
            ELSE
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_PRELOADER )
                    Self:f_logUtil:putF_3( ( e"Not a File - Failed Loading: " + l_FILEABPATH:toString_0() ), Self, e"read" )
                ENDIF
            ENDIF
        RECOVER USING jvcN73492
            IF ValType( jvcN73492 ) != "C"
                jvcN73492 := JR_Caught( jvcN73492 )
                IF JR_InstanceOf( jvcN73492, "Exception" )
                l_e := jvcN73492
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_PRELOADERERROR )
                Self:f_logUtil:putF_3( e"Failed", Self, e"read" )
            ENDIF
                ELSE
                    Break( jvcN73492 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD setHasRead_1(l_value) CLASS InstallerInfo_jstatics
        InstallerInfo_jcls():f_hasRead := l_value
    RETURN NIL

    
METHOD setUserName_1(l_userName) CLASS InstallerInfo
        InstallerInfo_jcls():f_userName := l_userName
    RETURN NIL

    
METHOD setPassword_1(l_password) CLASS InstallerInfo
        InstallerInfo_jcls():f_password := l_password
    RETURN NIL

    
METHOD updateIfNeeded_0() CLASS InstallerInfo
        IF ( ! InstallerInfo_jcls():f_hasRead )
            InstallerInfo_jcls():f_hasRead := .T.
            ::read_0()
            IF ( ( InstallerInfo_jcls():f_userName == NIL ) .OR. ( InstallerInfo_jcls():f_password == NIL ) )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_PRELOADER )
                    Self:f_logUtil:putF_3( e"Failed", Self, e"updateIfNeeded" )
                ENDIF
            ENDIF
        ENDIF
    RETURN NIL

    
METHOD getUserName_0() CLASS InstallerInfo
        ::updateIfNeeded_0()
        RETURN InstallerInfo_jcls():f_userName

    
METHOD getPassword_0() CLASS InstallerInfo
        ::updateIfNeeded_0()
        RETURN InstallerInfo_jcls():f_password

    
METHOD isValid_2(l_userName, l_password) CLASS InstallerInfo
        ::updateIfNeeded_0()
        IF ( ( ( ( InstallerInfo_jcls():f_userName != NIL ) .AND. ( InstallerInfo_jcls():f_userName:compareTo_1( l_userName ) == 0 ) ) .AND. ( InstallerInfo_jcls():f_password != NIL ) ) .AND. ( InstallerInfo_jcls():f_password:compareTo_1( l_password ) == 0 ) )
            RETURN .T.
        ENDIF
        RETURN .F.



