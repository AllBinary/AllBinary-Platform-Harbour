// Generated Code Do Not Modify
// package org.allbinary.logic.io
#include "hbclass.ch"

CREATE CLASS SmallInsert INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_fileName
   VAR f_string
   METHOD initFields_SmallInsert()
   METHOD jinit_SmallInsert_1(l_fileName)
   METHOD atBeginning_1(l_text)
   METHOD after_2(l_text, l_after)
   METHOD atEnd_1(l_text)
ENDCLASS

CREATE CLASS SmallInsert_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SmallInsert_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SmallInsert_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SmallInsert_jstatics
   RETURN Self

METHOD initFields_SmallInsert() CLASS SmallInsert
   SmallInsert_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_SmallInsert_1(l_fileName) CLASS SmallInsert
   ::JObject:jinit_JObject_0()
   ::initFields_SmallInsert()
        Self:f_fileName := l_fileName
        Self:f_string := AbFileSystem_jcls():getInstance_0():readAsString_1( l_fileName )
   RETURN Self

    
METHOD atBeginning_1(l_text) CLASS SmallInsert
   LOCAL l_idFile, l_idOutData, jvrv, jvx := "", jvcN69215, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_idFile := FileOutputStream():jinit_FileOutputStream_1( Self:f_fileName )
            l_idOutData := DataOutputStream():jinit_DataOutputStream_1( l_idFile )
            l_idOutData:writeBytes_1( ( l_text + Self:f_string ) )
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69215
            IF ValType( jvcN69215 ) != "C"
                jvcN69215 := JR_Caught( jvcN69215 )
                IF JR_InstanceOf( jvcN69215, "Exception" )
                l_e := jvcN69215
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_IDLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"insertAtBeginning", l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN69215 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD after_2(l_text, l_after) CLASS SmallInsert
   LOCAL l_index, jvrv, jvx := "", l_start, l_end, l_idFile, l_idOutData, jvcN69596, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_index := Self:f_string:indexOf_1( l_after )
            IF ( l_index < 0 )
                System_jcls():f_out:println_1( ( ( ( e"No such start: " + l_after ) + e" in: " ) + Self:f_string ) )
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            l_index := JR_I32( l_index + l_after:length_0() )
            l_start := Self:f_string:substring_2( 0, l_index )
            l_end := Self:f_string:substring_2( JR_I32( l_index + 1 ), Self:f_string:length_0() )
            l_idFile := FileOutputStream():jinit_FileOutputStream_1( Self:f_fileName )
            l_idOutData := DataOutputStream():jinit_DataOutputStream_1( l_idFile )
            l_idOutData:writeBytes_1( ( ( l_start + l_text ) + l_end ) )
            l_idOutData:close_0()
            l_idFile:close_0()
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69596
            IF ValType( jvcN69596 ) != "C"
                jvcN69596 := JR_Caught( jvcN69596 )
                IF JR_InstanceOf( jvcN69596, "Exception" )
                l_e := jvcN69596
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_IDLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"after", l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN69596 )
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

    
METHOD atEnd_1(l_text) CLASS SmallInsert
   LOCAL l_idFile, l_idOutData, jvrv, jvx := "", jvcN70398, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_idFile := FileOutputStream():jinit_FileOutputStream_1( Self:f_fileName )
            l_idOutData := DataOutputStream():jinit_DataOutputStream_1( l_idFile )
            l_idOutData:writeBytes_1( ( Self:f_string + l_text ) )
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70398
            IF ValType( jvcN70398 ) != "C"
                jvcN70398 := JR_Caught( jvcN70398 )
                IF JR_InstanceOf( jvcN70398, "Exception" )
                l_e := jvcN70398
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_IDLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"insertAtEnd", l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN70398 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



