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
! package tags.generic.basket
module BasketTag_m
  use JR_m
  use AbResponseHandler_m
  use StoreValidationTransformTag_m
  use GLOBALS2_m
  use String_m
  implicit none

  type, extends(StoreValidationTransformTag) :: BasketTag
  contains
    procedure :: jm_doStartTag_0 => BasketTag_jm_doStartTag_0
  end type


contains

  function BasketTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasketTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasketTag)
      jresult => object
    end select
  end function

  recursive function BasketTag_jnew_0() result(this)
    class(BasketTag), pointer :: this
    allocate(this)
    this%jclass = 'BasketTag'
        continue
  end function

  recursive function BasketTag_jm_doStartTag_0(this) result(jresult)
    class(BasketTag), target :: this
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
            call this%jm_setName_1('Basic Basket View')
            call this%jm_setObjectFile_1('views.generic.basket.ValidationView')
            if (associated(this%jm_getCommand_0())) then
                jtemp1 = this%jm_getCommand_0()
                if ((JR_compareTo(jtemp1, GLOBALS2_jstatic_VIEW()) == 0)) then
                    continue
                else
                    error stop JR_toString(JR_newJObject('Exception'))
                end if
                jresult = this%StoreValidationTransformTag%jm_doStartTag_0()
                return
            end if
            error stop JR_toString(JR_newJObject('Exception'))
  end function
end module BasketTag_m

function BasketTag_jnew_0_jext() result(this)
  use BasketTag_m, only: JObject, BasketTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => BasketTag_jnew_0()
end function

