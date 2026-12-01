// Generated Code Do Not Modify
// package org.allbinary.util
#include "hbclass.ch"

CREATE CLASS BasicArrayList INHERIT JObject
   VAR f_arrayUtil
   VAR f_objectArray
   VAR f_currentIndex INIT 0
   METHOD initFields_BasicArrayList()
   METHOD jinit_BasicArrayList_1(l_objectArray)
   METHOD addAt_2(l_index, l_element)
   METHOD add_1(l_anyType)
   METHOD removeAt_1(l_index)
   METHOD remove_1(l_anyType)
   METHOD removeAll2_1(l_list)
   METHOD addAll2_1(l_list)
   METHOD addAllList_1(l_list)
   METHOD addAll_1(l_newObjectArray)
   METHOD ensureCapacity_1(l_minSize)
   METHOD trimToSize_0()
   METHOD indexOf_1(l_anyType)
   METHOD lastIndexOf_1(l_anyType)
   METHOD get_1(l_index)
   METHOD set_2(l_index, l_element)
   METHOD clear_0()
   METHOD size_0()
   METHOD isEmpty_0()
   METHOD contains_1(l_anyType)
   METHOD toArray_0()
   METHOD toArrayType_1(l_objectArray)
   METHOD clone_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS BasicArrayList_jstatics
   VAR f_SIZE INIT e", Size: "
   METHOD jclinit()
ENDCLASS

FUNCTION BasicArrayList_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicArrayList_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicArrayList_jstatics
   RETURN Self

METHOD initFields_BasicArrayList() CLASS BasicArrayList
   BasicArrayList_jcls()
    ::f_arrayUtil := ArrayUtil_jcls():getInstance_0()
    ::f_currentIndex := 0
   RETURN Self

    
METHOD jinit_BasicArrayList_1(l_objectArray) CLASS BasicArrayList
   ::JObject:jinit_JObject_0()
   ::initFields_BasicArrayList()
        Self:f_objectArray := l_objectArray
   RETURN Self

    
METHOD addAt_2(l_index, l_element) CLASS BasicArrayList
   LOCAL l_stringBuffer
        IF ( ( l_index > Self:f_currentIndex ) .OR. ( l_index < 0 ) )
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( CommonLabels_jcls():getInstance_0():f_INDEX_LABEL )
            l_stringBuffer:appendint_1( l_index )
            l_stringBuffer:append_1( BasicArrayList_jcls():f_SIZE )
            l_stringBuffer:appendint_1( Self:f_currentIndex )
            Break( JR_Throwable( IndexOutOfBoundsException():jinit_IndexOutOfBoundsException_1( l_stringBuffer:toString_0() ) ) )
        ENDIF
        ::ensureCapacity_1( JR_I32( Self:f_currentIndex + 1 ) )
        System_jcls():arraycopy_5( Self:f_objectArray, l_index, Self:f_objectArray, JR_I32( l_index + 1 ), JR_I32( Self:f_currentIndex - l_index ) )
        Self:f_objectArray[ l_index + 1 ] := l_element
        Self:f_currentIndex++
    RETURN NIL

    
METHOD add_1(l_anyType) CLASS BasicArrayList
        ::ensureCapacity_1( JR_I32( Self:f_currentIndex + 1 ) )
        Self:f_objectArray[ ( Self:f_currentIndex++ ) + 1 ] := l_anyType
        RETURN .T.

    
METHOD removeAt_1(l_index) CLASS BasicArrayList
   LOCAL l_stringBuffer, l_oldValue, l_numMoved
        IF ( l_index >= Self:f_currentIndex )
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( CommonLabels_jcls():getInstance_0():f_INDEX_LABEL )
            l_stringBuffer:appendint_1( l_index )
            l_stringBuffer:append_1( BasicArrayList_jcls():f_SIZE )
            l_stringBuffer:appendint_1( Self:f_currentIndex )
            Break( JR_Throwable( IndexOutOfBoundsException():jinit_IndexOutOfBoundsException_1( l_stringBuffer:toString_0() ) ) )
        ENDIF
        l_oldValue := Self:f_objectArray[ l_index + 1 ]
        l_numMoved := JR_I32( JR_I32( Self:f_currentIndex - l_index ) - 1 )
        IF ( l_numMoved > 0 )
            System_jcls():arraycopy_5( Self:f_objectArray, JR_I32( l_index + 1 ), Self:f_objectArray, l_index, l_numMoved )
        ENDIF
        Self:f_objectArray[ ( --Self:f_currentIndex ) + 1 ] := NIL
        RETURN l_oldValue

    
METHOD remove_1(l_anyType) CLASS BasicArrayList
   LOCAL l_index, jvforN69316, l_numMoved, jvforN68914
        IF ( l_anyType == NIL )
            l_index := 0
            jvforN69316 := .T.
            DO WHILE IIF( jvforN69316, ( jvforN69316 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Self:f_currentIndex ) )
                IF ( Self:f_objectArray[ l_index + 1 ] == NIL )
                    l_numMoved := JR_I32( JR_I32( Self:f_currentIndex - l_index ) - 1 )
                    IF ( l_numMoved > 0 )
                        System_jcls():arraycopy_5( Self:f_objectArray, JR_I32( l_index + 1 ), Self:f_objectArray, l_index, l_numMoved )
                    ENDIF
                    Self:f_objectArray[ ( --Self:f_currentIndex ) + 1 ] := NIL
                    RETURN .T.
                ENDIF
            ENDDO
        ELSE
            l_index := 0
            jvforN68914 := .T.
            DO WHILE IIF( jvforN68914, ( jvforN68914 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Self:f_currentIndex ) )
                IF ( ( JR_Eq( l_anyType, Self:f_objectArray[ l_index + 1 ] ) ) .OR. l_anyType:equals_1( Self:f_objectArray[ l_index + 1 ] ) )
                    l_numMoved := JR_I32( JR_I32( Self:f_currentIndex - l_index ) - 1 )
                    IF ( l_numMoved > 0 )
                        System_jcls():arraycopy_5( Self:f_objectArray, JR_I32( l_index + 1 ), Self:f_objectArray, l_index, l_numMoved )
                    ENDIF
                    Self:f_objectArray[ ( --Self:f_currentIndex ) + 1 ] := NIL
                    RETURN .T.
                ENDIF
            ENDDO
        ENDIF
        RETURN .F.

    
METHOD removeAll2_1(l_list) CLASS BasicArrayList
   LOCAL l_result, l_size, l_index, jvforN69804
        l_result := .T.
        l_size := l_list:size_0()
        l_index := 0
        jvforN69804 := .T.
        DO WHILE IIF( jvforN69804, ( jvforN69804 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            IF ::remove_1( l_list:get_1( l_index ) )
            ELSE
                l_result := .F.
            ENDIF
        ENDDO
        RETURN l_result

    
METHOD addAll2_1(l_list) CLASS BasicArrayList
   LOCAL l_listSize, l_index, jvforN70120
        ::ensureCapacity_1( ( Self:f_currentIndex + l_list:f_currentIndex ) )
        l_listSize := l_list:f_currentIndex
        l_index := 0
        jvforN70120 := .T.
        DO WHILE IIF( jvforN70120, ( jvforN70120 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_listSize ) )
            Self:f_objectArray[ ( Self:f_currentIndex++ ) + 1 ] := l_list:f_objectArray[ l_index + 1 ]
        ENDDO
        RETURN .T.

    
METHOD addAllList_1(l_list) CLASS BasicArrayList
   LOCAL l_newObjectArray
        l_newObjectArray := l_list:toArray_0()
        RETURN ::addAll_1( l_newObjectArray )

    
METHOD addAll_1(l_newObjectArray) CLASS BasicArrayList
   LOCAL l_numSize
        l_numSize := Len( l_newObjectArray )
        ::ensureCapacity_1( JR_I32( Self:f_currentIndex + l_numSize ) )
        System_jcls():arraycopy_5( l_newObjectArray, 0, Self:f_objectArray, Self:f_currentIndex, l_numSize )
        Self:f_currentIndex := JR_I32( Self:f_currentIndex + l_numSize )
        RETURN ( l_numSize != 0 )

    
METHOD ensureCapacity_1(l_minSize) CLASS BasicArrayList
   LOCAL l_oldCapacity, l_newCapacity
        l_oldCapacity := Len( Self:f_objectArray )
        IF ( l_minSize > l_oldCapacity )
            l_newCapacity := JR_I32( (hb_bitShift( (JR_I32( l_oldCapacity * 3 )), - hb_bitAnd( 1, 31 ) )) + 1 )
            IF ( l_newCapacity < l_minSize )
                l_newCapacity := l_minSize
            ENDIF
            Self:f_objectArray := Self:f_arrayUtil:copyOf_2( Self:f_objectArray, l_newCapacity )
        ENDIF
    RETURN NIL

    
METHOD trimToSize_0() CLASS BasicArrayList
   LOCAL l_oldCapacity
        l_oldCapacity := Len( Self:f_objectArray )
        IF ( Self:f_currentIndex < l_oldCapacity )
            Self:f_objectArray := Self:f_arrayUtil:copyOf_2( Self:f_objectArray, Self:f_currentIndex )
        ENDIF
    RETURN NIL

    
METHOD indexOf_1(l_anyType) CLASS BasicArrayList
   LOCAL l_i, jvforN71436, jvforN71287
        IF ( l_anyType == NIL )
            l_i := 0
            jvforN71436 := .T.
            DO WHILE IIF( jvforN71436, ( jvforN71436 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < Self:f_currentIndex ) )
                IF ( Self:f_objectArray[ l_i + 1 ] == NIL )
                    RETURN l_i
                ENDIF
            ENDDO
        ELSE
            l_i := 0
            jvforN71287 := .T.
            DO WHILE IIF( jvforN71287, ( jvforN71287 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < Self:f_currentIndex ) )
                IF l_anyType:equals_1( Self:f_objectArray[ l_i + 1 ] )
                    RETURN l_i
                ENDIF
            ENDDO
        ENDIF
        RETURN JR_I32( - ( 1 ) )

    
METHOD lastIndexOf_1(l_anyType) CLASS BasicArrayList
   LOCAL l_i, jvforN71830, jvforN71672
        IF ( l_anyType == NIL )
            l_i := JR_I32( Self:f_currentIndex - 1 )
            jvforN71830 := .T.
            DO WHILE IIF( jvforN71830, ( jvforN71830 := .F., .T. ), ( l_i--, .T. ) ) .AND. ( ( l_i >= 0 ) )
                IF ( Self:f_objectArray[ l_i + 1 ] == NIL )
                    RETURN l_i
                ENDIF
            ENDDO
        ELSE
            l_i := JR_I32( Self:f_currentIndex - 1 )
            jvforN71672 := .T.
            DO WHILE IIF( jvforN71672, ( jvforN71672 := .F., .T. ), ( l_i--, .T. ) ) .AND. ( ( l_i >= 0 ) )
                IF l_anyType:equals_1( Self:f_objectArray[ l_i + 1 ] )
                    RETURN l_i
                ENDIF
            ENDDO
        ENDIF
        RETURN JR_I32( - ( 1 ) )

    
METHOD get_1(l_index) CLASS BasicArrayList
   LOCAL l_stringBuffer
        IF ( l_index >= Self:f_currentIndex )
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( CommonLabels_jcls():getInstance_0():f_INDEX_LABEL )
            l_stringBuffer:appendint_1( l_index )
            l_stringBuffer:append_1( BasicArrayList_jcls():f_SIZE )
            l_stringBuffer:appendint_1( Self:f_currentIndex )
            Break( JR_Throwable( IndexOutOfBoundsException():jinit_IndexOutOfBoundsException_1( l_stringBuffer:toString_0() ) ) )
        ENDIF
        RETURN Self:f_objectArray[ l_index + 1 ]

    
METHOD set_2(l_index, l_element) CLASS BasicArrayList
   LOCAL l_stringBuffer, l_oldValue
        IF ( l_index >= Self:f_currentIndex )
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( CommonLabels_jcls():getInstance_0():f_INDEX_LABEL )
            l_stringBuffer:appendint_1( l_index )
            l_stringBuffer:append_1( BasicArrayList_jcls():f_SIZE )
            l_stringBuffer:appendint_1( Self:f_currentIndex )
            Break( JR_Throwable( IndexOutOfBoundsException():jinit_IndexOutOfBoundsException_1( l_stringBuffer:toString_0() ) ) )
        ENDIF
        l_oldValue := Self:f_objectArray[ l_index + 1 ]
        Self:f_objectArray[ l_index + 1 ] := l_element
        RETURN l_oldValue

    
METHOD clear_0() CLASS BasicArrayList
   LOCAL l_i, jvforN72875
        l_i := 0
        jvforN72875 := .T.
        DO WHILE IIF( jvforN72875, ( jvforN72875 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < Self:f_currentIndex ) )
            Self:f_objectArray[ l_i + 1 ] := NIL
        ENDDO
        Self:f_currentIndex := 0
    RETURN NIL

    
METHOD size_0() CLASS BasicArrayList
        RETURN Self:f_currentIndex

    
METHOD isEmpty_0() CLASS BasicArrayList
        RETURN ( Self:f_currentIndex == 0 )

    
METHOD contains_1(l_anyType) CLASS BasicArrayList
        RETURN ( ::indexOf_1( l_anyType ) >= 0 )

    
METHOD toArray_0() CLASS BasicArrayList
        RETURN Self:f_arrayUtil:copyOf_2( Self:f_objectArray, Self:f_currentIndex )

    
METHOD toArrayType_1(l_objectArray) CLASS BasicArrayList
        IF ( Len( l_objectArray ) < Self:f_currentIndex )
            RETURN Self:f_arrayUtil:copyOfType_3( Self:f_objectArray, Self:f_currentIndex, JR_GetClass( l_objectArray ) )
        ENDIF
        System_jcls():arraycopy_5( Self:f_objectArray, 0, l_objectArray, 0, Self:f_currentIndex )
        IF ( Len( l_objectArray ) > Self:f_currentIndex )
            l_objectArray[ Self:f_currentIndex + 1 ] := NIL
        ENDIF
        RETURN l_objectArray

    
METHOD clone_0() CLASS BasicArrayList
   LOCAL l_size, l_list, l_anyType, l_index, jvforN73820
        l_size := ::size_0()
        l_list := BasicArrayListS():jinit_BasicArrayListS_1( l_size )
        l_anyType := NIL
        l_index := 0
        jvforN73820 := .T.
        DO WHILE IIF( jvforN73820, ( jvforN73820 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_anyType := Self:f_objectArray[ l_index + 1 ]
            l_list:add_1( l_anyType )
        ENDDO
        RETURN l_list

    
METHOD toString_0() CLASS BasicArrayList
   LOCAL l_COMMA_SEP, l_stringBuffer, l_index, jvforN74123
        l_COMMA_SEP := CommonSeps_jcls():getInstance_0():f_COMMA_SEP
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_index := 0
        jvforN74123 := .T.
        DO WHILE IIF( jvforN74123, ( jvforN74123 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Self:f_currentIndex ) )
            l_stringBuffer:append_1( Self:f_objectArray[ l_index + 1 ]:toString_0() )
            l_stringBuffer:append_1( l_COMMA_SEP )
        ENDDO
        RETURN l_stringBuffer:toString_0()



