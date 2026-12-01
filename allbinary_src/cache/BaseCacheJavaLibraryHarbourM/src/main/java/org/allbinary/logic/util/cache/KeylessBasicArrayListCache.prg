// Generated Code Do Not Modify
// package org.allbinary.logic.util.cache
#include "hbclass.ch"

CREATE CLASS KeylessBasicArrayListCache INHERIT IndexedBasicArrayListCache
   VAR f_logUtil
   VAR f_basicArrayListUtil
   MESSAGE initFields_KeylessBasicArrayListCache METHOD jm1()
   METHOD jinit_KeylessBasicArrayListCache_0()
   METHOD get_0()
   METHOD clear_0()
   METHOD log_0()
ENDCLASS

CREATE CLASS KeylessBasicArrayListCache_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION KeylessBasicArrayListCache_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := KeylessBasicArrayListCache_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS KeylessBasicArrayListCache_jstatics
   RETURN Self

METHOD jm1() CLASS KeylessBasicArrayListCache
   KeylessBasicArrayListCache_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_basicArrayListUtil := BasicArrayListUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_KeylessBasicArrayListCache_0() CLASS KeylessBasicArrayListCache
   ::IndexedBasicArrayListCache:jinit_IndexedBasicArrayListCache_0()
   ::initFields_KeylessBasicArrayListCache()
   RETURN Self

    
METHOD get_0() CLASS KeylessBasicArrayListCache
   LOCAL l_list, jvrv, jvx := "", jvcN68066, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( Self:f_index >= Self:f_list:size_0() )
                ::addDefault_0()
            ENDIF
            l_list := ::getAt_1( ( Self:f_index++ ) )
            jvrv := l_list
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68066
            IF ValType( jvcN68066 ) != "C"
                jvcN68066 := JR_Caught( jvcN68066 )
                IF JR_InstanceOf( jvcN68066, "Exception" )
                l_e := jvcN68066
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_GET, l_e )
            RETURN Self:f_basicArrayListUtil:getImmutableInstance_0()
                ELSE
                    Break( jvcN68066 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD clear_0() CLASS KeylessBasicArrayListCache
   LOCAL l_basicArrayList, l_index, jvforN68428
        ::IndexedBasicArrayListCache:clear_0()
        l_basicArrayList := NIL
        l_index := JR_I32( Self:f_list:size_0() - 1 )
        jvforN68428 := .T.
        DO WHILE IIF( jvforN68428, ( jvforN68428 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            l_basicArrayList := (Self:f_list:f_objectArray[ l_index + 1 ])
            l_basicArrayList:clear_0()
        ENDDO
    RETURN NIL

    
METHOD log_0() CLASS KeylessBasicArrayListCache
   LOCAL l_stringBuffer, l_S_LABEL, l_basicArrayList, l_index, jvforN68823
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"S: " )
        l_stringBuffer:appendint_1( Self:f_list:size_0() )
        l_S_LABEL := e" s: "
        l_basicArrayList := NIL
        l_index := JR_I32( Self:f_list:size_0() - 1 )
        jvforN68823 := .T.
        DO WHILE IIF( jvforN68823, ( jvforN68823 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            l_stringBuffer:append_1( l_S_LABEL )
            l_basicArrayList := (Self:f_list:f_objectArray[ l_index + 1 ])
            l_stringBuffer:appendint_1( l_basicArrayList:size_0() )
        ENDDO
        RETURN l_stringBuffer:toString_0()



