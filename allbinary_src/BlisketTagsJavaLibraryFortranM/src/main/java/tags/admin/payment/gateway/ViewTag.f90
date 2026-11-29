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
! package tags.admin.payment.gateway
module ViewTag_m
  use JR_m
  use AbResponseHandler_m
  use StoreValidationTransformTag_m
  use GLOBALS2_m
  use String_m
  implicit none

  type, extends(StoreValidationTransformTag) :: ViewTag
  contains
    procedure :: jm_doStartTag_0 => ViewTag_jm_doStartTag_0
  end type


contains

  function ViewTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ViewTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ViewTag)
      jresult => object
    end select
  end function

  recursive function ViewTag_jnew_0() result(this)
    class(ViewTag), pointer :: this
    allocate(this)
    this%jclass = 'ViewTag'
        continue
  end function

  recursive function ViewTag_jm_doStartTag_0(this) result(jresult)
    class(ViewTag), target :: this
    integer(4) :: jresult
    character(len=:), allocatable :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            if (associated(this%jm_getCommand_0())) then
                jtemp1 = this%jm_getCommand_0()
                if ((JR_compareTo(jtemp1, GLOBALS2_jstatic_VIEW()) == 0)) then
                    call this%jm_setName_1('Validation Gateway View')
                    call this%jm_setObjectFile_1('views.admin.payment.gateway.GatewayValidationView')
                else
                    error stop JR_toString(JR_newJObject('Exception'))
                end if
                jresult = this%StoreValidationTransformTag%jm_doStartTag_0()
                return
            end if
            error stop JR_toString(JR_newJObject('Exception'))
  end function
end module ViewTag_m

function ViewTag_jnew_0_jext() result(this)
  use ViewTag_m, only: JObject, ViewTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => ViewTag_jnew_0()
end function

