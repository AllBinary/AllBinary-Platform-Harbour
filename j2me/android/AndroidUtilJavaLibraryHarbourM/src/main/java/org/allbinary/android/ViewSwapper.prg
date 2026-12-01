// Generated Code Do Not Modify
// package org.allbinary.android
#include "hbclass.ch"

CREATE CLASS ViewSwapper INHERIT JObject
   VAR f_rootViewId INIT 0
   VAR f_activity
   VAR f_currentMainViewId INIT 0
   VAR f_mainViewArray
   VAR f_topViewArray
   METHOD initFields_ViewSwapper()
   METHOD jinit_ViewSwapper_2(l_activity, l_rootViewId)
   METHOD setMainViews_1(l_viewArray)
   METHOD setTopViewArray_1(l_topViewArray)
   METHOD setMainView_1(l_id)
ENDCLASS

CREATE CLASS ViewSwapper_jstatics
   VAR f_NULL_VIEW_ARRAY
   METHOD jclinit()
ENDCLASS

FUNCTION ViewSwapper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ViewSwapper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ViewSwapper_jstatics
    ::f_NULL_VIEW_ARRAY := JR_NewArray( 0, NIL )
   RETURN Self

METHOD initFields_ViewSwapper() CLASS ViewSwapper
   ViewSwapper_jcls()
    ::f_currentMainViewId := JR_I32( - ( 1 ) )
    ::f_mainViewArray := ViewSwapper_jcls():f_NULL_VIEW_ARRAY
    ::f_topViewArray := ViewSwapper_jcls():f_NULL_VIEW_ARRAY
   RETURN Self

    
METHOD jinit_ViewSwapper_2(l_activity, l_rootViewId) CLASS ViewSwapper
   ::JObject:jinit_JObject_0()
   ::initFields_ViewSwapper()
        Self:f_activity := l_activity
        Self:f_rootViewId := l_rootViewId
   RETURN Self

    
METHOD setMainViews_1(l_viewArray) CLASS ViewSwapper
        Self:f_mainViewArray := l_viewArray
    RETURN NIL

    
METHOD setTopViewArray_1(l_topViewArray) CLASS ViewSwapper
        Self:f_topViewArray := l_topViewArray
    RETURN NIL

    
METHOD setMainView_1(l_id) CLASS ViewSwapper
   LOCAL l_viewGroup, l_index, jvforN66405, jvforN66536, jvforN66722, jvforN66936
        l_viewGroup := Self:f_activity:findViewById_1( Self:f_rootViewId )
        IF ( l_id != Self:f_currentMainViewId )
            l_index := 0
            jvforN66405 := .T.
            DO WHILE IIF( jvforN66405, ( jvforN66405 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( Self:f_topViewArray ) ) )
                l_viewGroup:removeView_1( Self:f_topViewArray[ l_index + 1 ] )
            ENDDO
            l_index := 0
            jvforN66536 := .T.
            DO WHILE IIF( jvforN66536, ( jvforN66536 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( Self:f_mainViewArray ) ) )
                IF ( ! JR_Eq( l_id, Self:f_mainViewArray[ l_index + 1 ]:getId_0() ) )
                    l_viewGroup:removeView_1( Self:f_mainViewArray[ l_index + 1 ] )
                ENDIF
            ENDDO
            l_index := 0
            jvforN66722 := .T.
            DO WHILE IIF( jvforN66722, ( jvforN66722 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( Self:f_mainViewArray ) ) )
                IF ( JR_Eq( l_id, Self:f_mainViewArray[ l_index + 1 ]:getId_0() ) )
                    l_viewGroup:addView_1( Self:f_mainViewArray[ l_index + 1 ] )
                    Self:f_currentMainViewId := l_id
                ENDIF
            ENDDO
            l_index := 0
            jvforN66936 := .T.
            DO WHILE IIF( jvforN66936, ( jvforN66936 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( Self:f_topViewArray ) ) )
                l_viewGroup:addView_1( Self:f_topViewArray[ l_index + 1 ] )
            ENDDO
        ENDIF
    RETURN NIL



