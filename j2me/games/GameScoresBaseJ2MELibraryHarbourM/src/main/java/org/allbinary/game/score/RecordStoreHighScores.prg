// Generated Code Do Not Modify
// package org.allbinary.game.score
#include "hbclass.ch"

CREATE CLASS RecordStoreHighScores INHERIT HighScores
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_platformRecordIdUtil
   VAR f_tsUtil
   VAR f_RECORD_ID
   VAR f_MAXHIGHSCORES INIT 0
   VAR f_gameInfo
   VAR f_abeClientInformation
   VAR f_recordComparatorInterface
   METHOD initFields_RecordStoreHighScores()
   METHOD jinit_RecordStoreHighScores_6(l_abeClientInformation, l_gameInfo, l_name, l_heading, l_columnTwoHeading, l_recordComparatorInterface)
   METHOD getRecordId_1(l_abeClientInformation)
   METHOD addHighScore_1(l_newHighScore)
   METHOD removeLowestHighScore_0()
   METHOD load_0()
   METHOD isTooManyHighScores_0()
   METHOD isBestScore_1(l_newHighScore)
   METHOD toString_0()
ENDCLASS

CREATE CLASS RecordStoreHighScores_jstatics
   VAR f_hashTable
   METHOD jclinit()
   METHOD getInstance_6(l_abeClientInformation, l_gameInfo, l_highScoreName, l_heading, l_columnTwoHeading, l_recordComparatorInterface)
ENDCLASS

FUNCTION RecordStoreHighScores_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RecordStoreHighScores_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RecordStoreHighScores_jstatics
    ::f_hashTable := StdUtil_jcls():getInstance_0():createHashtable_0()
   RETURN Self

METHOD initFields_RecordStoreHighScores() CLASS RecordStoreHighScores
   RecordStoreHighScores_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_platformRecordIdUtil := PlatformRecordIdUtil_jcls():getInstance_0()
    ::f_tsUtil := TsUtil_jcls():getInstance_0()
    ::f_RECORD_ID := e"_HS"
    ::f_MAXHIGHSCORES := 100
   RETURN Self

    
METHOD jinit_RecordStoreHighScores_6(l_abeClientInformation, l_gameInfo, l_name, l_heading, l_columnTwoHeading, l_recordComparatorInterface) CLASS RecordStoreHighScores
        ::HighScores:jinit_HighScores_3( l_name, l_heading, l_columnTwoHeading )
        ::initFields_RecordStoreHighScores()
        Self:f_abeClientInformation := l_abeClientInformation
        Self:f_gameInfo := l_gameInfo
        Self:f_recordComparatorInterface := l_recordComparatorInterface
        ::load_0()
   RETURN Self

    
METHOD getInstance_6(l_abeClientInformation, l_gameInfo, l_highScoreName, l_heading, l_columnTwoHeading, l_recordComparatorInterface) CLASS RecordStoreHighScores_jstatics
   LOCAL l_highScoresCanBeNull, l_highScores
        l_highScoresCanBeNull := RecordStoreHighScores_jcls():f_hashTable:get_1( l_highScoreName )
        IF ( l_highScoresCanBeNull == NIL )
            l_highScores := RecordStoreHighScores():jinit_RecordStoreHighScores_6( l_abeClientInformation, l_gameInfo, l_highScoreName, l_heading, l_columnTwoHeading, l_recordComparatorInterface )
            RecordStoreHighScores_jcls():f_hashTable:put_2( l_highScores:getName_0(), l_highScores )
            RETURN l_highScores
        ENDIF
        RETURN l_highScoresCanBeNull

    
METHOD getRecordId_1(l_abeClientInformation) CLASS RecordStoreHighScores
        RETURN Self:f_platformRecordIdUtil:getRecordId_2( l_abeClientInformation, StringMaker():jinit_StringMaker_0():append_1( CommonSeps_jcls():getInstance_0():f_UNDERSCORE ):append_1( ::getName_0() ):append_1( Self:f_RECORD_ID ):toString_0() )

    
METHOD addHighScore_1(l_newHighScore) CLASS RecordStoreHighScores
   LOCAL l_recordStore, l_highScoreBytes, l_recordId, jvcN74213, l_e, jvcN74221
        l_recordStore := NullRecordStore_jcls():f_NULL_RECORD_STORE
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"Adding HighScore: " ):appendlong_1( l_newHighScore:getScore_0() ):toString_0(), Self, Self:f_commonStrings:f_ADD )
            IF ::isTooManyHighScores_0()
                Self:f_logUtil:putF_3( e"Removing Lowest Score", Self, Self:f_commonStrings:f_ADD )
                ::removeLowestHighScore_0()
            ENDIF
            l_recordStore := RecordStore_jcls():openRecordStore_2( ::getRecordId_1( Self:f_abeClientInformation ), .T. )
            l_highScoreBytes := l_newHighScore:getAsBytes_0()
            l_recordId := l_recordStore:addRecord_3( l_highScoreBytes, 0, Len( l_highScoreBytes ) )
            ::load_0()
        RECOVER USING jvcN74213
            IF ValType( jvcN74213 ) != "C"
                jvcN74213 := JR_Caught( jvcN74213 )
                IF JR_InstanceOf( jvcN74213, "RecordStoreException" )
                l_e := jvcN74213
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_ADD, l_e )
                ELSEIF JR_InstanceOf( jvcN74213, "IOException" )
                l_e := jvcN74213
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_ADD, l_e )
                ELSEIF JR_InstanceOf( jvcN74213, "Exception" )
                l_e := jvcN74213
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_ADD, l_e )
                ELSE
                    Break( jvcN74213 )
                ENDIF
            ENDIF
        ALWAYS
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                IF ( l_recordStore != NIL )
                    PreLogUtil_jcls():put_3( e"Closing RecordStore", Self, Self:f_commonStrings:f_ADD )
                    l_recordStore:closeRecordStore_0()
                ENDIF
            RECOVER USING jvcN74221
                IF ValType( jvcN74221 ) != "C"
                    jvcN74221 := JR_Caught( jvcN74221 )
                    IF JR_InstanceOf( jvcN74221, "RecordStoreException" )
                    l_e := jvcN74221
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_ADD, l_e )
                    ELSE
                        Break( jvcN74221 )
                    ENDIF
                ENDIF
            END SEQUENCE
        END SEQUENCE
    RETURN NIL

    
METHOD removeLowestHighScore_0() CLASS RecordStoreHighScores
   LOCAL l_recordStore, l_recordEnum, l_scoreComparator, l_bestHighScore, l_recordAsBytes, l_byteArrayInputStream, l_inputStream, l_id, l_name, l_nextScore, l_nextCurrentHighScore, jvcN75296, l_e, jvcN75304
        l_recordStore := NullRecordStore_jcls():f_NULL_RECORD_STORE
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_recordStore := RecordStore_jcls():openRecordStore_2( ::getRecordId_1( Self:f_abeClientInformation ), .T. )
            l_recordEnum := l_recordStore:enumerateRecords_3( NullRecordFilter_jcls():f_NULL_RECORD_FILTER, NullRecordComparator_jcls():f_NULL_RECORD_COMPARATOR, .T. )
            l_scoreComparator := (Self:f_recordComparatorInterface)
            l_bestHighScore := HighScore():jinit_HighScore_4( JR_I32( - ( 1 ) ), e"none", GameInfo_jcls():f_NONE, l_scoreComparator:getBestScore_0() )
            l_recordAsBytes := NIL
            l_byteArrayInputStream := NIL
            l_inputStream := NIL
            DO WHILE l_recordEnum:hasNextElement_0()
                l_id := l_recordEnum:nextRecordId_0()
                l_recordAsBytes := Self:f_tsUtil:getRecord_2( l_recordStore, l_id )
                IF ( l_recordAsBytes != NIL )
                    l_byteArrayInputStream := ByteArrayInputStream():jinit_ByteArrayInputStream_1( l_recordAsBytes )
                    l_inputStream := DataInputStream():jinit_DataInputStream_1( l_byteArrayInputStream )
                    l_name := l_inputStream:readUTF_0()
                    l_nextScore := l_inputStream:readLong_0()
                    l_nextCurrentHighScore := HighScore():jinit_HighScore_4( l_id, l_name, GameInfo_jcls():f_NONE, l_nextScore )
                    IF ( Self:f_recordComparatorInterface:compare_2( l_nextCurrentHighScore:getAsBytes_0(), l_bestHighScore:getAsBytes_0() ) == RecordComparator_jcls():f_FOLLOWS )
                        l_bestHighScore := l_nextCurrentHighScore
                    ENDIF
                ENDIF
            ENDDO
            IF ( l_bestHighScore:getId_0() != JR_I32( - ( 1 ) ) )
                Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"Removing Lowest HighScore: " ):appendlong_1( l_bestHighScore:getScore_0() ):toString_0(), Self, Self:f_commonStrings:f_LOAD )
                l_recordStore:deleteRecord_1( l_bestHighScore:getId_0() )
            ENDIF
        RECOVER USING jvcN75296
            IF ValType( jvcN75296 ) != "C"
                jvcN75296 := JR_Caught( jvcN75296 )
                IF JR_InstanceOf( jvcN75296, "RecordStoreException" )
                l_e := jvcN75296
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"removeLowestHighScore", l_e )
                ELSEIF JR_InstanceOf( jvcN75296, "Exception" )
                l_e := jvcN75296
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"removeLowestHighScore", l_e )
                ELSE
                    Break( jvcN75296 )
                ENDIF
            ENDIF
        ALWAYS
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                IF ( l_recordStore != NIL )
                    PreLogUtil_jcls():put_3( e"Closing RecordStore", Self, e"removeLowestHighScore" )
                    l_recordStore:closeRecordStore_0()
                ENDIF
            RECOVER USING jvcN75304
                IF ValType( jvcN75304 ) != "C"
                    jvcN75304 := JR_Caught( jvcN75304 )
                    IF JR_InstanceOf( jvcN75304, "RecordStoreException" )
                    l_e := jvcN75304
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"removeLowestHighScore", l_e )
                    ELSE
                        Break( jvcN75304 )
                    ENDIF
                ENDIF
            END SEQUENCE
        END SEQUENCE
    RETURN NIL

    
METHOD load_0() CLASS RecordStoreHighScores
   LOCAL l_recordStore, l_recordEnum, l_recordAsBytes, l_byteArrayInputStream, l_inputStream, l_id, l_name, l_score, l_newHighScore, l_list, l_size, l_lastIndex, l_index, jvforN77891, l_highScore, jvcN77579, l_e, jvcN76860, jvcN76868
        l_recordStore := NullRecordStore_jcls():f_NULL_RECORD_STORE
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_recordStore := RecordStore_jcls():openRecordStore_2( ::getRecordId_1( Self:f_abeClientInformation ), .T. )
            ::setList_1( BasicArrayListD():jinit_BasicArrayListD_0() )
            l_recordEnum := l_recordStore:enumerateRecords_3( NullRecordFilter_jcls():f_NULL_RECORD_FILTER, NullRecordComparator_jcls():f_NULL_RECORD_COMPARATOR, .T. )
            l_recordAsBytes := NIL
            l_byteArrayInputStream := NIL
            l_inputStream := NIL
            DO WHILE l_recordEnum:hasNextElement_0()
                l_id := l_recordEnum:nextRecordId_0()
                l_recordAsBytes := Self:f_tsUtil:getRecord_2( l_recordStore, l_id )
                IF ( l_recordAsBytes != NIL )
                    l_byteArrayInputStream := ByteArrayInputStream():jinit_ByteArrayInputStream_1( l_recordAsBytes )
                    l_inputStream := DataInputStream():jinit_DataInputStream_1( l_byteArrayInputStream )
                    BEGIN SEQUENCE WITH {| e | Break( e ) }
                        l_name := l_inputStream:readUTF_0()
                        l_score := l_inputStream:readLong_0()
                        l_newHighScore := HighScore():jinit_HighScore_4( l_id, l_name, GameInfo_jcls():f_NONE, l_score )
                        l_list := ::getList_0()
                        l_size := l_list:size_0()
                        l_lastIndex := l_size
                        l_index := 0
                        jvforN77891 := .T.
                        DO WHILE IIF( jvforN77891, ( jvforN77891 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                            l_highScore := l_list:f_objectArray[ l_index + 1 ]
                            IF ( Self:f_recordComparatorInterface:compare_2( l_newHighScore:getAsBytes_0(), l_highScore:getAsBytes_0() ) == RecordComparator_jcls():f_PRECEDES )
                                l_lastIndex := l_index
                                EXIT
                            ENDIF
                        ENDDO
                        l_list:addAt_2( l_lastIndex, l_newHighScore )
                    RECOVER USING jvcN77579
                        IF ValType( jvcN77579 ) != "C"
                            jvcN77579 := JR_Caught( jvcN77579 )
                            IF JR_InstanceOf( jvcN77579, "EOFException" )
                            l_e := jvcN77579
                        Self:f_logUtil:put_4( e"EOF", Self, Self:f_commonStrings:f_LOAD, l_e )
                        Break( JR_Throwable( l_e ) )
                            ELSE
                                Break( jvcN77579 )
                            ENDIF
                        ENDIF
                    END SEQUENCE
                ENDIF
            ENDDO
        RECOVER USING jvcN76860
            IF ValType( jvcN76860 ) != "C"
                jvcN76860 := JR_Caught( jvcN76860 )
                IF JR_InstanceOf( jvcN76860, "RecordStoreNotFoundException" )
                l_e := jvcN76860
            Self:f_logUtil:put_4( e"No High Scores", Self, Self:f_commonStrings:f_LOAD, l_e )
                ELSEIF JR_InstanceOf( jvcN76860, "RecordStoreException" )
                l_e := jvcN76860
            Self:f_logUtil:put_4( Self:f_commonStrings:f_UNKNOWN, Self, Self:f_commonStrings:f_LOAD, l_e )
                ELSEIF JR_InstanceOf( jvcN76860, "IOException" )
                l_e := jvcN76860
            Self:f_logUtil:put_4( Self:f_commonStrings:f_UNKNOWN, Self, Self:f_commonStrings:f_LOAD, l_e )
                ELSEIF JR_InstanceOf( jvcN76860, "Exception" )
                l_e := jvcN76860
            Self:f_logUtil:put_4( Self:f_commonStrings:f_UNKNOWN, Self, Self:f_commonStrings:f_LOAD, l_e )
                ELSE
                    Break( jvcN76860 )
                ENDIF
            ENDIF
        ALWAYS
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                IF ( l_recordStore != NIL )
                    PreLogUtil_jcls():put_3( e"Closing RecordStore", Self, Self:f_commonStrings:f_LOAD )
                    l_recordStore:closeRecordStore_0()
                ENDIF
            RECOVER USING jvcN76868
                IF ValType( jvcN76868 ) != "C"
                    jvcN76868 := JR_Caught( jvcN76868 )
                    IF JR_InstanceOf( jvcN76868, "RecordStoreException" )
                    l_e := jvcN76868
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_LOAD, l_e )
                    ELSE
                        Break( jvcN76868 )
                    ENDIF
                ENDIF
            END SEQUENCE
        END SEQUENCE
    RETURN NIL

    
METHOD isTooManyHighScores_0() CLASS RecordStoreHighScores
        IF ( ( ::getList_0() != NIL ) .AND. ( ::getList_0():size_0() < Self:f_MAXHIGHSCORES ) )
            RETURN .F.
        ELSE
            Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"HighScores RecordStore Max Reached: " ):appendint_1( Self:f_MAXHIGHSCORES ):toString_0(), Self, e"isTooManyHighScores" )
            RETURN .T.
        ENDIF
    RETURN NIL

    
METHOD isBestScore_1(l_newHighScore) CLASS RecordStoreHighScores
   LOCAL jvrv, jvx := "", l_list, l_size, l_index, jvforN79116, l_highScore, jvcN78989, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( ! ::isTooManyHighScores_0() )
                Self:f_logUtil:putF_3( e"Slot Available for a High Score", Self, e"isBestScore" )
                jvrv := .T.
                jvx := "r"
                Break( JR_Esc() )
            ELSE
                l_list := ::getList_0()
                l_size := l_list:size_0()
                l_index := 0
                jvforN79116 := .T.
                DO WHILE IIF( jvforN79116, ( jvforN79116 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                    l_highScore := l_list:f_objectArray[ l_index + 1 ]
                    IF ( Self:f_recordComparatorInterface:compare_2( l_newHighScore:getAsBytes_0(), l_highScore:getAsBytes_0() ) == RecordComparator_jcls():f_FOLLOWS )
                        Self:f_logUtil:putF_3( e"Obtained a High Score", Self, e"isBestScore" )
                        jvrv := .T.
                        jvx := "r"
                        EXIT
                    ENDIF
                ENDDO
                IF jvx == "r"
                    Break( JR_Esc() )
                ENDIF
            ENDIF
            Self:f_logUtil:putF_3( e"Not a High Score", Self, e"isBestScore" )
            jvrv := .F.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN78989
            IF ValType( jvcN78989 ) != "C"
                jvcN78989 := JR_Caught( jvcN78989 )
                IF JR_InstanceOf( jvcN78989, "Exception" )
                l_e := jvcN78989
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_ADD, l_e )
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN78989 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toString_0() CLASS RecordStoreHighScores
   LOCAL l_stringBuffer, l_list, l_size, l_index, jvforN79868, l_highScore
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( ::HighScores:toString_0() )
        l_list := ::getList_0()
        l_size := l_list:size_0()
        l_index := 0
        jvforN79868 := .T.
        DO WHILE IIF( jvforN79868, ( jvforN79868 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_highScore := l_list:f_objectArray[ l_index + 1 ]
            l_stringBuffer:append_1( l_highScore:getScoreString_0() )
            l_stringBuffer:append_1( CommonSeps_jcls():getInstance_0():f_COMMA_SEP )
        ENDDO
        RETURN l_stringBuffer:toString_0()



