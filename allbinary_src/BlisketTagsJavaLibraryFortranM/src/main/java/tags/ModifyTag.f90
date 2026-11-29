!
! AllBinary Open License Version 1
! Copyright (c) 2011 AllBinary
! 
! By agreeing to this license you and any business entity you represent are
! legally bound to the AllBinary Open License Version 1 legal agreement.
! 
! You may obtain the AllBinary Open License Version 1 legal agreement from
! AllBinary or the root directory of AllBinary's AllBinary Platform repository.
! 
! Created By: Travis Berthelot
!  
! Generated Code Do Not Modify
! package tags
module ModifyTag_m
  use JR_m
  use TagHelperFactoryInterface_m
  use AbResponseHandler_m
  use LogUtil_m
  use StringMaker_m
  use LicensingException_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use HelperTag_m
  use String_m
  implicit none

  type, extends(HelperTag) :: ModifyTag
  contains
    procedure :: jm_insert_0 => ModifyTag_jm_insert_0
    procedure :: jm_delete_0 => ModifyTag_jm_delete_0
    procedure :: jm_update_0 => ModifyTag_jm_update_0
    procedure :: jm_doStartTag_0 => ModifyTag_jm_doStartTag_0
  end type


contains

  function ModifyTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ModifyTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ModifyTag)
      jresult => object
    end select
  end function

  recursive function ModifyTag_jnew_1(j_tagHelperFactoryInterface) result(this)
    class(TagHelperFactoryInterface), target, optional :: j_tagHelperFactoryInterface
    class(ModifyTag), pointer :: this
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'ModifyTag'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
        associate (jstatic_N69558 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N69558%jm_contains_1(jtemp1%f_JSPTAG)) then
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStrings%f_CONSTRUCTOR)
        end if
        end associate
  end function

  recursive function ModifyTag_jm_insert_0(this) result(jresult)
    class(ModifyTag), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_helperClass
    class(Method), pointer :: j_method
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_error
    class(JObject), pointer :: jtemp2
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp2 => this%jm_getHelper_0()
            j_helperClass = JR_className(jtemp2)
            j_method => j_helperClass%jm_getMethod_2('insert', null())
            j_result = JR_toString(j_method%jm_invoke_2(this%jm_getHelper_0(), null()))
            jresult = j_result
            return
  end function

  recursive function ModifyTag_jm_delete_0(this) result(jresult)
    class(ModifyTag), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_helperClass
    class(Method), pointer :: j_method
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_error
    class(JObject), pointer :: jtemp4
    class(LogConfigTypeFactory), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp4 => this%jm_getHelper_0()
            j_helperClass = JR_className(jtemp4)
            j_method => j_helperClass%jm_getMethod_2(this%f_commonStrings%f_delete_u0, null())
            j_result = JR_toString(j_method%jm_invoke_2(this%jm_getHelper_0(), null()))
            jresult = j_result
            return
  end function

  recursive function ModifyTag_jm_update_0(this) result(jresult)
    class(ModifyTag), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_helperClass
    class(Method), pointer :: j_method
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_error
    class(JObject), pointer :: jtemp6
    class(LogConfigTypeFactory), pointer :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp6 => this%jm_getHelper_0()
            j_helperClass = JR_className(jtemp6)
            j_method => j_helperClass%jm_getMethod_2('update', null())
            j_result = JR_toString(j_method%jm_invoke_2(this%jm_getHelper_0(), null()))
            jresult = j_result
            return
  end function

  recursive function ModifyTag_jm_doStartTag_0(this) result(jresult)
    class(ModifyTag), target :: this
    integer(4) :: jresult
    class(HttpServletRequest), pointer :: j_request
    class(StringMaker), pointer :: j_stringBuffer
    class(CommonStrings), pointer :: j_commonStrings
    character(len=:), allocatable :: j_output
    class(LogConfigTypeFactory), pointer :: jtemp8
    class(LogConfigTypeFactory), pointer :: jtemp9
    character(len=:), allocatable :: jtemp10
    character(len=:), allocatable :: jtemp11
    character(len=:), allocatable :: jtemp12
    class(LogConfigTypeFactory), pointer :: jtemp13
    class(JObject), pointer :: jtemp14
    class(LogConfigTypeFactory), pointer :: jtemp15
    class(JObject), pointer :: jtemp16
    class(LogConfigTypeFactory), pointer :: jtemp17
    class(JObject), pointer :: jtemp18
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            associate (jstatic_N71042 => LogConfigTypes_jstatic_LOGGING())
            jtemp8 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N71042%jm_contains_1(jtemp8%f_JSPTAG)) then
                j_request => HttpServletRequest_jcast(this%f_pageContext%jm_getRequest_0())
                j_stringBuffer => StringMaker_jnew_0()
                jdiscardRef => j_stringBuffer%jm_append_1('Command: ')
                jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getCommand_0())
                jdiscardRef => j_stringBuffer%jm_append_1(' Request URI: ')
                jdiscardRef => j_stringBuffer%jm_append_1(j_request%jm_getRequestURI_0())
                call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, this%f_tagStrings%f_DO_START_TAG)
            end if
            end associate
            associate (jstatic_N71389 => LogConfigTypes_jstatic_LOGGING())
            jtemp9 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N71389%jm_contains_1(jtemp9%f_JSPTAG)) then
                continue
            end if
            end associate
            if (associated(this%jm_getCommand_0())) then
                call this%jm_setHelper_0()
                j_commonStrings => CommonStrings_jm_getInstance_0()
                jtemp10 = this%jm_getCommand_0()
                if ((JR_compareTo(jtemp10, j_commonStrings%f_INSERT) == 0)) then
                    j_output = this%jm_insert_0()
                    associate (jstatic_N72050 => LogConfigTypes_jstatic_LOGGING())
                    jtemp17 => LogConfigTypeFactory_jm_getInstance_0()
                    if (jstatic_N72050%jm_contains_1(jtemp17%f_JSPTAGEXTRAOUTPUT)) then
                        jtemp18 => this%f_pageContext%jm_getOut_0()
                        call jtemp18%jm_print_1((j_output // '<br />'))
                    end if
                    end associate
                else
                    jtemp11 = this%jm_getCommand_0()
                if ((JR_compareTo(jtemp11, j_commonStrings%f_DELETE_u6) == 0)) then
                    j_output = this%jm_delete_0()
                    associate (jstatic_N71891 => LogConfigTypes_jstatic_LOGGING())
                    jtemp15 => LogConfigTypeFactory_jm_getInstance_0()
                    if (jstatic_N71891%jm_contains_1(jtemp15%f_JSPTAGEXTRAOUTPUT)) then
                        jtemp16 => this%f_pageContext%jm_getOut_0()
                        call jtemp16%jm_print_1((j_output // '<br />'))
                    end if
                    end associate
                else
                    jtemp12 = this%jm_getCommand_0()
                if ((JR_compareTo(jtemp12, j_commonStrings%f_UPDATE) == 0)) then
                    j_output = this%jm_update_0()
                    associate (jstatic_N71732 => LogConfigTypes_jstatic_LOGGING())
                    jtemp13 => LogConfigTypeFactory_jm_getInstance_0()
                    if (jstatic_N71732%jm_contains_1(jtemp13%f_JSPTAGEXTRAOUTPUT)) then
                        jtemp14 => this%f_pageContext%jm_getOut_0()
                        call jtemp14%jm_print_1((j_output // '<br />'))
                    end if
                    end associate
                end if
                end if
                end if
            end if
            jresult = this%f_EVAL_BODY_INCLUDE
            return
  end function
end module ModifyTag_m

