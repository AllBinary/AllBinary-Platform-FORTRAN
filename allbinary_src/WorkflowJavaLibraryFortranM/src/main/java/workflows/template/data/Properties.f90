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
! package workflows.template.data
module Properties_m
  use JR_m
  use HashMap_m
  use StdUtil_m
  use LogUtil_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  implicit none

  type, extends(JObject) :: Properties
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(HashMap), pointer :: f_propertiesHashMap => null()
  contains
    procedure :: jm_getPropertiesHashMap_0 => Properties_jm_getPropertiesHashMap_0
    procedure :: jm_doEndTag_0 => Properties_jm_doEndTag_0
  end type


contains

  function Properties_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(Properties), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (Properties)
      jresult => object
    end select
  end function

  recursive function Properties_jnew_0() result(this)
    class(Properties), pointer :: this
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
    this%jclass = 'Properties'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
        associate (jstatic_N69237 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N69237%jm_contains_1(jtemp1%f_JSPTAG)) then
            call this%f_logUtil%jm_putF_3('Start/Tag', this, this%f_commonStrings%f_CONSTRUCTOR)
        end if
        end associate
        jtemp2 => StdUtil_jm_getInstance_0()
        this%f_propertiesHashMap => jtemp2%jm_createHashMap_0()
  end function

  recursive function Properties_jm_getPropertiesHashMap_0(this) result(jresult)
    class(Properties), target :: this
    class(HashMap), pointer :: jresult
        jresult => this%f_propertiesHashMap
        return
  end function

  recursive function Properties_jm_doEndTag_0(this) result(jresult)
    class(Properties), target :: this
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
        associate (jstatic_N69462 => LogConfigTypes_jstatic_LOGGING())
        jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N69462%jm_contains_1(jtemp3%f_JSPTAG)) then
            call this%f_logUtil%jm_putF_3('Tag Ended', this, 'doEndTag')
        end if
        end associate
        jtemp4 => StdUtil_jm_getInstance_0()
        this%f_propertiesHashMap => jtemp4%jm_createHashMap_0()
        jresult = TagSupport_jstatic_EVAL_PAGE()
        return
  end function
end module Properties_m

