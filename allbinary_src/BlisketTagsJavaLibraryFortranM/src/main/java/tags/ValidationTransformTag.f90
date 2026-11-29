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
module ValidationTransformTag_m
  use JR_m
  use AbResponseHandler_m
  use LogUtil_m
  use StringMaker_m
  use LicensingException_m
  use ValidatedViewHelperFactory_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Boolean_m
  use TransformTag_m
  implicit none

  type, extends(TransformTag) :: ValidationTransformTag
    character(len=:), allocatable :: f_xslFile
    logical :: f_logic = .false.
  contains
    procedure :: jm_setXsl_1 => ValidationTransformTag_jm_setXsl_1
    procedure :: jm_setLogic_1 => ValidationTransformTag_jm_setLogic_1
    procedure :: jm_isValid_0 => ValidationTransformTag_jm_isValid_0
    procedure :: jm_validationInfo_0 => ValidationTransformTag_jm_validationInfo_0
    procedure :: jm_doStartTag_0 => ValidationTransformTag_jm_doStartTag_0
    procedure :: jm_doEndTag_0 => ValidationTransformTag_jm_doEndTag_0
  end type


contains

  function ValidationTransformTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ValidationTransformTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ValidationTransformTag)
      jresult => object
    end select
  end function

  recursive function ValidationTransformTag_jnew_0() result(this)
    class(ValidationTransformTag), pointer :: this
    allocate(this)
    this%jclass = 'ValidationTransformTag'
    this%f_xslFile = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
        continue ! super()
        this%f_logic = .true.
  end function

  recursive subroutine ValidationTransformTag_jm_setXsl_1(this, j_value)
    class(ValidationTransformTag), target :: this
    character(len=*), intent(in) :: j_value
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_xslFile = j_value
        call this%jm_setTemplateFile_1(this%f_xslFile)
  end subroutine

  recursive subroutine ValidationTransformTag_jm_setLogic_1(this, j_logic)
    class(ValidationTransformTag), target :: this
    logical, value :: j_logic
        this%f_logic = j_logic
  end subroutine

  recursive function ValidationTransformTag_jm_isValid_0(this) result(jresult)
    class(ValidationTransformTag), target :: this
    logical :: jresult
    character(len=:), allocatable :: j_helperClass
    class(Method), pointer :: j_method
    logical :: j_result
    class(JObject), pointer :: jtemp1
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp1 => this%jm_getHelper_0()
            j_helperClass = JR_className(jtemp1)
            j_method => j_helperClass%jm_getMethod_2(this%f_commonStrings%f_IS_VALID, null())
            j_result = JR_unboxBoolean(j_method%jm_invoke_2(this%jm_getHelper_0(), null()))
            jresult = j_result
            return
  end function

  recursive function ValidationTransformTag_jm_validationInfo_0(this) result(jresult)
    class(ValidationTransformTag), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_addressHelperClass
    class(Method), pointer :: j_method
    character(len=:), allocatable :: j_result
    class(JObject), pointer :: jtemp3
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp3 => this%jm_getHelper_0()
            j_addressHelperClass = JR_className(jtemp3)
            j_method => j_addressHelperClass%jm_getMethod_2('validationInfo', null())
            j_result = JR_toString(j_method%jm_invoke_2(this%jm_getHelper_0(), null()))
            jresult = j_result
            return
  end function

  recursive function ValidationTransformTag_jm_doStartTag_0(this) result(jresult)
    class(ValidationTransformTag), target :: this
    integer(4) :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(HttpServletRequest), pointer :: j_request
    class(LogConfigTypeFactory), pointer :: jtemp5
    class(JObject), pointer :: jtemp6
    class(LogConfigTypeFactory), pointer :: jtemp7
    class(LogConfigTypeFactory), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            associate (jstatic_N70991 => LogConfigTypes_jstatic_LOGGING())
            jtemp5 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N70991%jm_contains_1(jtemp5%f_JSPTAG)) then
                j_stringBuffer => StringMaker_jnew_0()
                j_request => HttpServletRequest_jcast(this%f_pageContext%jm_getRequest_0())
                jdiscardRef => j_stringBuffer%jm_append_1('ValidationViewTag Start For: ')
                jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getName_0())
                jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('\nView FIle: '))
                jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getObjectFile_0())
                jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('\nRequest URI: '))
                jdiscardRef => j_stringBuffer%jm_append_1(j_request%jm_getRequestURI_0())
                call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, this%f_tagStrings%f_DO_START_TAG)
            end if
            end associate
            call this%jm_setHelper_0()
            if (this%jm_isValid_0()) then
                jdiscardInt = this%TransformTag%jm_doStartTag_0()
                associate (jstatic_N71865 => LogConfigTypes_jstatic_LOGGING())
                jtemp8 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N71865%jm_contains_1(jtemp8%f_JSPTAG)) then
                    j_stringBuffer => StringMaker_jnew_0()
                    jdiscardRef => j_stringBuffer%jm_append_1('View File: ')
                    jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getObjectFile_0())
                    jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('\nLogic includes body if true='))
                    jdiscardRef => j_stringBuffer%jm_appendboolean_1(this%f_logic)
                    call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, this%f_tagStrings%f_DO_START_TAG)
                end if
                end associate
                if (this%f_logic) then
                    jresult = TransformTag_jstatic_EVAL_BODY_INCLUDE()
                    return
                else
                    jresult = TransformTag_jstatic_SKIP_BODY()
                    return
                end if
            else
                jtemp6 => this%f_pageContext%jm_getOut_0()
                call jtemp6%jm_print_1(this%jm_validationInfo_0())
                associate (jstatic_N71479 => LogConfigTypes_jstatic_LOGGING())
                jtemp7 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N71479%jm_contains_1(jtemp7%f_JSPTAG)) then
                    j_stringBuffer => StringMaker_jnew_0()
                    jdiscardRef => j_stringBuffer%jm_append_1('View File: ')
                    jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getObjectFile_0())
                    jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('\nisValid()=false'))
                    jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('\nLogic skips body if true='))
                    jdiscardRef => j_stringBuffer%jm_appendboolean_1(this%f_logic)
                    call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, this%f_tagStrings%f_DO_START_TAG)
                end if
                end associate
                if (this%f_logic) then
                    jresult = TransformTag_jstatic_SKIP_BODY()
                    return
                else
                    jresult = TransformTag_jstatic_EVAL_BODY_INCLUDE()
                    return
                end if
            end if
  end function

  recursive function ValidationTransformTag_jm_doEndTag_0(this) result(jresult)
    class(ValidationTransformTag), target :: this
    integer(4) :: jresult
    class(LogConfigTypeFactory), pointer :: jtemp9
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N72412 => LogConfigTypes_jstatic_LOGGING())
        jtemp9 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N72412%jm_contains_1(jtemp9%f_JSPTAG)) then
            call this%f_logUtil%jm_putF_3('Tag Ended', this, 'doEndTag')
        end if
        end associate
        this%f_logic = .true.
        jresult = this%TransformTag%jm_doEndTag_0()
        return
  end function
end module ValidationTransformTag_m

function ValidationTransformTag_jnew_0_jext() result(this)
  use ValidationTransformTag_m, only: JObject, ValidationTransformTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => ValidationTransformTag_jnew_0()
end function

