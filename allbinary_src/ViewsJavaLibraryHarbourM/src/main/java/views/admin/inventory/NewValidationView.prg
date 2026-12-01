// Generated Code Do Not Modify
// package views.admin.inventory
#include "hbclass.ch"

CREATE CLASS NewValidationView INHERIT InventoryItemView
   METHOD initFields_NewValidationView()
   METHOD jifaces()
   METHOD jinit_NewValidationView_1(l_transformInfoInterface)
   METHOD isValid_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD validationInfo_0()
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS NewValidationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NewValidationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NewValidationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NewValidationView_jstatics
   RETURN Self

METHOD initFields_NewValidationView() CLASS NewValidationView
   NewValidationView_jcls()
   RETURN Self

METHOD jifaces() CLASS NewValidationView
   RETURN " ValidationComponentInterface " + ::InventoryItemView:jifaces()

    
METHOD jinit_NewValidationView_1(l_transformInfoInterface) CLASS NewValidationView
        ::InventoryItemView:jinit_InventoryItemView_2( l_transformInfoInterface, StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
        ::initFields_NewValidationView()
        Self:f_itemInterface := BasicItem():jinit_BasicItem_0()
   RETURN Self

    
METHOD isValid_0() CLASS NewValidationView
   LOCAL jvrv, jvx := "", jvcN70555, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70555
            IF ValType( jvcN70555 ) != "C"
                jvcN70555 := JR_Caught( jvcN70555 )
                IF JR_InstanceOf( jvcN70555, "Exception" )
                l_e := jvcN70555
            RETURN .F.
                ELSE
                    Break( jvcN70555 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS NewValidationView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS NewValidationView
        RETURN NIL

    
METHOD validationInfo_0() CLASS NewValidationView
        RETURN e"Error Creating New Item"

    
METHOD getTransformInfoInterface_0() CLASS NewValidationView
        RETURN ::InventoryItemView:getTransformInfoInterface_0()



