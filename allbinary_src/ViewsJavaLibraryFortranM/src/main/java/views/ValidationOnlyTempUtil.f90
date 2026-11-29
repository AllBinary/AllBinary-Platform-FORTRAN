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
! package views
module ValidationOnlyTempUtil_m
  use JR_m
  use LogUtil_m
  use ValidationComponentInterface_m
  use StringUtil_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  implicit none

  type, extends(JObject) :: ValidationOnlyTempUtil
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_view_1 => ValidationOnlyTempUtil_jm_view_1
  end type

  class(ValidationOnlyTempUtil), pointer, save :: ValidationOnlyTempUtil_jcell_instance => null()
  logical, save :: ValidationOnlyTempUtil_jset_instance = .false.

contains

  function ValidationOnlyTempUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ValidationOnlyTempUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ValidationOnlyTempUtil)
      jresult => object
    end select
  end function

  function ValidationOnlyTempUtil_jstatic_instance() result(jresult)
    class(ValidationOnlyTempUtil), pointer :: jresult
    if (.not. ValidationOnlyTempUtil_jset_instance) then
      ValidationOnlyTempUtil_jset_instance = .true.
      ValidationOnlyTempUtil_jcell_instance => ValidationOnlyTempUtil_jnew_0()
    end if
    jresult => ValidationOnlyTempUtil_jcell_instance
  end function

  subroutine ValidationOnlyTempUtil_jsetstatic_instance(jvalue)
    class(ValidationOnlyTempUtil), target, optional :: jvalue
    ValidationOnlyTempUtil_jset_instance = .true.
    if (present(jvalue)) then
      ValidationOnlyTempUtil_jcell_instance => jvalue
    else
      ValidationOnlyTempUtil_jcell_instance => null()
    end if
  end subroutine

  recursive function ValidationOnlyTempUtil_jnew_0() result(this)
    class(ValidationOnlyTempUtil), pointer :: this
    allocate(this)
    this%jclass = 'ValidationOnlyTempUtil'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function ValidationOnlyTempUtil_jm_getInstance_0() result(jresult)
    class(ValidationOnlyTempUtil), pointer :: jresult
        jresult => ValidationOnlyTempUtil_jstatic_instance()
        return
  end function

  recursive function ValidationOnlyTempUtil_jm_view_1(this, j_validationComponentInterface) result(jresult)
    class(ValidationOnlyTempUtil), target :: this
    class(ValidationComponentInterface), target, optional :: j_validationComponentInterface
    character(len=:), allocatable :: jresult
    class(CommonStrings), pointer :: j_commonStrings
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jtemp2
    class(StringUtil), pointer :: jtemp3
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_commonStrings => CommonStrings_jm_getInstance_0()
        continue ! try
            associate (jstatic_N69040 => LogConfigTypes_jstatic_LOGGING())
            jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N69040%jm_contains_1(jtemp1%f_VIEW)) then
                jtemp2 => j_validationComponentInterface%jm_getTransformInfoInterface_0()
                call this%f_logUtil%jm_putF_3(('View Name: ' // jtemp2%jm_getName_0()), this, 'view()')
            end if
            end associate
            jtemp3 => StringUtil_jm_getInstance_0()
            jresult = jtemp3%f_EMPTY_STRING
            return
  end function
end module ValidationOnlyTempUtil_m

