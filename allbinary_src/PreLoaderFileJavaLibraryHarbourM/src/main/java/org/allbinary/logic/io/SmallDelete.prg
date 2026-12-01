// Generated Code Do Not Modify
// package org.allbinary.logic.io
#include "hbclass.ch"

CREATE CLASS SmallDelete INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_fileName
   VAR f_string
   METHOD initFields_SmallDelete()
   METHOD jinit_SmallDelete_1(l_fileName)
   METHOD deleteAtStart_2(l_start, l_end)
   METHOD deleteBetween_3(l_start, l_end, l_newText)
ENDCLASS

CREATE CLASS SmallDelete_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SmallDelete_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SmallDelete_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SmallDelete_jstatics
   RETURN Self

METHOD initFields_SmallDelete() CLASS SmallDelete
   SmallDelete_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_SmallDelete_1(l_fileName) CLASS SmallDelete
   ::JObject:jinit_JObject_0()
   ::initFields_SmallDelete()
        Self:f_fileName := l_fileName
        Self:f_string := AbFileSystem_jcls():getInstance_0():readAsString_1( l_fileName )
   RETURN Self

    
METHOD deleteAtStart_2(l_start, l_end) CLASS SmallDelete
   LOCAL l_beginIndex, l_endIndex, l_text, l_idFile, l_idOutData, jvrv, jvx := "", jvcN68991, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_beginIndex := 0
            l_endIndex := 0
            l_beginIndex := Self:f_string:indexOf_1( l_start )
            l_endIndex := Self:f_string:indexOf_1( l_end )
            IF ( ( ( ( ( l_endIndex > l_beginIndex ) .AND. ( l_beginIndex >= 0 ) ) .AND. ( l_endIndex >= 0 ) ) .AND. ( l_beginIndex < 10 ) ) .AND. ( l_endIndex < 525 ) )
                l_text := Self:f_string:substring_2( l_endIndex, Self:f_string:length_0() )
                l_idFile := FileOutputStream():jinit_FileOutputStream_1( Self:f_fileName )
                l_idOutData := DataOutputStream():jinit_DataOutputStream_1( l_idFile )
                l_idOutData:writeBytes_1( l_text )
                jvrv := .T.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            jvrv := .F.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68991
            IF ValType( jvcN68991 ) != "C"
                jvcN68991 := JR_Caught( jvcN68991 )
                IF JR_InstanceOf( jvcN68991, "Exception" )
                l_e := jvcN68991
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_IDLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"deleteAtStart", l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN68991 )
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

    
METHOD deleteBetween_3(l_start, l_end, l_newText) CLASS SmallDelete
   LOCAL l_beginIndex, l_endIndex, l_newStart, l_text, l_idFile, l_idOutData, jvrv, jvx := "", jvcN69717, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_beginIndex := 0
            l_endIndex := 0
            l_beginIndex := Self:f_string:indexOf_1( l_start )
            l_endIndex := Self:f_string:indexOf_1( l_end )
            IF ( ( ( ( ( l_endIndex > l_beginIndex ) .AND. ( l_beginIndex >= 0 ) ) .AND. ( l_endIndex >= 0 ) ) .AND. ( l_beginIndex < 50 ) ) .AND. ( l_endIndex < 425 ) )
                l_newStart := Self:f_string:substring_2( 0, l_beginIndex )
                l_text := Self:f_string:substring_2( JR_I32( l_endIndex + l_end:length_0() ), Self:f_string:length_0() )
                l_idFile := FileOutputStream():jinit_FileOutputStream_1( Self:f_fileName )
                l_idOutData := DataOutputStream():jinit_DataOutputStream_1( l_idFile )
                l_idOutData:writeBytes_1( ( ( l_newStart + l_newText ) + l_text ) )
                jvrv := .T.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            jvrv := .F.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69717
            IF ValType( jvcN69717 ) != "C"
                jvcN69717 := JR_Caught( jvcN69717 )
                IF JR_InstanceOf( jvcN69717, "Exception" )
                l_e := jvcN69717
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_IDLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"deleteAtStart", l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN69717 )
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



