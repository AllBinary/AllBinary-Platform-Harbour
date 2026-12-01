// Generated Code Do Not Modify
// package views.generic.address
#include "hbclass.ch"

CREATE CLASS StatesView INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   METHOD initFields_StatesView()
   METHOD jifaces()
   METHOD jinit_StatesView_0()
   METHOD toXmlNode_1(l_document)
ENDCLASS

CREATE CLASS StatesView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StatesView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StatesView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StatesView_jstatics
   RETURN Self

METHOD initFields_StatesView() CLASS StatesView
   StatesView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS StatesView
   RETURN " DomNodeInterface " + ::JObject:jifaces()

    
METHOD jinit_StatesView_0() CLASS StatesView
   ::JObject:jinit_JObject_0()
   ::initFields_StatesView()
   RETURN Self

    
METHOD toXmlNode_1(l_document) CLASS StatesView
   LOCAL l_node, l_statesFile, l_lineReader, l_option, jvrv, jvx := "", jvcN70183, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_node := l_document:createElement_1( StreetAddressData_jcls():f_STATES )
            l_statesFile := ( ( URLGLOBALS_jcls():getMainPath_0() + FREEBLISKET_PATH_GLOBALS_jcls():getInstance_0():f_LINEDATAPATH ) + e"states.txt" )
            l_lineReader := LineReader():jinit_LineReader_1( l_statesFile )
            DO WHILE l_lineReader:hasNext_0()
                l_option := l_lineReader:next_0()
                l_node:appendChild_1( ModDomHelper_jcls():createNameValueNodes_3( l_document, StreetAddressData_jcls():f_STATE, l_option ) )
            ENDDO
            jvrv := l_node
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70183
            IF ValType( jvcN70183 ) != "C"
                jvcN70183 := JR_Caught( jvcN70183 )
                IF JR_InstanceOf( jvcN70183, "Exception" )
                l_e := jvcN70183
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, e"toXmlNode", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN70183 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



