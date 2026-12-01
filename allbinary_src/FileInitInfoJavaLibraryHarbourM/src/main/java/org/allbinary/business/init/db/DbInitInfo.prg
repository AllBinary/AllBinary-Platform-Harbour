// Generated Code Do Not Modify
// package org.allbinary.business.init.db
#include "hbclass.ch"

CREATE CLASS DbInitInfo INHERIT DbConnectionInfo
   VAR f_commonStrings
   VAR f_directory
   VAR f_httpData
   VAR f_GET_URL
   VAR f_PACKAGE
   VAR f_initFileName
   VAR f_hasRead INIT .F.
   METHOD initFields_DbInitInfo()
   METHOD jinit_DbInitInfo_2(l_initFileName, l_read)
   METHOD getUrl_0()
   METHOD write_0()
   METHOD load_0()
   METHOD setHasRead_1(l_value)
   METHOD updateIfNeeded_0()
   METHOD getName_0()
   METHOD getUserName_0()
   METHOD getPassword_0()
   METHOD getSchema_0()
   METHOD getServer_0()
   METHOD getPort_0()
ENDCLASS

CREATE CLASS DbInitInfo_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DbInitInfo_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DbInitInfo_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DbInitInfo_jstatics
   RETURN Self

METHOD initFields_DbInitInfo() CLASS DbInitInfo
   DbInitInfo_jcls()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_directory := JDirectory_jcls():getInstance_0()
    ::f_httpData := HttpData_jcls():getInstance_0()
    ::f_GET_URL := e"getUrl"
    ::f_PACKAGE := FREEBLISKET_PATH_GLOBALS_jcls():getInstance_0():f_DBINITPATH
    ::f_hasRead := .F.
   RETURN Self

    
METHOD jinit_DbInitInfo_2(l_initFileName, l_read) CLASS DbInitInfo
        ::DbConnectionInfo:jinit_DbConnectionInfo_0(  )
        ::initFields_DbInitInfo()
        Self:f_initFileName := l_initFileName
        IF l_read
            ::updateIfNeeded_0()
        ELSE
            ::setHasRead_1( .T. )
        ENDIF
   RETURN Self

    
METHOD getUrl_0() CLASS DbInitInfo
   LOCAL l_url
        l_url := ::DbConnectionInfo:getUrl_0()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_PRELOADER )
            PreLogUtil_jcls():put_3( ( Self:f_httpData:f_URL_LABEL + l_url ), Self, ::f_GET_URL )
        ENDIF
        RETURN l_url

    
METHOD write_0() CLASS DbInitInfo
   LOCAL l_PATH, l_FILEABPATH, l_newFile, l_dataOutputStream, l_cryptedJdbcDriver, l_cryptedName, l_cryptedUserName, l_cryptedPassword, l_cryptedSchema, l_cryptedServer, l_cryptedPort, jvcN73707, jvcN73545, l_e
        l_PATH := AbPath():jinit_AbPath_2( ( URLGLOBALS_jcls():getWebappPath_0() + Self:f_PACKAGE ), StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
        Self:f_directory:create_1( l_PATH )
        l_FILEABPATH := AbPath():jinit_AbPath_2( ( URLGLOBALS_jcls():getWebappPath_0() + Self:f_PACKAGE ), Self:f_initFileName )
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_newFile := AbFile_jcls():createAbFileFromAbPath_1( l_FILEABPATH )
            l_newFile:createNewFile_0()
            l_dataOutputStream := DataOutputStreamFactory_jcls():getInstance_0():getInstanceForAbFile_1( l_newFile )
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_cryptedJdbcDriver := WeakCrypt():jinit_WeakCrypt_1( 1 ):encrypt_1( ::getJdbcDriver_0() ):getBytes_0()
                l_cryptedName := WeakCrypt():jinit_WeakCrypt_1( 2 ):encrypt_1( ::getName_0() ):getBytes_0()
                l_cryptedUserName := WeakCrypt():jinit_WeakCrypt_1( 3 ):encrypt_1( ::getUserName_0() ):getBytes_0()
                l_cryptedPassword := WeakCrypt():jinit_WeakCrypt_1( 4 ):encrypt_1( ::getPassword_0() ):getBytes_0()
                l_cryptedSchema := WeakCrypt():jinit_WeakCrypt_1( 5 ):encrypt_1( ::getSchema_0() ):getBytes_0()
                l_cryptedServer := WeakCrypt():jinit_WeakCrypt_1( 6 ):encrypt_1( ::getServer_0() ):getBytes_0()
                l_cryptedPort := WeakCrypt():jinit_WeakCrypt_1( 7 ):encrypt_1( ::getPort_0() ):getBytes_0()
                l_dataOutputStream:writeUTF_1( DatabaseEncoder_jcls():encode_1( l_cryptedJdbcDriver ) )
                l_dataOutputStream:writeUTF_1( DatabaseEncoder_jcls():encode_1( l_cryptedName ) )
                l_dataOutputStream:writeUTF_1( DatabaseEncoder_jcls():encode_1( l_cryptedUserName ) )
                l_dataOutputStream:writeUTF_1( DatabaseEncoder_jcls():encode_1( l_cryptedPassword ) )
                l_dataOutputStream:writeUTF_1( DatabaseEncoder_jcls():encode_1( l_cryptedSchema ) )
                l_dataOutputStream:writeUTF_1( DatabaseEncoder_jcls():encode_1( l_cryptedServer ) )
                l_dataOutputStream:writeUTF_1( DatabaseEncoder_jcls():encode_1( l_cryptedPort ) )
                Self:f_hasRead := .F.
            RECOVER USING jvcN73707
                IF ValType( jvcN73707 ) != "C"
                    Break( jvcN73707 )
                ENDIF
            ALWAYS
                StreamUtil_jcls():getInstance_0():close_1( l_dataOutputStream )
            END SEQUENCE
        RECOVER USING jvcN73545
            IF ValType( jvcN73545 ) != "C"
                jvcN73545 := JR_Caught( jvcN73545 )
                IF JR_InstanceOf( jvcN73545, "Exception" )
                l_e := jvcN73545
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_PRELOADERERROR )
                PreLogUtil_jcls():putOE_4( ( e"Failed Write: " + l_FILEABPATH:toString_0() ), Self, e"write", l_e )
            ENDIF
                ELSE
                    Break( jvcN73545 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD load_0() CLASS DbInitInfo
   LOCAL l_FILEABPATH, l_file, l_iFile, l_iData, l_decryptedJdbcDriver, l_decryptedName, l_decryptedUserName, l_decryptedPassword, l_decryptedSchema, l_decryptedServer, l_decryptedPort, l_stringUtil, jvcN75388, jvcN75014, l_e
        l_FILEABPATH := AbPath():jinit_AbPath_2( ( URLGLOBALS_jcls():getWebappPath_0() + Self:f_PACKAGE ), Self:f_initFileName )
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_file := AbFile_jcls():createAbFileFromAbPath_1( l_FILEABPATH )
            IF l_file:isFile_0()
                l_iFile := AbFileInputStream_jcls():createFromAbFile_1( l_file )
                l_iData := AbDataInputStream():jinit_AbDataInputStream_1( l_iFile )
                BEGIN SEQUENCE WITH {| e | Break( e ) }
                    l_decryptedJdbcDriver := String_jcls():newString_1( DatabaseEncoder_jcls():decode_1( l_iData:readUTF_0() ) )
                    l_decryptedName := String_jcls():newString_1( DatabaseEncoder_jcls():decode_1( l_iData:readUTF_0() ) )
                    l_decryptedUserName := String_jcls():newString_1( DatabaseEncoder_jcls():decode_1( l_iData:readUTF_0() ) )
                    l_decryptedPassword := String_jcls():newString_1( DatabaseEncoder_jcls():decode_1( l_iData:readUTF_0() ) )
                    l_decryptedSchema := String_jcls():newString_1( DatabaseEncoder_jcls():decode_1( l_iData:readUTF_0() ) )
                    l_decryptedServer := String_jcls():newString_1( DatabaseEncoder_jcls():decode_1( l_iData:readUTF_0() ) )
                    l_decryptedPort := String_jcls():newString_1( DatabaseEncoder_jcls():decode_1( l_iData:readUTF_0() ) )
                    ::setJdbcDriver_1( WeakCrypt():jinit_WeakCrypt_1( 1 ):decrypt_1( l_decryptedJdbcDriver ) )
                    ::setName_1( WeakCrypt():jinit_WeakCrypt_1( 2 ):decrypt_1( l_decryptedName ) )
                    ::setUserName_1( WeakCrypt():jinit_WeakCrypt_1( 3 ):decrypt_1( l_decryptedUserName ) )
                    ::setPassword_1( WeakCrypt():jinit_WeakCrypt_1( 4 ):decrypt_1( l_decryptedPassword ) )
                    ::setSchema_1( WeakCrypt():jinit_WeakCrypt_1( 5 ):decrypt_1( l_decryptedSchema ) )
                    ::setServer_1( WeakCrypt():jinit_WeakCrypt_1( 6 ):decrypt_1( l_decryptedServer ) )
                    ::setPort_1( WeakCrypt():jinit_WeakCrypt_1( 7 ):decrypt_1( l_decryptedPort ) )
                    l_stringUtil := StringUtil_jcls():getInstance_0()
                RECOVER USING jvcN75388
                    IF ValType( jvcN75388 ) != "C"
                        Break( jvcN75388 )
                    ENDIF
                ALWAYS
                    StreamUtil_jcls():getInstance_0():close_1( l_iData )
                END SEQUENCE
            ELSE
                Self:f_hasRead := .F.
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_PRELOADER )
                    PreLogUtil_jcls():put_3( ( e"Not a File - Failed Loading: " + l_FILEABPATH:toString_0() ), Self, Self:f_commonStrings:f_LOAD )
                ENDIF
            ENDIF
        RECOVER USING jvcN75014
            IF ValType( jvcN75014 ) != "C"
                jvcN75014 := JR_Caught( jvcN75014 )
                IF JR_InstanceOf( jvcN75014, "Exception" )
                l_e := jvcN75014
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_PRELOADERERROR )
                PreLogUtil_jcls():putOE_4( ( e"Failed Loading: " + l_FILEABPATH:toString_0() ), Self, Self:f_commonStrings:f_LOAD, l_e )
            ENDIF
                ELSE
                    Break( jvcN75014 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD setHasRead_1(l_value) CLASS DbInitInfo
        Self:f_hasRead := l_value
    RETURN NIL

    
METHOD updateIfNeeded_0() CLASS DbInitInfo
   LOCAL jvcN76759, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( ! Self:f_hasRead )
                Self:f_hasRead := .T.
                ::load_0()
            ENDIF
        RECOVER USING jvcN76759
            IF ValType( jvcN76759 ) != "C"
                jvcN76759 := JR_Caught( jvcN76759 )
                IF JR_InstanceOf( jvcN76759, "Exception" )
                l_e := jvcN76759
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_PRELOADERERROR )
                PreLogUtil_jcls():putOE_4( Self:f_commonStrings:f_EXCEPTION, Self, e"updateIfNeeded", l_e )
            ENDIF
                ELSE
                    Break( jvcN76759 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD getName_0() CLASS DbInitInfo
        ::updateIfNeeded_0()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_PRELOADER )
            PreLogUtil_jcls():put_3( ( e"Name: " + ::DbConnectionInfo:getName_0() ), Self, e"getName" )
        ENDIF
        RETURN ::DbConnectionInfo:getName_0()

    
METHOD getUserName_0() CLASS DbInitInfo
        ::updateIfNeeded_0()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_PRELOADER )
            PreLogUtil_jcls():put_3( ( e"Name: " + JR_Str( ::DbConnectionInfo:getUserName_0() ) ), Self, e"getUserName" )
        ENDIF
        RETURN ::DbConnectionInfo:getUserName_0()

    
METHOD getPassword_0() CLASS DbInitInfo
        ::updateIfNeeded_0()
        RETURN ::DbConnectionInfo:getPassword_0()

    
METHOD getSchema_0() CLASS DbInitInfo
        ::updateIfNeeded_0()
        RETURN ::DbConnectionInfo:getSchema_0()

    
METHOD getServer_0() CLASS DbInitInfo
        ::updateIfNeeded_0()
        RETURN ::DbConnectionInfo:getServer_0()

    
METHOD getPort_0() CLASS DbInitInfo
        ::updateIfNeeded_0()
        RETURN ::DbConnectionInfo:getPort_0()



