// Generated Code Do Not Modify
// package org.allbinary.game.rand
#include "hbclass.ch"

CREATE CLASS MyRandomFactory INHERIT JObject
   VAR f_mathUtil
   VAR f_rand
   METHOD initFields_MyRandomFactory()
   METHOD jinit_MyRandomFactory_0()
   METHOD setSeed_1(l_seed)
   METHOD getNextInt_1(l_range)
   METHOD getAbsoluteNextInt_1(l_range)
   METHOD getAbsoluteNextIntAllowZero_1(l_range)
   METHOD shuffle_1(l_intArray)
   METHOD shuffleTotal_2(l_intArray, l_shuffleTotal)
   METHOD shuffle2_2(l_intArray, l_intArray2)
   METHOD shuffle2Total_3(l_intArray, l_intArray2, l_shuffleTotal)
ENDCLASS

CREATE CLASS MyRandomFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
   METHOD main_1(l_args)
ENDCLASS

FUNCTION MyRandomFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MyRandomFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MyRandomFactory_jstatics
    ::f_instance := MyRandomFactory():jinit_MyRandomFactory_0()
   RETURN Self

METHOD initFields_MyRandomFactory() CLASS MyRandomFactory
   MyRandomFactory_jcls()
    ::f_mathUtil := MathUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS MyRandomFactory_jstatics
        RETURN MyRandomFactory_jcls():f_instance

    
METHOD jinit_MyRandomFactory_0() CLASS MyRandomFactory
   ::JObject:jinit_JObject_0()
   ::initFields_MyRandomFactory()
        Self:f_rand := JRandom():jinit_JRandom_1( System_jcls():currentTimeMillis_0() )
   RETURN Self

    
METHOD setSeed_1(l_seed) CLASS MyRandomFactory
        Self:f_rand := JRandom():jinit_JRandom_1( l_seed )
    RETURN NIL

    
METHOD getNextInt_1(l_range) CLASS MyRandomFactory
   LOCAL l_div
        l_div := JR_I32( (JR_IDiv( Integer_jcls():f_MAX_VALUE, l_range )) + 1 )
        RETURN (JR_IDiv( Self:f_rand:nextInt_0(), l_div ))

    
METHOD getAbsoluteNextInt_1(l_range) CLASS MyRandomFactory
        RETURN Self:f_mathUtil:abs_1( ::getNextInt_1( l_range ) )

    
METHOD getAbsoluteNextIntAllowZero_1(l_range) CLASS MyRandomFactory
        IF ( l_range == 0 )
            RETURN 0
        ELSE
            RETURN Self:f_mathUtil:abs_1( ::getNextInt_1( l_range ) )
        ENDIF
    RETURN NIL

    
METHOD shuffle_1(l_intArray) CLASS MyRandomFactory
        ::shuffleTotal_2( l_intArray, JR_I32( Len( l_intArray ) * 7 ) )
    RETURN NIL

    
METHOD shuffleTotal_2(l_intArray, l_shuffleTotal) CLASS MyRandomFactory
   LOCAL l_size, l_randomIndex, l_randomIndex2, l_value, l_index, jvforN68063
        l_size := Len( l_intArray )
        l_randomIndex := 0
        l_randomIndex2 := 0
        l_value := 0
        l_index := 0
        jvforN68063 := .T.
        DO WHILE IIF( jvforN68063, ( jvforN68063 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_shuffleTotal ) )
            l_randomIndex := ::getAbsoluteNextIntAllowZero_1( l_size )
            l_randomIndex2 := ::getAbsoluteNextIntAllowZero_1( l_size )
            l_value := l_intArray[ l_randomIndex + 1 ]
            l_intArray[ l_randomIndex + 1 ] := l_intArray[ l_randomIndex2 + 1 ]
            l_intArray[ l_randomIndex2 + 1 ] := l_value
        ENDDO
    RETURN NIL

    
METHOD shuffle2_2(l_intArray, l_intArray2) CLASS MyRandomFactory
        ::shuffle2Total_3( l_intArray, l_intArray2, JR_I32( Len( l_intArray ) * 7 ) )
    RETURN NIL

    
METHOD shuffle2Total_3(l_intArray, l_intArray2, l_shuffleTotal) CLASS MyRandomFactory
   LOCAL l_size, l_randomIndex, l_randomIndex2, l_value, l_value2, l_index, jvforN68710
        l_size := Len( l_intArray )
        l_randomIndex := 0
        l_randomIndex2 := 0
        l_value := 0
        l_value2 := 0
        l_index := 0
        jvforN68710 := .T.
        DO WHILE IIF( jvforN68710, ( jvforN68710 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_shuffleTotal ) )
            l_randomIndex := ::getAbsoluteNextIntAllowZero_1( l_size )
            l_randomIndex2 := ::getAbsoluteNextIntAllowZero_1( l_size )
            l_value := l_intArray[ l_randomIndex + 1 ]
            l_value2 := l_intArray2[ l_randomIndex + 1 ]
            l_intArray[ l_randomIndex + 1 ] := l_intArray[ l_randomIndex2 + 1 ]
            l_intArray[ l_randomIndex2 + 1 ] := l_value
            l_intArray2[ l_randomIndex + 1 ] := l_intArray2[ l_randomIndex2 + 1 ]
            l_intArray2[ l_randomIndex2 + 1 ] := l_value2
        ENDDO
    RETURN NIL

    
METHOD main_1(l_args) CLASS MyRandomFactory_jstatics
   LOCAL l_randomFactory, l_stringBuilder, l_commonSeps, l_size2, l_index, jvforN69398, l_intArray, l_intArray2, l_size, jvforN69789, jvforN69976, jvforN70210, l_found, jvforN70428, l_index2, jvforN70457
        l_randomFactory := MyRandomFactory_jcls():getInstance_0()
        l_stringBuilder := StringMaker():jinit_StringMaker_0()
        l_commonSeps := CommonSeps_jcls():getInstance_0()
        l_size2 := 100
        l_index := 0
        jvforN69398 := .T.
        DO WHILE IIF( jvforN69398, ( jvforN69398 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size2 ) )
            l_stringBuilder:appendint_1( l_randomFactory:getAbsoluteNextInt_1( 3 ) ):append_1( l_commonSeps:f_COMMA )
        ENDDO
        System_jcls():f_out:println_1( l_stringBuilder:toString_0() )
        l_stringBuilder:delete_2( 0, l_stringBuilder:length_0() )
        l_intArray := JR_NewArray( 52, 0 )
        l_intArray2 := JR_NewArray( 52, 0 )
        l_size := Len( l_intArray )
        l_index := 0
        jvforN69789 := .T.
        DO WHILE IIF( jvforN69789, ( jvforN69789 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_intArray[ l_index + 1 ] := l_index
            l_intArray2[ l_index + 1 ] := l_index
        ENDDO
        l_randomFactory:shuffle2_2( l_intArray, l_intArray2 )
        l_index := 0
        jvforN69976 := .T.
        DO WHILE IIF( jvforN69976, ( jvforN69976 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_stringBuilder:appendint_1( l_intArray[ l_index + 1 ] ):append_1( l_commonSeps:f_COMMA )
        ENDDO
        System_jcls():f_out:println_1( l_stringBuilder:toString_0() )
        l_stringBuilder:delete_2( 0, l_stringBuilder:length_0() )
        l_index := 0
        jvforN70210 := .T.
        DO WHILE IIF( jvforN70210, ( jvforN70210 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_stringBuilder:appendint_1( l_intArray2[ l_index + 1 ] ):append_1( l_commonSeps:f_COMMA )
        ENDDO
        System_jcls():f_out:println_1( l_stringBuilder:toString_0() )
        l_found := .F.
        l_index := 0
        jvforN70428 := .T.
        DO WHILE IIF( jvforN70428, ( jvforN70428 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_found := .F.
            l_index2 := 0
            jvforN70457 := .T.
            DO WHILE IIF( jvforN70457, ( jvforN70457 := .F., .T. ), ( l_index2++, .T. ) ) .AND. ( ( l_index2 < l_size ) )
                IF ( l_intArray[ l_index2 + 1 ] == l_index )
                    l_found := .T.
                ENDIF
            ENDDO
            IF ( ! l_found )
                Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )
            ENDIF
        ENDDO
    RETURN NIL



