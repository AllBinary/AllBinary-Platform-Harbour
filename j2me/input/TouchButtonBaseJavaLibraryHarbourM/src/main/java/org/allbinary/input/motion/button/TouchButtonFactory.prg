// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
#include "hbclass.ch"

CREATE CLASS TouchButtonFactory INHERIT JObject
   VAR f_LIST_4
   VAR f_list_0
   VAR f_savedList
   VAR f_saved INIT .F.
   METHOD initFields_TouchButtonFactory()
   METHOD jinit_TouchButtonFactory_0()
   METHOD defaultList_0()
   METHOD toggle_2(l_save, l_list)
   METHOD setList_1(l_list)
   METHOD getList_0()
ENDCLASS

CREATE CLASS TouchButtonFactory_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TouchButtonFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TouchButtonFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TouchButtonFactory_jstatics
    ::f_SINGLETON := TouchButtonFactory():jinit_TouchButtonFactory_0()
   RETURN Self

METHOD initFields_TouchButtonFactory() CLASS TouchButtonFactory
   TouchButtonFactory_jcls()
    ::f_LIST_4 := BasicArrayListUtil_jcls():getInstance_0():getImmutableInstance_0()
    ::f_list_0 := Self:f_LIST_4
    ::f_savedList := Self:f_LIST_4
    ::f_saved := .F.
   RETURN Self

    
METHOD getInstance_0() CLASS TouchButtonFactory_jstatics
        RETURN TouchButtonFactory_jcls():f_SINGLETON

    
METHOD jinit_TouchButtonFactory_0() CLASS TouchButtonFactory
   ::JObject:jinit_JObject_0()
   ::initFields_TouchButtonFactory()
   RETURN Self

    
METHOD defaultList_0() CLASS TouchButtonFactory
        Self:f_list_0 := Self:f_LIST_4
        ::toggle_2( .F., Self:f_LIST_4 )
    RETURN NIL

    
METHOD toggle_2(l_save, l_list) CLASS TouchButtonFactory
        IF ( ! JR_Eq( l_list, BasicArrayListUtil_jcls():getInstance_0():getImmutableInstance_0() ) )
            Self:f_savedList := l_list
            IF ( ! Self:f_saved )
                Self:f_list_0 := Self:f_savedList
            ENDIF
        ELSE
            IF l_save
                IF ( ! Self:f_saved )
                    Self:f_saved := .T.
                    Self:f_savedList := Self:f_list_0
                    Self:f_list_0 := Self:f_LIST_4
                ELSE
                ENDIF
            ELSE
                Self:f_list_0 := Self:f_savedList
                Self:f_saved := .F.
            ENDIF
        ENDIF
    RETURN NIL

    
METHOD setList_1(l_list) CLASS TouchButtonFactory
        IF ( l_list == NIL )
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Null List" ) ) )
        ENDIF
        Self:f_list_0 := l_list
    RETURN NIL

    
METHOD getList_0() CLASS TouchButtonFactory
        RETURN Self:f_list_0



