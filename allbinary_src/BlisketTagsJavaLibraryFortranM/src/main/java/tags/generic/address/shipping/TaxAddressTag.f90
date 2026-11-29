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
! package tags.generic.address.shipping
module TaxAddressTag_m
  use JR_m
  use AbResponseHandler_m
  use LicensingException_m
  use StoreValidationTransformTag_m
  use GLOBALS2_m
  use String_m
  implicit none

  type, extends(StoreValidationTransformTag) :: TaxAddressTag
  contains
    procedure :: jm_doStartTag_0 => TaxAddressTag_jm_doStartTag_0
  end type


contains

  function TaxAddressTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TaxAddressTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TaxAddressTag)
      jresult => object
    end select
  end function

  recursive function TaxAddressTag_jnew_0() result(this)
    class(TaxAddressTag), pointer :: this
    allocate(this)
    this%jclass = 'TaxAddressTag'
        continue
  end function

  recursive function TaxAddressTag_jm_doStartTag_0(this) result(jresult)
    class(TaxAddressTag), target :: this
    integer(4) :: jresult
    character(len=:), allocatable :: jtemp1
    character(len=:), allocatable :: jtemp2
    character(len=:), allocatable :: jtemp3
    character(len=:), allocatable :: jtemp4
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
                    call this%jm_setName_1('Basic Shipping Address View')
                    call this%jm_setObjectFile_1('views.generic.address.shipping.TaxValidationView')
                else
                    jtemp2 = this%jm_getCommand_0()
                if ((JR_compareTo(jtemp2, GLOBALS2_jstatic_NEW()) == 0)) then
                    call this%jm_setName_1('Basic Shipping Address View')
                    call this%jm_setObjectFile_1('views.generic.address.shipping.NewValidationView')
                else
                    jtemp3 = this%jm_getCommand_0()
                if ((JR_compareTo(jtemp3, this%f_commonStrings%f_INSERT) == 0)) then
                    call this%jm_setName_1('Basic Shipping Address View')
                    call this%jm_setObjectFile_1('views.generic.address.shipping.AddTaxValidationView')
                else
                    jtemp4 = this%jm_getCommand_0()
                if ((JR_compareTo(jtemp4, this%f_commonStrings%f_UPDATE) == 0)) then
                    call this%jm_setName_1('Basic Shipping Address View')
                    call this%jm_setObjectFile_1('views.generic.address.shipping.UpdateTaxValidationView')
                else
                    error stop JR_toString(JR_newJObject('Exception'))
                end if
                end if
                end if
                end if
                jresult = this%StoreValidationTransformTag%jm_doStartTag_0()
                return
            end if
            error stop JR_toString(JR_newJObject('Exception'))
  end function
end module TaxAddressTag_m

function TaxAddressTag_jnew_0_jext() result(this)
  use TaxAddressTag_m, only: JObject, TaxAddressTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => TaxAddressTag_jnew_0()
end function

