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
module HelperTag_m
  use JR_m
  use TagHelperFactoryInterface_m
  use LogUtil_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use PropertiesTag_m
  implicit none

  type, extends(PropertiesTag) :: HelperTag
    class(TagHelperFactoryInterface), pointer :: f_tagHelperFactoryInterface => null()
    class(JObject), pointer :: f_anyType => null()
  contains
    procedure :: jm_setHelper_0 => HelperTag_jm_setHelper_0
    procedure :: jm_getHelper_0 => HelperTag_jm_getHelper_0
    procedure :: jm_doEndTag_0 => HelperTag_jm_doEndTag_0
  end type


contains

  function HelperTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(HelperTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (HelperTag)
      jresult => object
    end select
  end function

  recursive function HelperTag_jnew_1(j_tagHelperFactoryInterface) result(this)
    class(TagHelperFactoryInterface), target, optional :: j_tagHelperFactoryInterface
    class(HelperTag), pointer :: this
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
    this%jclass = 'HelperTag'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
        associate (jstatic_N68489 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N68489%jm_contains_1(jtemp1%f_JSPTAG)) then
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStrings%f_CONSTRUCTOR)
        end if
        end associate
        this%f_tagHelperFactoryInterface => j_tagHelperFactoryInterface
  end function

  recursive subroutine HelperTag_jm_setHelper_0(this)
    class(HelperTag), target :: this
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(HashMap), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if ((.not. associated(this%f_anyType))) then
            associate (jstatic_N68722 => LogConfigTypes_jstatic_LOGGING())
            jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N68722%jm_contains_1(jtemp2%f_JSPTAG)) then
                jtemp3 => this%jm_getPropertiesHashMap_0()
                call this%f_logUtil%jm_putF_3((JR_unescape('Creating TagHelper with: \n') // jtemp3%jm_toString_0()), this, 'doStartTag')
            end if
            end associate
            this%f_anyType => this%f_tagHelperFactoryInterface%jm_getInstance_2(this%jm_getPropertiesHashMap_0(), this%f_pageContext)
        end if
  end subroutine

  recursive function HelperTag_jm_getHelper_0(this) result(jresult)
    class(HelperTag), target :: this
    class(JObject), pointer :: jresult
        jresult => this%f_anyType
        return
  end function

  recursive function HelperTag_jm_doEndTag_0(this) result(jresult)
    class(HelperTag), target :: this
    integer(4) :: jresult
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N69001 => LogConfigTypes_jstatic_LOGGING())
        jtemp4 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N69001%jm_contains_1(jtemp4%f_JSPTAG)) then
            call this%f_logUtil%jm_putF_3('Tag Ended', this, 'doEndTag')
        end if
        end associate
        this%f_anyType => null()
        jresult = this%PropertiesTag%jm_doEndTag_0()
        return
  end function
end module HelperTag_m

