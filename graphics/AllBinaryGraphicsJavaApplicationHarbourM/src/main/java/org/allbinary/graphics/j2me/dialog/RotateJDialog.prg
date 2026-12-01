// Generated Code Do Not Modify
// package org.allbinary.graphics.j2me.dialog
#include "hbclass.ch"

CREATE CLASS RotateJDialog INHERIT JDialog
   VAR f_logUtil
   VAR f_hashMap
   VAR f_angleIncrementJTextField
   VAR f_jButton1
   VAR f_jLabel1
   VAR f_jLabel2
   VAR f_jPanel1
   VAR f_totalRotationJTextField
   METHOD initFields_RotateJDialog()
   METHOD jinit_RotateJDialog_2(l_parent, l_modal)
   METHOD initComponents_0()
   METHOD jButton1ActionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS RotateJDialog_jstatics
   METHOD jclinit()
   METHOD main_1(l_args)
ENDCLASS

FUNCTION RotateJDialog_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RotateJDialog_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RotateJDialog_jstatics
   RETURN Self

METHOD initFields_RotateJDialog() CLASS RotateJDialog
   RotateJDialog_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
   RETURN Self

    
METHOD jinit_RotateJDialog_2(l_parent, l_modal) CLASS RotateJDialog
        ::JDialog:jinit_JDialog_2( l_parent, l_modal )
        ::initFields_RotateJDialog()
        ::initComponents_0()
   RETURN Self

    
METHOD initComponents_0() CLASS RotateJDialog
   LOCAL l_jPanel1Layout, l_layout
        ::f_angleIncrementJTextField := JTextField():jinit_JTextField_0()
        Self:f_jLabel1 := JLabel():jinit_JLabel_0()
        Self:f_totalRotationJTextField := JTextField():jinit_JTextField_0()
        Self:f_jLabel2 := JLabel():jinit_JLabel_0()
        Self:f_jPanel1 := JPanel():jinit_JPanel_0()
        Self:f_jButton1 := JButton():jinit_JButton_0()
        ::setDefaultCloseOperation_1( WindowConstants_jcls():f_DISPOSE_ON_CLOSE )
        Self:f_angleIncrementJTextField:setText_1( e"36" )
        Self:f_jLabel1:setText_1( e"Angle Increment:" )
        Self:f_totalRotationJTextField:setText_1( e"360" )
        Self:f_jLabel2:setText_1( e"Total Angular Rotation:" )
        Self:f_jButton1:setText_1( e"OK" )
        Self:f_jButton1:addActionListener_1( RotateJDialog_RotateJDialog_Anon_a0ab022056():jinit_RotateJDialog_RotateJDialo_e173e34703( Self ) )
        l_jPanel1Layout := GroupLayout():jinit_GroupLayout_1( Self:f_jPanel1 )
        Self:f_jPanel1:setLayout_1( l_jPanel1Layout )
        l_jPanel1Layout:setHorizontalGroup_1( l_jPanel1Layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_jPanel1Layout:createSequentialGroup_0():addGap_3( 62, 62, 62 ):addComponent_1( ::f_jButton1 ):addContainerGap_2( 62, Short_jcls():f_MAX_VALUE ) ) )
        l_jPanel1Layout:setVerticalGroup_1( l_jPanel1Layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addComponent_1( ::f_jButton1 ) )
        l_layout := GroupLayout():jinit_GroupLayout_1( ::getContentPane_0() )
        ::getContentPane_0():setLayout_1( l_layout )
        l_layout:setHorizontalGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_layout:createSequentialGroup_0():addContainerGap_0():addGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_TRAILING ):addComponent_1( ::f_jLabel1 ):addComponent_1( ::f_jLabel2 ) ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_UNRELATED ):addGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addComponent_5( ::f_totalRotationJTextField, GroupLayout_jcls():f_Alignment:f_TRAILING, GroupLayout_jcls():f_DEFAULT_SIZE, 31, Short_jcls():f_MAX_VALUE ):addComponent_5( ::f_angleIncrementJTextField, GroupLayout_jcls():f_Alignment:f_TRAILING, GroupLayout_jcls():f_PREFERRED_SIZE, 31, GroupLayout_jcls():f_PREFERRED_SIZE ) ):addContainerGap_0() ):addComponent_5( ::f_jPanel1, GroupLayout_jcls():f_Alignment:f_TRAILING, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, Short_jcls():f_MAX_VALUE ) )
        l_layout:setVerticalGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_layout:createSequentialGroup_0():addContainerGap_0():addGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_BASELINE ):addComponent_4( ::f_angleIncrementJTextField, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ):addComponent_1( ::f_jLabel1 ) ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_BASELINE ):addComponent_4( ::f_totalRotationJTextField, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ):addComponent_1( ::f_jLabel2 ) ):addPreferredGap_3( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED, 16, Short_jcls():f_MAX_VALUE ):addComponent_4( ::f_jPanel1, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ):addContainerGap_0() ) )
        ::pack_0()
    RETURN NIL

    
METHOD jButton1ActionPerformed_1(l_evt) CLASS RotateJDialog
   LOCAL jvcN79006, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_hashMap:put_2( Integer_jcls():valueOf_1( 0 ), Integer_jcls():valueOf_1( Self:f_angleIncrementJTextField:getText_0() ) )
            Self:f_hashMap:put_2( Integer_jcls():valueOf_1( 1 ), Integer_jcls():valueOf_1( Self:f_totalRotationJTextField:getText_0() ) )
            (::getParent_0()):onHashMap_1( Self:f_hashMap )
            ::setVisible_1( .F. )
        RECOVER USING jvcN79006
            IF ValType( jvcN79006 ) != "C"
                jvcN79006 := JR_Caught( jvcN79006 )
                IF JR_InstanceOf( jvcN79006, "Exception" )
                l_e := jvcN79006
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:putF_3( l_commonStrings:f_EXCEPTION, Self, e"jButton1ActionPerformed" )
                ELSE
                    Break( jvcN79006 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD main_1(l_args) CLASS RotateJDialog_jstatics
        EventQueue_jcls():invokeLater_1( RotateJDialog_RotateJDialog_Anon_main_1():jinit_RotateJDialog_RotateJDialo_baec24b635() )
    RETURN NIL


CREATE CLASS RotateJDialog_RotateJDialog_Anon_a0ab022056 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_RotateJDialog_RotateJ_810f9a752a METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_RotateJDialog_RotateJDialo_e173e34703 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS RotateJDialog_RotateJDialog_Anon_a0ab022056_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RotateJDialog_RotateJDialog_Anon_a0ab022056_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RotateJDialog_RotateJDialog_Anon_a0ab022056_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RotateJDialog_RotateJDialog_Anon_a0ab022056_jstatics
   RETURN Self

METHOD jm1() CLASS RotateJDialog_RotateJDialog_Anon_a0ab022056
   RotateJDialog_RotateJDialog_Anon_a0ab022056_jcls()
   RETURN Self

METHOD jifaces() CLASS RotateJDialog_RotateJDialog_Anon_a0ab022056
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS RotateJDialog_RotateJDialog_Anon_a0ab022056
   ::JObject:jinit_JObject_0()
   ::initFields_RotateJDialog_RotateJ_810f9a752a()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS RotateJDialog_RotateJDialog_Anon_a0ab022056
            ::f_jouter:jButton1ActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS RotateJDialog_RotateJDialog_Anon_main_1 INHERIT ARunnable
   MESSAGE initFields_RotateJDialog_RotateJ_795af1905d METHOD jm1()
   MESSAGE jinit_RotateJDialog_RotateJDialo_baec24b635 METHOD jm2()
   METHOD run_0()
ENDCLASS

CREATE CLASS RotateJDialog_RotateJDialog_Anon_main_1_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RotateJDialog_RotateJDialog_Anon_main_1_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RotateJDialog_RotateJDialog_Anon_main_1_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RotateJDialog_RotateJDialog_Anon_main_1_jstatics
   RETURN Self

METHOD jm1() CLASS RotateJDialog_RotateJDialog_Anon_main_1
   RotateJDialog_RotateJDialog_Anon_main_1_jcls()
   RETURN Self

        
METHOD jm2() CLASS RotateJDialog_RotateJDialog_Anon_main_1
            ::ARunnable:jinit_ARunnable_0(  )
            ::initFields_RotateJDialog_RotateJ_795af1905d()
   RETURN Self

        
METHOD run_0() CLASS RotateJDialog_RotateJDialog_Anon_main_1
   LOCAL l_dialog
            l_dialog := RotateJDialog():jinit_RotateJDialog_2( JFrame():jinit_JFrame_0(), .T. )
            l_dialog:addWindowListener_1( RotateJDialog_RotateJDialog_Anon_fd41424449():jinit_RotateJDialog_RotateJDialo_793322145f() )
            l_dialog:setVisible_1( .T. )
        RETURN NIL


CREATE CLASS RotateJDialog_RotateJDialog_Anon_fd41424449 INHERIT WindowAdapter
   MESSAGE initFields_RotateJDialog_RotateJ_52c12f8af5 METHOD jm1()
   MESSAGE jinit_RotateJDialog_RotateJDialo_793322145f METHOD jm2()
   METHOD windowClosing_1(l_e)
ENDCLASS

CREATE CLASS RotateJDialog_RotateJDialog_Anon_fd41424449_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RotateJDialog_RotateJDialog_Anon_fd41424449_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RotateJDialog_RotateJDialog_Anon_fd41424449_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RotateJDialog_RotateJDialog_Anon_fd41424449_jstatics
   RETURN Self

METHOD jm1() CLASS RotateJDialog_RotateJDialog_Anon_fd41424449
   RotateJDialog_RotateJDialog_Anon_fd41424449_jcls()
   RETURN Self

            
METHOD jm2() CLASS RotateJDialog_RotateJDialog_Anon_fd41424449
                ::WindowAdapter:jinit_WindowAdapter_0(  )
                ::initFields_RotateJDialog_RotateJ_52c12f8af5()
   RETURN Self

            
METHOD windowClosing_1(l_e) CLASS RotateJDialog_RotateJDialog_Anon_fd41424449
                System_jcls():exit_1( 0 )
            RETURN NIL



