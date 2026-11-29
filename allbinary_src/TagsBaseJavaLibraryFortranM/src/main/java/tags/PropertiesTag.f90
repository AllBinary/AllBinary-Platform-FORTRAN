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
module PropertiesTag_m
  use JR_m
  use HashMap_m
  use StdUtil_m
  use LogUtil_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use CommandTag_m
  implicit none

  type, extends(CommandTag) :: PropertiesTag
    class(LogUtil), pointer :: f_logUtil => null()
    class(HashMap), pointer :: f_propertiesHashMap => null()
  contains
    procedure :: jm_getPropertiesHashMap_0 => PropertiesTag_jm_getPropertiesHashMap_0
    procedure :: jm_doEndTag_0 => PropertiesTag_jm_doEndTag_0
  end type


contains

  function PropertiesTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PropertiesTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PropertiesTag)
      jresult => object
    end select
  end function

  recursive function PropertiesTag_jnew_0() result(this)
    class(PropertiesTag), pointer :: this
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(StdUtil), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'PropertiesTag'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        associate (jstatic_N69166 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N69166%jm_contains_1(jtemp1%f_JSPTAG)) then
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStrings%f_CONSTRUCTOR)
        end if
        end associate
        jtemp2 => StdUtil_jm_getInstance_0()
        this%f_propertiesHashMap => jtemp2%jm_createHashMap_0()
  end function

  recursive function PropertiesTag_jm_getPropertiesHashMap_0(this) result(jresult)
    class(PropertiesTag), target :: this
    class(HashMap), pointer :: jresult
        jresult => this%f_propertiesHashMap
        return
  end function

  recursive function PropertiesTag_jm_doEndTag_0(this) result(jresult)
    class(PropertiesTag), target :: this
    integer(4) :: jresult
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(StdUtil), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N69406 => LogConfigTypes_jstatic_LOGGING())
        jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N69406%jm_contains_1(jtemp3%f_JSPTAG)) then
            call this%f_logUtil%jm_putF_3('Tag Ended', this, 'doEndTag')
        end if
        end associate
        jtemp4 => StdUtil_jm_getInstance_0()
        this%f_propertiesHashMap => jtemp4%jm_createHashMap_0()
        jresult = CommandTag_jstatic_EVAL_PAGE()
        return
  end function
end module PropertiesTag_m

function PropertiesTag_jnew_0_jext() result(this)
  use PropertiesTag_m, only: JObject, PropertiesTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => PropertiesTag_jnew_0()
end function

