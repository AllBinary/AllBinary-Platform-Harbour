// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS InputPersistance INHERIT BasicPersitance
   VAR f_hashtableUtil
   METHOD initFields_InputPersistance()
   METHOD jinit_InputPersistance_1(l_name)
   METHOD loadAll_1(l_abeClientInformation)
   METHOD save_2(l_abeClientInformation, l_hashtable)
ENDCLASS

CREATE CLASS InputPersistance_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InputPersistance_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputPersistance_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputPersistance_jstatics
   RETURN Self

METHOD initFields_InputPersistance() CLASS InputPersistance
   InputPersistance_jcls()
    ::f_hashtableUtil := HashtableUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_InputPersistance_1(l_name) CLASS InputPersistance
        ::BasicPersitance:jinit_BasicPersitance_1( l_name )
        ::initFields_InputPersistance()
   RETURN Self

    
METHOD loadAll_1(l_abeClientInformation) CLASS InputPersistance
   LOCAL l_recordStore, l_recordEnum, l_hashtable, l_stringBuffer, l_smallIntegerSingletonFactory, l_id
        l_recordStore := RecordStore_jcls():openRecordStore_2( ::getRecordId_1( l_abeClientInformation ), .T. )
        l_recordEnum := l_recordStore:enumerateRecords_3( NullRecordFilter_jcls():f_NULL_RECORD_FILTER, NullRecordComparator_jcls():f_NULL_RECORD_COMPARATOR, .T. )
        l_hashtable := NIL
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_smallIntegerSingletonFactory := SmallIntegerSingletonFactory_jcls():getInstance_0()
        l_id := 0
        DO WHILE l_recordEnum:hasNextElement_0()
            l_id := l_recordEnum:nextRecordId_0()
            l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
            Self:f_logUtil:putF_3( l_stringBuffer:append_1( Self:f_persistanceStrings:f_LOADING_ID ):appendint_1( l_id ):toString_0(), Self, Self:f_persistanceStrings:f_LOAD_ALL )
            l_hashtable := StdUtil_jcls():getInstance_0():createHashtable_0()
            Self:f_valueList:add_1( l_hashtable )
            Self:f_idList:add_1( l_smallIntegerSingletonFactory:getAt_1( l_id ) )
        ENDDO
        l_recordStore:closeRecordStore_0()
    RETURN NIL

    
METHOD save_2(l_abeClientInformation, l_hashtable) CLASS InputPersistance
   LOCAL l_recordStore, l_gameActionInput, l_list, l_input, l_inputObjectArray, l_size, l_index, jvforN71301, l_index2, jvforN71426
        PreLogUtil_jcls():put_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_persistanceStrings:f_NOT_SAVING ):append_1( StringUtil_jcls():getInstance_0():toString_1( l_hashtable ) ):toString_0(), Self, Self:f_commonStrings:f_SAVE )
        l_recordStore := RecordStore_jcls():openRecordStore_2( ::getRecordId_1( l_abeClientInformation ), .T. )
        l_gameActionInput := NIL
        l_list := NIL
        l_input := NIL
        l_inputObjectArray := Self:f_hashtableUtil:getKeysAsArray_1( l_hashtable )
        l_size := Len( l_inputObjectArray )
        l_index := 0
        jvforN71301 := .T.
        DO WHILE IIF( jvforN71301, ( jvforN71301 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_gameActionInput := l_inputObjectArray[ l_index + 1 ]
            l_list := l_hashtable:get_1( l_inputObjectArray[ l_index + 1 ] )
            l_index2 := 0
            jvforN71426 := .T.
            DO WHILE IIF( jvforN71426, ( jvforN71426 := .F., .T. ), ( l_index2++, .T. ) ) .AND. ( ( l_index2 < l_list:size_0() ) )
                l_input := l_list:get_1( l_index2 )
            ENDDO
        ENDDO
        l_recordStore:closeRecordStore_0()
    RETURN NIL



