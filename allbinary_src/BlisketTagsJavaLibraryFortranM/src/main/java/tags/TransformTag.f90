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
module TransformTag_m
  use JR_m
  use TagHelperFactoryInterface_m
  use AbResponseHandler_m
  use LogUtil_m
  use StringMaker_m
  use LicensingException_m
  use ViewHelperFactory_m
  use TransformInfoTag_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  implicit none

  type, extends(TransformInfoTag) :: TransformTag
  contains
    procedure :: jm_view_0 => TransformTag_jm_view_0
    procedure :: jm_doStartTag_0 => TransformTag_jm_doStartTag_0
  end type


contains

  function TransformTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformTag)
      jresult => object
    end select
  end function

  recursive function TransformTag_jnew_0() result(this)
    class(TransformTag), pointer :: this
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
    this%jclass = 'TransformTag'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
        associate (jstatic_N68912 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N68912%jm_contains_1(jtemp1%f_JSPTAG)) then
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStrings%f_CONSTRUCTOR)
        end if
        end associate
  end function

  recursive function TransformTag_jnew_1(j_tagHelperFactoryInterface) result(this)
    class(TagHelperFactoryInterface), target, optional :: j_tagHelperFactoryInterface
    class(TransformTag), pointer :: this
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'TransformTag'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
        associate (jstatic_N69087 => LogConfigTypes_jstatic_LOGGING())
        jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N69087%jm_contains_1(jtemp2%f_JSPTAG)) then
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStrings%f_CONSTRUCTOR)
        end if
        end associate
  end function

  recursive function TransformTag_jm_view_0(this) result(jresult)
    class(TransformTag), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_result
    class(JObject), pointer :: jtemp3
    character(len=:), allocatable :: jtemp4
    class(JObject), pointer :: jtemp5
    class(LogConfigTypeFactory), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp5 => this%jm_getHelper_0()
            jtemp4 = JR_className(jtemp5)
            jtemp3 => jtemp4%jm_getMethod_2('view', null())
            j_result = JR_toString(jtemp3%jm_invoke_2(this%jm_getHelper_0(), null()))
            jresult = j_result
            return
  end function

  recursive function TransformTag_jm_doStartTag_0(this) result(jresult)
    class(TransformTag), target :: this
    integer(4) :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(LogConfigTypeFactory), pointer :: jtemp7
    class(HashMap), pointer :: jtemp8
    class(LogConfigTypeFactory), pointer :: jtemp9
    class(JObject), pointer :: jtemp10
    class(LogConfigTypeFactory), pointer :: jtemp11
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            associate (jstatic_N69596 => LogConfigTypes_jstatic_LOGGING())
            jtemp7 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N69596%jm_contains_1(jtemp7%f_JSPTAG)) then
                jtemp8 => this%jm_getPropertiesHashMap_0()
                call this%f_logUtil%jm_putF_3((JR_unescape('Creating with: \n') // jtemp8%jm_toString_0()), this, this%f_tagStrings%f_DO_START_TAG)
            end if
            end associate
            associate (jstatic_N69731 => LogConfigTypes_jstatic_LOGGING())
            jtemp9 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N69731%jm_contains_1(jtemp9%f_JSPTAG)) then
                j_stringBuffer => StringMaker_jnew_0()
                jdiscardRef => j_stringBuffer%jm_append_1('ViewTag Start For: ')
                jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getName_0())
                jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('\nViewFile: '))
                jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getObjectFile_0())
                call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, this%f_tagStrings%f_DO_START_TAG)
            end if
            end associate
            call this%jm_setHelper_0()
            jtemp10 => this%f_pageContext%jm_getOut_0()
            call jtemp10%jm_print_1(this%jm_view_0())
            associate (jstatic_N70072 => LogConfigTypes_jstatic_LOGGING())
            jtemp11 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N70072%jm_contains_1(jtemp11%f_JSPTAG)) then
                call this%f_logUtil%jm_putF_3('Tag End', this, this%f_tagStrings%f_DO_START_TAG)
            end if
            end associate
            jresult = TransformInfoTag_jstatic_SKIP_BODY()
            return
  end function
end module TransformTag_m

function TransformTag_jnew_0_jext() result(this)
  use TransformTag_m, only: JObject, TransformTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => TransformTag_jnew_0()
end function

