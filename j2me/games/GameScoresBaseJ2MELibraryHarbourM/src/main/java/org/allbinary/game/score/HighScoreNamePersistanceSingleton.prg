// Generated Code Do Not Modify
// package org.allbinary.game.score
#include "hbclass.ch"

CREATE CLASS HighScoreNamePersistanceSingleton INHERIT JObject
   VAR f_logUtil
   VAR f_tsUtil
   VAR f_commonStrings
   VAR f_platformRecordIdUtil
   VAR f_RECORD_ID
   VAR f_name
   VAR f_nameBasicArrayList
   MESSAGE initFields_HighScoreNamePersistanceSingleton METHOD jm1()
   MESSAGE jinit_HighScoreNamePersistanceSingleton_0 METHOD jm2()
   METHOD clear_0()
   METHOD deleteAll_2(l_abeClientInformation, l_gameInfo)
   METHOD getRecordId_1(l_abeClientInformation)
   METHOD delete_3(l_abeClientInformation, l_gameInfo, l_deleteId)
   METHOD getIds_0()
   METHOD load_2(l_abeClientInformation, l_gameInfo)
   METHOD save_3(l_abeClientInformation, l_gameInfo, l_name)
ENDCLASS

CREATE CLASS HighScoreNamePersistanceSingleton_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION HighScoreNamePersistanceSingleton_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HighScoreNamePersistanceSingleton_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HighScoreNamePersistanceSingleton_jstatics
    ::f_SINGLETON := HighScoreNamePersistanceSingleton():jinit_HighScoreNamePersistanceSingleton_0()
   RETURN Self

METHOD jm1() CLASS HighScoreNamePersistanceSingleton
   HighScoreNamePersistanceSingleton_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_tsUtil := TsUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_platformRecordIdUtil := PlatformRecordIdUtil_jcls():getInstance_0()
    ::f_RECORD_ID := e"_SN"
    ::f_name := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
    ::f_nameBasicArrayList := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

METHOD jm2() CLASS HighScoreNamePersistanceSingleton
   ::JObject:jinit_JObject_0()
   ::initFields_HighScoreNamePersistanceSingleton()
   RETURN Self

    
METHOD getInstance_0() CLASS HighScoreNamePersistanceSingleton_jstatics
        RETURN HighScoreNamePersistanceSingleton_jcls():f_SINGLETON

    
METHOD clear_0() CLASS HighScoreNamePersistanceSingleton
        Self:f_name := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
    RETURN NIL

    
METHOD deleteAll_2(l_abeClientInformation, l_gameInfo) CLASS HighScoreNamePersistanceSingleton
   LOCAL l_size, l_index, jvforN72799, l_integer
        l_size := Self:f_nameBasicArrayList:size_0()
        l_index := 0
        jvforN72799 := .T.
        DO WHILE IIF( jvforN72799, ( jvforN72799 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_integer := Self:f_nameBasicArrayList:f_objectArray[ l_index + 1 ]
            ::delete_3( l_abeClientInformation, l_gameInfo, l_integer:intValue_0() )
        ENDDO
        ::clear_0()
    RETURN NIL

    
METHOD getRecordId_1(l_abeClientInformation) CLASS HighScoreNamePersistanceSingleton
        RETURN Self:f_platformRecordIdUtil:getRecordId_2( l_abeClientInformation, Self:f_RECORD_ID )

    
METHOD delete_3(l_abeClientInformation, l_gameInfo, l_deleteId) CLASS HighScoreNamePersistanceSingleton
   LOCAL l_recordStore, jvcN73249, l_e
        l_recordStore := NullRecordStore_jcls():f_NULL_RECORD_STORE
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"Deleting: " ):appendint_1( l_deleteId ):toString_0(), Self, Self:f_commonStrings:f_delete_0 )
            l_recordStore := RecordStore_jcls():openRecordStore_2( ::getRecordId_1( l_abeClientInformation ), .T. )
            l_recordStore:deleteRecord_1( l_deleteId )
        RECOVER USING jvcN73249
            IF ValType( jvcN73249 ) != "C"
                jvcN73249 := JR_Caught( jvcN73249 )
                IF JR_InstanceOf( jvcN73249, "Exception" )
                l_e := jvcN73249
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN73249 )
                ENDIF
            ENDIF
        ALWAYS
            IF ( l_recordStore != NIL )
                PreLogUtil_jcls():put_3( e"Closing RecordStore", Self, Self:f_commonStrings:f_delete_0 )
                l_recordStore:closeRecordStore_0()
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD getIds_0() CLASS HighScoreNamePersistanceSingleton
        RETURN Self:f_nameBasicArrayList

    
METHOD load_2(l_abeClientInformation, l_gameInfo) CLASS HighScoreNamePersistanceSingleton
   LOCAL l_recordStore, l_LOADING_ID, l_recordEnum, l_smallIntegerSingletonFactory, l_recordAsBytes, l_byteArrayInputStream, l_inputStream, l_id, jvcN73798, l_e, jvcN73806
        l_recordStore := NullRecordStore_jcls():f_NULL_RECORD_STORE
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( JR_Eq( Self:f_name, StringUtil_jcls():getInstance_0():f_EMPTY_STRING ) )
                l_LOADING_ID := e"Loading id: "
                l_recordStore := RecordStore_jcls():openRecordStore_2( ::getRecordId_1( l_abeClientInformation ), .T. )
                l_recordEnum := l_recordStore:enumerateRecords_3( NullRecordFilter_jcls():f_NULL_RECORD_FILTER, NullRecordComparator_jcls():f_NULL_RECORD_COMPARATOR, .T. )
                l_smallIntegerSingletonFactory := SmallIntegerSingletonFactory_jcls():getInstance_0()
                l_recordAsBytes := NIL
                l_byteArrayInputStream := NIL
                l_inputStream := NIL
                DO WHILE l_recordEnum:hasNextElement_0()
                    l_id := l_recordEnum:nextRecordId_0()
                    Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( l_LOADING_ID ):appendint_1( l_id ):toString_0(), Self, Self:f_commonStrings:f_LOAD )
                    l_recordAsBytes := Self:f_tsUtil:getRecord_2( l_recordStore, l_id )
                    l_byteArrayInputStream := ByteArrayInputStream():jinit_ByteArrayInputStream_1( l_recordAsBytes )
                    l_inputStream := DataInputStream():jinit_DataInputStream_1( l_byteArrayInputStream )
                    DO WHILE ( l_inputStream:available_0() > 0 )
                        Self:f_name := l_inputStream:readUTF_0()
                    ENDDO
                    Self:f_nameBasicArrayList:add_1( l_smallIntegerSingletonFactory:getAt_1( l_id ) )
                ENDDO
            ENDIF
        RECOVER USING jvcN73798
            IF ValType( jvcN73798 ) != "C"
                jvcN73798 := JR_Caught( jvcN73798 )
                IF JR_InstanceOf( jvcN73798, "Exception" )
                l_e := jvcN73798
            ::save_3( l_abeClientInformation, l_gameInfo, Self:f_name )
            Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_commonStrings:f_EXCEPTION_LABEL ):append_1( ExceptionUtil_jcls():getInstance_0():getStackTrace_1( l_e ) ):toString_0(), Self, Self:f_commonStrings:f_LOAD )
                ELSE
                    Break( jvcN73798 )
                ENDIF
            ENDIF
        ALWAYS
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                IF ( l_recordStore != NIL )
                    PreLogUtil_jcls():put_3( e"Closing RecordStore", Self, Self:f_commonStrings:f_LOAD )
                    l_recordStore:closeRecordStore_0()
                ENDIF
            RECOVER USING jvcN73806
                IF ValType( jvcN73806 ) != "C"
                    jvcN73806 := JR_Caught( jvcN73806 )
                    IF JR_InstanceOf( jvcN73806, "RecordStoreException" )
                    l_e := jvcN73806
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_LOAD, l_e )
                    ELSE
                        Break( jvcN73806 )
                    ENDIF
                ENDIF
            END SEQUENCE
        END SEQUENCE
        RETURN Self:f_name

    
METHOD save_3(l_abeClientInformation, l_gameInfo, l_name) CLASS HighScoreNamePersistanceSingleton
   LOCAL l_recordStore, l_byteArrayOutputStream, l_outputStream, l_savedGameBytes, jvcN75208, l_e, jvcN75216
        l_recordStore := NullRecordStore_jcls():f_NULL_RECORD_STORE
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"Saving: " ):append_1( l_name ):toString_0(), Self, Self:f_commonStrings:f_SAVE )
            l_recordStore := RecordStore_jcls():openRecordStore_2( ::getRecordId_1( l_abeClientInformation ), .T. )
            l_byteArrayOutputStream := ByteArrayOutputStream():jinit_ByteArrayOutputStream_0()
            l_outputStream := DataOutputStream():jinit_DataOutputStream_1( l_byteArrayOutputStream )
            l_outputStream:writeUTF_1( l_name )
            l_savedGameBytes := l_byteArrayOutputStream:toByteArray_0()
            l_recordStore:addRecord_3( l_savedGameBytes, 0, Len( l_savedGameBytes ) )
            Self:f_name := l_name
        RECOVER USING jvcN75208
            IF ValType( jvcN75208 ) != "C"
                jvcN75208 := JR_Caught( jvcN75208 )
                IF JR_InstanceOf( jvcN75208, "Exception" )
                l_e := jvcN75208
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_SAVE, l_e )
                ELSE
                    Break( jvcN75208 )
                ENDIF
            ENDIF
        ALWAYS
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                IF ( l_recordStore != NIL )
                    PreLogUtil_jcls():put_3( e"Closing RecordStore", Self, Self:f_commonStrings:f_SAVE )
                    l_recordStore:closeRecordStore_0()
                ENDIF
            RECOVER USING jvcN75216
                IF ValType( jvcN75216 ) != "C"
                    jvcN75216 := JR_Caught( jvcN75216 )
                    IF JR_InstanceOf( jvcN75216, "RecordStoreException" )
                    l_e := jvcN75216
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_SAVE, l_e )
                    ELSE
                        Break( jvcN75216 )
                    ENDIF
                ENDIF
            END SEQUENCE
        END SEQUENCE
    RETURN NIL



