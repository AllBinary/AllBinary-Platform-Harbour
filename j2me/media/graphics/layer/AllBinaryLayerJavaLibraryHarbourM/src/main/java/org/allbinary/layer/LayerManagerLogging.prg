// Generated Code Do Not Modify
// package org.allbinary.layer
#include "hbclass.ch"

CREATE CLASS LayerManagerLogging INHERIT LayerManagerLoggingBase
   VAR f_logUtil
   VAR f_stringBuilder
   VAR f_APPEND
   VAR f_APPEND_
   VAR f__AT_
   VAR f_ATTEMPT_REMOVE_
   VAR f_REMOVE_
   VAR f_REMOVE
   VAR f_DID_NOT_REMOVE
   VAR f_CLEAR
   METHOD initFields_LayerManagerLogging()
   METHOD jinit_LayerManagerLogging_0()
   METHOD append_1(l_layerInterface)
   METHOD appendAt_2(l_layerInterface, l_index)
   METHOD remove_1(l_layerInterface)
   METHOD removeResult_3(l_layerManager, l_layerInterface, l_result)
   METHOD log_1(l_layerManager)
   METHOD clear_0()
ENDCLASS

CREATE CLASS LayerManagerLogging_jstatics
   VAR f_instance
   VAR f_removeFailed INIT .F.
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION LayerManagerLogging_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LayerManagerLogging_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LayerManagerLogging_jstatics
    ::f_instance := LayerManagerLogging():jinit_LayerManagerLogging_0()
   RETURN Self

METHOD initFields_LayerManagerLogging() CLASS LayerManagerLogging
   LayerManagerLogging_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_stringBuilder := StringMaker():jinit_StringMaker_0()
    ::f_APPEND := e"append"
    ::f_APPEND_ := e" append: "
    ::f__AT_ := e" at: "
    ::f_ATTEMPT_REMOVE_ := e" Remove Attempt: "
    ::f_REMOVE_ := e" Remove: "
    ::f_REMOVE := e"remove"
    ::f_DID_NOT_REMOVE := e" Did not remove: "
    ::f_CLEAR := e" Clear List"
   RETURN Self

METHOD jinit_LayerManagerLogging_0() CLASS LayerManagerLogging
   ::LayerManagerLoggingBase:jinit_LayerManagerLoggingBase_0()
   ::initFields_LayerManagerLogging()
   RETURN Self

    
METHOD getInstance_0() CLASS LayerManagerLogging_jstatics
        RETURN LayerManagerLogging_jcls():f_instance

    
METHOD append_1(l_layerInterface) CLASS LayerManagerLogging
        Self:f_stringBuilder:delete_2( 0, Self:f_stringBuilder:length_0() )
        Self:f_logUtil:putF_3( Self:f_stringBuilder:appendint_1( TsUtil_jcls():getInstance_0():hashCode_1( Self ) ):append_1( Self:f_APPEND_ ):append_1( l_layerInterface:getName_0() ):toString_0(), Self, Self:f_APPEND )
    RETURN NIL

    
METHOD appendAt_2(l_layerInterface, l_index) CLASS LayerManagerLogging
        Self:f_stringBuilder:delete_2( 0, Self:f_stringBuilder:length_0() )
        Self:f_logUtil:putF_3( Self:f_stringBuilder:appendint_1( TsUtil_jcls():getInstance_0():hashCode_1( Self ) ):append_1( Self:f_APPEND_ ):append_1( l_layerInterface:getName_0() ):append_1( Self:f__AT_ ):appendint_1( l_index ):toString_0(), Self, Self:f_APPEND )
    RETURN NIL

    
METHOD remove_1(l_layerInterface) CLASS LayerManagerLogging
        IF ( l_layerInterface == NIL )
            Self:f_stringBuilder:delete_2( 0, Self:f_stringBuilder:length_0() )
            Self:f_logUtil:putF_3( Self:f_stringBuilder:appendint_1( TsUtil_jcls():getInstance_0():hashCode_1( Self ) ):append_1( Self:f_ATTEMPT_REMOVE_ ):append_1( StringUtil_jcls():getInstance_0():toString_1( l_layerInterface ) ):toString_0(), Self, Self:f_REMOVE )
        ELSE
            Self:f_stringBuilder:delete_2( 0, Self:f_stringBuilder:length_0() )
            Self:f_logUtil:putF_3( Self:f_stringBuilder:appendint_1( TsUtil_jcls():getInstance_0():hashCode_1( Self ) ):append_1( Self:f_ATTEMPT_REMOVE_ ):append_1( l_layerInterface:getName_0() ):toString_0(), Self, Self:f_REMOVE )
        ENDIF
    RETURN NIL

    
METHOD removeResult_3(l_layerManager, l_layerInterface, l_result) CLASS LayerManagerLogging
        IF ( l_layerInterface == NIL )
            Self:f_stringBuilder:delete_2( 0, Self:f_stringBuilder:length_0() )
            Self:f_logUtil:putF_3( Self:f_stringBuilder:appendint_1( TsUtil_jcls():getInstance_0():hashCode_1( Self ) ):append_1( Self:f_REMOVE_ ):append_1( StringUtil_jcls():getInstance_0():toString_1( l_layerInterface ) ):toString_0(), Self, Self:f_REMOVE )
        ELSEIF l_result
            IF LayerManagerLogging_jcls():f_removeFailed
                Self:f_stringBuilder:delete_2( 0, Self:f_stringBuilder:length_0() )
                Self:f_logUtil:putF_3( Self:f_stringBuilder:appendint_1( TsUtil_jcls():getInstance_0():hashCode_1( Self ) ):append_1( Self:f_REMOVE_ ):append_1( l_layerInterface:getName_0() ):toString_0(), Self, Self:f_REMOVE )
            ENDIF
        ELSE
            Self:f_stringBuilder:delete_2( 0, Self:f_stringBuilder:length_0() )
            Self:f_logUtil:putF_3( Self:f_stringBuilder:appendint_1( TsUtil_jcls():getInstance_0():hashCode_1( Self ) ):append_1( Self:f_DID_NOT_REMOVE ):append_1( l_layerInterface:getName_0() ):toString_0(), Self, Self:f_REMOVE )
            LayerManagerLogging_jcls():f_removeFailed := .T.
        ENDIF
    RETURN NIL

    
METHOD log_1(l_layerManager) CLASS LayerManagerLogging
   LOCAL l_size, l_commonSeps, l_allBinaryLayer, l_index, jvforN72940
        Self:f_stringBuilder:delete_2( 0, Self:f_stringBuilder:length_0() )
        l_size := l_layerManager:getSize_0()
        l_commonSeps := CommonSeps_jcls():getInstance_0()
        Self:f_stringBuilder:append_1( Integer_jcls():toHexString_1( TsUtil_jcls():getInstance_0():hashCode_1( l_layerManager ) ) ):append_1( l_commonSeps:f_COLON_SEP )
        Self:f_stringBuilder:appendint_1( l_size ):append_1( l_commonSeps:f_COLON_SEP )
        l_allBinaryLayer := NIL
        l_index := 0
        jvforN72940 := .T.
        DO WHILE IIF( jvforN72940, ( jvforN72940 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_allBinaryLayer := (l_layerManager:getLayerAt_1( l_index ))
            Self:f_stringBuilder:append_1( l_allBinaryLayer:getName_0() ):append_1( l_commonSeps:f_COMMA )
        ENDDO
        Self:f_logUtil:putF_3( Self:f_stringBuilder:toString_0(), Self, Self:f_REMOVE )
    RETURN NIL

    
METHOD clear_0() CLASS LayerManagerLogging
        Self:f_stringBuilder:delete_2( 0, Self:f_stringBuilder:length_0() )
        Self:f_logUtil:putF_3( Self:f_stringBuilder:appendint_1( TsUtil_jcls():getInstance_0():hashCode_1( Self ) ):append_1( Self:f_CLEAR ):toString_0(), Self, Self:f_CLEAR )
    RETURN NIL



