// Generated Code Do Not Modify
// package org.allbinary.game.layer.resources
#include "hbclass.ch"

CREATE CLASS BasicGameResources INHERIT JObject
   VAR f_logUtil
   VAR f_RESOURCE
   VAR f_RESOURCE_DESTROY
   METHOD initFields_BasicGameResources()
   METHOD jinit_BasicGameResources_0()
   METHOD init_2(l_ROOT, l_SIZE)
   METHOD append_2(l_ROOT, l_sizeString)
   METHOD getString_0()
ENDCLASS

CREATE CLASS BasicGameResources_jstatics
   VAR f_stringBuffer
   METHOD jclinit()
ENDCLASS

FUNCTION BasicGameResources_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicGameResources_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicGameResources_jstatics
    ::f_stringBuffer := StringMaker():jinit_StringMaker_0()
   RETURN Self

METHOD initFields_BasicGameResources() CLASS BasicGameResources
   BasicGameResources_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_RESOURCE := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
    ::f_RESOURCE_DESTROY := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
   RETURN Self

    
METHOD jinit_BasicGameResources_0() CLASS BasicGameResources
   ::JObject:jinit_JObject_0()
   ::initFields_BasicGameResources()
   RETURN Self

    
METHOD init_2(l_ROOT, l_SIZE) CLASS BasicGameResources
   LOCAL l_scale, jvcN68068, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_scale := GameConfigurationCentral_jcls():getInstance_0():f_SCALE:getValue_0():intValue_0()
            IF ( ( l_scale > 1 ) .AND. ( JR_I32( l_scale - 1 ) < Len( l_SIZE ) ) )
                ::append_2( l_ROOT, l_SIZE[ JR_I32( l_scale - 1 ) + 1 ] )
            ELSE
                Break( JR_Throwable( Exception():jinit_Exception_1( StringMaker():jinit_StringMaker_0():append_1( e"Invalid Value: " ):appendint_1( l_scale ):toString_0() ) ) )
            ENDIF
        RECOVER USING jvcN68068
            IF ValType( jvcN68068 ) != "C"
                jvcN68068 := JR_Caught( jvcN68068 )
                IF JR_InstanceOf( jvcN68068, "Exception" )
                l_e := jvcN68068
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_INIT, l_e )
                ELSE
                    Break( jvcN68068 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD append_2(l_ROOT, l_sizeString) CLASS BasicGameResources
   LOCAL l_DESTROY, l_string
        l_DESTROY := e"_destroy"
        l_string := ::getString_0()
        BasicGameResources_jcls():f_stringBuffer:delete_2( 0, BasicGameResources_jcls():f_stringBuffer:length_0() )
        BasicGameResources_jcls():f_stringBuffer:append_1( l_ROOT )
        BasicGameResources_jcls():f_stringBuffer:append_1( l_string )
        BasicGameResources_jcls():f_stringBuffer:append_1( l_sizeString )
        Self:f_RESOURCE := BasicGameResources_jcls():f_stringBuffer:toString_0()
        BasicGameResources_jcls():f_stringBuffer:delete_2( 0, BasicGameResources_jcls():f_stringBuffer:length_0() )
        BasicGameResources_jcls():f_stringBuffer:append_1( l_ROOT )
        BasicGameResources_jcls():f_stringBuffer:append_1( l_DESTROY )
        BasicGameResources_jcls():f_stringBuffer:append_1( l_string )
        BasicGameResources_jcls():f_stringBuffer:append_1( l_sizeString )
        Self:f_RESOURCE_DESTROY := BasicGameResources_jcls():f_stringBuffer:toString_0()
    RETURN NIL

    
METHOD getString_0() CLASS BasicGameResources
        RETURN GameGraphicsResourceUtil_jcls():getInstance_0():getName_0()



