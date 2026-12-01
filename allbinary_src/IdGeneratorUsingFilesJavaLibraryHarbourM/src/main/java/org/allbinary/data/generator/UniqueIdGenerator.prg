// Generated Code Do Not Modify
// package org.allbinary.data.generator
#include "hbclass.ch"

CREATE CLASS UniqueIdGenerator INHERIT JObject
   VAR f_logUtil
   VAR f_newFile
   VAR f_id INIT 0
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
    ::f_id := 0
   RETURN Self

METHOD jifaces() CLASS UniqueIdGenerator
   RETURN " IdGeneratorInterface " + ::JObject:jifaces()

    
METHOD jinit_UniqueIdGenerator_0() CLASS UniqueIdGenerator
   ::JObject:jinit_JObject_0()
   ::initFields_UniqueIdGenerator()
   RETURN Self

    
METHOD initialize_1(l_value) CLASS UniqueIdGenerator
   LOCAL l_idData, jvcN72764, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_newFile:createNewFile_0()
            l_idData := DataOutputStreamFactory_jcls():getInstance_0():getInstanceForAbFile_1( Self:f_newFile )
            l_idData:writeLong_1( l_value )
        RECOVER USING jvcN72764
            IF ValType( jvcN72764 ) != "C"
                jvcN72764 := JR_Caught( jvcN72764 )
                IF JR_InstanceOf( jvcN72764, "Exception" )
                l_e := jvcN72764
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_IDLOGGING )
                l_commonStrings := CommonStrings_jcls():getInstance_0()
                Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, e"initialize", l_e )
            ENDIF
                ELSE
                    Break( jvcN72764 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD setFile_2(l_filePathName, l_name) CLASS UniqueIdGenerator
        Self:f_newFile := AbFile_jcls():createAbFile_1( l_filePathName )
    RETURN NIL

    
METHOD getNext_0() CLASS UniqueIdGenerator
   LOCAL l_idData, l_idOutData, l_idFile, l_idOutFile, l_idLong, jvrv, jvx := "", jvcN73353, l_e, l_commonStrings
        l_idData := NIL
        l_idOutData := NIL
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_idFile := AbFileInputStream_jcls():createFromAbFile_1( Self:f_newFile )
            l_idData := AbDataInputStream():jinit_AbDataInputStream_1( l_idFile )
            Self:f_id := l_idData:readLong_0()
            l_idOutFile := AbFileOutputStream_jcls():createFromAbFile_1( Self:f_newFile )
            l_idOutData := AbDataOutputStream():jinit_AbDataOutputStream_1( l_idOutFile )
            l_idOutData:writeLong_1( JR_I64( Self:f_id + 1 ) )
            l_idLong := Self:f_id
            jvrv := l_idLong:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN73353
            IF ValType( jvcN73353 ) != "C"
                jvcN73353 := JR_Caught( jvcN73353 )
                IF JR_InstanceOf( jvcN73353, "Exception" )
                l_e := jvcN73353
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_IDLOGGING )
                l_commonStrings := CommonStrings_jcls():getInstance_0()
                Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, e"getNext", l_e )
            ENDIF
            RETURN e"Error"
                ELSE
                    Break( jvcN73353 )
                ENDIF
            ENDIF
        ALWAYS
            StreamUtil_jcls():getInstance_0():close_1( l_idData )
            StreamUtil_jcls():getInstance_0():close_1( l_idOutData )
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



