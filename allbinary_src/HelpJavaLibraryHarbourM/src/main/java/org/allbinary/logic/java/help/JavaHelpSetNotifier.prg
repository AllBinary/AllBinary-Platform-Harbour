// Generated Code Do Not Modify
// package org.allbinary.logic.java.help
#include "hbclass.ch"

CREATE CLASS JavaHelpSetNotifier INHERIT JObject
   METHOD initFields_JavaHelpSetNotifier()
   METHOD jinit_JavaHelpSetNotifier_0()
ENDCLASS

CREATE CLASS JavaHelpSetNotifier_jstatics
   VAR f_vector
   METHOD jclinit()
   METHOD get_0()
   METHOD isNotified_1(l_helpSet)
ENDCLASS

FUNCTION JavaHelpSetNotifier_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := JavaHelpSetNotifier_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS JavaHelpSetNotifier_jstatics
    ::f_vector := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

METHOD initFields_JavaHelpSetNotifier() CLASS JavaHelpSetNotifier
   JavaHelpSetNotifier_jcls()
   RETURN Self

    
METHOD jinit_JavaHelpSetNotifier_0() CLASS JavaHelpSetNotifier
   ::JObject:jinit_JObject_0()
   ::initFields_JavaHelpSetNotifier()
   RETURN Self

    
METHOD get_0() CLASS JavaHelpSetNotifier_jstatics
        RETURN JavaHelpSetNotifier_jcls():f_vector

    
METHOD isNotified_1(l_helpSet) CLASS JavaHelpSetNotifier_jstatics
   LOCAL l_isNotified, l_url, l_size, l_urlArray, l_i, jvforN67192, l_nextURL
        l_isNotified := .F.
        l_url := l_helpSet:getHelpSetURL_0()
        l_size := JavaHelpSetNotifier_jcls():f_vector:size_0()
        l_urlArray := JavaHelpSetNotifier_jcls():f_vector:toArray_0()
        l_i := 0
        jvforN67192 := .T.
        DO WHILE IIF( jvforN67192, ( jvforN67192 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_size ) )
            l_nextURL := l_urlArray[ l_i + 1 ]
            IF ( l_url:toString_0():compareTo_1( l_nextURL:toString_0() ) == 0 )
                l_isNotified := .T.
            ENDIF
        ENDDO
        JavaHelpSetNotifier_jcls():f_vector:add_1( l_url )
        RETURN l_isNotified



