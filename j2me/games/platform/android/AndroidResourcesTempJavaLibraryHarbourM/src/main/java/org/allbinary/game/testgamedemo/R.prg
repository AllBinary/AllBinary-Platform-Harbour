// Generated Code Do Not Modify
// package org.allbinary.game.testgamedemo
#include "hbclass.ch"

CREATE CLASS R INHERIT JObject
   METHOD initFields_R()
   METHOD jinit_R_0()
ENDCLASS

CREATE CLASS R_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION R_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := R_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS R_jstatics
   RETURN Self

METHOD initFields_R() CLASS R
   R_jcls()
   RETURN Self

METHOD jinit_R_0() CLASS R
   ::JObject:jinit_JObject_0()
   ::initFields_R()
   RETURN Self


CREATE CLASS R_attr INHERIT JObject
   METHOD initFields_R_attr()
   METHOD jinit_R_attr_0()
ENDCLASS

CREATE CLASS R_attr_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION R_attr_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := R_attr_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS R_attr_jstatics
   RETURN Self

METHOD initFields_R_attr() CLASS R_attr
   R_attr_jcls()
   RETURN Self

METHOD jinit_R_attr_0() CLASS R_attr
   ::JObject:jinit_JObject_0()
   ::initFields_R_attr()
   RETURN Self


CREATE CLASS R_drawable INHERIT JObject
   METHOD initFields_R_drawable()
   METHOD jinit_R_drawable_0()
ENDCLASS

CREATE CLASS R_drawable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION R_drawable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := R_drawable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS R_drawable_jstatics
   RETURN Self

METHOD initFields_R_drawable() CLASS R_drawable
   R_drawable_jcls()
   RETURN Self

METHOD jinit_R_drawable_0() CLASS R_drawable
   ::JObject:jinit_JObject_0()
   ::initFields_R_drawable()
   RETURN Self


CREATE CLASS R_id INHERIT JObject
   METHOD initFields_R_id()
   METHOD jinit_R_id_0()
ENDCLASS

CREATE CLASS R_id_jstatics
   VAR f_custom_web_view INIT 0x7f050000
   VAR f_ad_area_bottom INIT 0x7f060002
   VAR f_ad_area_left INIT 0x7f060003
   VAR f_ad_area_right INIT 0x7f060004
   VAR f_ad_area_top INIT 0x7f060001
   METHOD jclinit()
ENDCLASS

FUNCTION R_id_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := R_id_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS R_id_jstatics
   RETURN Self

METHOD initFields_R_id() CLASS R_id
   R_id_jcls()
   RETURN Self

METHOD jinit_R_id_0() CLASS R_id
   ::JObject:jinit_JObject_0()
   ::initFields_R_id()
   RETURN Self


CREATE CLASS R_layout INHERIT JObject
   METHOD initFields_R_layout()
   METHOD jinit_R_layout_0()
ENDCLASS

CREATE CLASS R_layout_jstatics
   VAR f_webview_layout INIT 0x7f020000
   METHOD jclinit()
ENDCLASS

FUNCTION R_layout_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := R_layout_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS R_layout_jstatics
   RETURN Self

METHOD initFields_R_layout() CLASS R_layout
   R_layout_jcls()
   RETURN Self

METHOD jinit_R_layout_0() CLASS R_layout
   ::JObject:jinit_JObject_0()
   ::initFields_R_layout()
   RETURN Self


CREATE CLASS R_raw INHERIT JObject
   METHOD initFields_R_raw()
   METHOD jinit_R_raw_0()
ENDCLASS

CREATE CLASS R_raw_jstatics
   VAR f_about INIT 0x7f030000
   VAR f_privacy_policy INIT 0x7f030001
   VAR f_error INIT 0x7f040000
   VAR f_licenseinitdata INIT 0x7f040001
   VAR f_partner INIT 0x7f040002
   VAR f_select INIT 0x7f040003
   VAR f_test INIT 0x7f040004
   VAR f_testgamedemo_wait_256_by_256 INIT 0x7f040005
   VAR f_touch_button_128_by_128 INIT 0x7f040026
   VAR f_touch_button_64_by_64 INIT 0x7f040027
   VAR f_touch_button_down_arrow_128_by_128 INIT 0x7f04002a
   VAR f_touch_button_down_arrow_64_by_64 INIT 0x7f04002b
   VAR f_touch_button_generic_action_128_by_128 INIT 0x7f04002c
   VAR f_touch_button_generic_action_64_by_64 INIT 0x7f04002d
   VAR f_touch_button_start_128_by_128 INIT 0x7f040038
   VAR f_touch_button_start_64_by_64 INIT 0x7f040039
   VAR f_touch_button_strafe_left_arrow_128_by_128 INIT 0x7f04003a
   VAR f_touch_button_strafe_left_arrow_64_by_64 INIT 0x7f04003b
   VAR f_touch_button_strafe_right_arrow_128_by_128 INIT 0x7f04003c
   VAR f_touch_button_strafe_right_arrow_64_by_64 INIT 0x7f04003d
   VAR f_touch_button_turn_left_arrow_128_by_128 INIT 0x7f04003e
   VAR f_touch_button_turn_left_arrow_64_by_64 INIT 0x7f04003f
   VAR f_touch_button_turn_right_arrow_128_by_128 INIT 0x7f040040
   VAR f_touch_button_turn_right_arrow_64_by_64 INIT 0x7f040041
   VAR f_touch_button_up_arrow_128_by_128 INIT 0x7f040042
   VAR f_touch_button_up_arrow_64_by_64 INIT 0x7f040043
   VAR f_ouya_a INIT 0x7f040012
   VAR f_ouya_o INIT 0x7f040014
   VAR f_ouya_u INIT 0x7f040015
   VAR f_ouya_y INIT 0x7f040016
   VAR f_ouya_key INIT 0x7f040013
   VAR f_google_key INIT 0x7f040013
   METHOD jclinit()
ENDCLASS

FUNCTION R_raw_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := R_raw_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS R_raw_jstatics
   RETURN Self

METHOD initFields_R_raw() CLASS R_raw
   R_raw_jcls()
   RETURN Self

METHOD jinit_R_raw_0() CLASS R_raw
   ::JObject:jinit_JObject_0()
   ::initFields_R_raw()
   RETURN Self


CREATE CLASS R_string INHERIT JObject
   METHOD initFields_R_string()
   METHOD jinit_R_string_0()
ENDCLASS

CREATE CLASS R_string_jstatics
   VAR f_progressbar_in_title_string INIT 0x7f050001
   METHOD jclinit()
ENDCLASS

FUNCTION R_string_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := R_string_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS R_string_jstatics
   RETURN Self

METHOD initFields_R_string() CLASS R_string
   R_string_jcls()
   RETURN Self

METHOD jinit_R_string_0() CLASS R_string
   ::JObject:jinit_JObject_0()
   ::initFields_R_string()
   RETURN Self



