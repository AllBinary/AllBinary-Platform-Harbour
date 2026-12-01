// Generated Code Do Not Modify
// package org.allbinary.data.generator
#include "hbclass.ch"

CREATE CLASS UniqueIdGenerator INHERIT JObject
   VAR f_logUtil
   VAR f_idGeneratorEntity
   VAR f_name
   METHOD initFields_UniqueIdGenerator()
   METHOD jifaces()
   METHOD jinit_UniqueIdGenerator_0()
   METHOD initialize_1(l_value)
   METHOD setFile_2(l_filePathName, l_name)
   METHOD getNext_0()
ENDCLASS

CREATE CLASS UniqueIdGenerator_jstatics
   VAR f_EXT INIT e".unq"
   METHOD jclinit()
ENDCLASS

FUNCTION UniqueIdGenerator_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UniqueIdGenerator_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UniqueIdGenerator_jstatics
   RETURN Self

METHOD initFields_UniqueIdGenerator() CLASS UniqueIdGenerator
   UniqueIdGenerator_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS UniqueIdGenerator
   RETURN " IdGeneratorInterface " + ::JObject:jifaces()

    
METHOD jinit_UniqueIdGenerator_0() CLASS UniqueIdGenerator
   ::JObject:jinit_JObject_0()
   ::initFields_UniqueIdGenerator()
        Self:f_idGeneratorEntity := IdGeneratorEntityFactory_jcls():getInstance_0()
   RETURN Self

    
METHOD initialize_1(l_value) CLASS UniqueIdGenerator
   LOCAL l_vector, jvcN73235, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_vector := BasicArrayListD():jinit_BasicArrayListD_0()
            l_vector:add_1( Self:f_name )
            l_vector:add_1( Long_jcls():valueOf_1( l_value ):toString_0() )
            Self:f_idGeneratorEntity:insert_1( l_vector )
        RECOVER USING jvcN73235
            IF ValType( jvcN73235 ) != "C"
                jvcN73235 := JR_Caught( jvcN73235 )
                IF JR_InstanceOf( jvcN73235, "Exception" )
                l_e := jvcN73235
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_IDLOGGING )
                l_commonStrings := CommonStrings_jcls():getInstance_0()
                Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, e"initialize", l_e )
            ENDIF
                ELSE
                    Break( jvcN73235 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD setFile_2(l_filePathName, l_name) CLASS UniqueIdGenerator
        Self:f_name := l_name
    RETURN NIL

    
METHOD getNext_0() CLASS UniqueIdGenerator
   LOCAL l_idLong, l_newValue, jvrv, jvx := "", jvcN73759, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_idLong := Self:f_idGeneratorEntity:get_1( Self:f_name )
            l_newValue := Long_jcls():valueOf_1( JR_I64( l_idLong:longValue_0() + 1 ) )
            Self:f_idGeneratorEntity:update_2( Self:f_name, l_newValue )
            jvrv := l_idLong:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN73759
            IF ValType( jvcN73759 ) != "C"
                jvcN73759 := JR_Caught( jvcN73759 )
                IF JR_InstanceOf( jvcN73759, "Exception" )
                l_e := jvcN73759
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_IDLOGGING )
                l_commonStrings := CommonStrings_jcls():getInstance_0()
                Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, e"getNext", l_e )
            ENDIF
            RETURN e"Error"
                ELSE
                    Break( jvcN73759 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



