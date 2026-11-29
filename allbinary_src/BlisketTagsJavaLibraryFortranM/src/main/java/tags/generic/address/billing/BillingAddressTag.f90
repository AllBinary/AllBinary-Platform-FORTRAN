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
! package tags.generic.address.billing
module BillingAddressTag_m
  use JR_m
  use BillingAddressData_m
  use AbResponseHandler_m
  use LicensingException_m
  use StoreValidationTransformTag_m
  use GLOBALS2_m
  use String_m
  implicit none

  type, extends(StoreValidationTransformTag) :: BillingAddressTag
  contains
    procedure :: jm_doStartTag_0 => BillingAddressTag_jm_doStartTag_0
  end type


contains

  function BillingAddressTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BillingAddressTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BillingAddressTag)
      jresult => object
    end select
  end function

  recursive function BillingAddressTag_jnew_0() result(this)
    class(BillingAddressTag), pointer :: this
    allocate(this)
    this%jclass = 'BillingAddressTag'
        continue
  end function

  recursive function BillingAddressTag_jm_doStartTag_0(this) result(jresult)
    class(BillingAddressTag), target :: this
    integer(4) :: jresult
    character(len=:), allocatable :: jtemp1
    character(len=:), allocatable :: jtemp2
    character(len=:), allocatable :: jtemp3
    character(len=:), allocatable :: jtemp4
    character(len=:), allocatable :: jtemp5
    character(len=:), allocatable :: jtemp6
    character(len=:), allocatable :: jtemp7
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
                    call this%jm_setName_1('Basic Billing Address View')
                    call this%jm_setObjectFile_1('views.generic.address.billing.ValidationView')
                else
                    jtemp2 = this%jm_getCommand_0()
                if ((JR_compareTo(jtemp2, GLOBALS2_jstatic_EDIT()) == 0)) then
                    call this%jm_setName_1('Basic Billing Address View')
                    call this%jm_setObjectFile_1('views.generic.address.billing.EditValidationView')
                else
                    jtemp3 = this%jm_getCommand_0()
                if ((JR_compareTo(jtemp3, GLOBALS2_jstatic_NEW()) == 0)) then
                    call this%jm_setName_1('Basic Billing Address View')
                    call this%jm_setObjectFile_1('views.generic.address.billing.NewValidationView')
                else
                    jtemp4 = this%jm_getCommand_0()
                if ((JR_compareTo(jtemp4, this%f_commonStrings%f_INSERT) == 0)) then
                    call this%jm_setName_1('Basic Billing Address View')
                    call this%jm_setObjectFile_1('views.generic.address.billing.AddValidationView')
                else
                    jtemp5 = this%jm_getCommand_0()
                if ((JR_compareTo(jtemp5, this%f_commonStrings%f_DELETE) == 0)) then
                    call this%jm_setName_1('Basic Billing Address View')
                    call this%jm_setObjectFile_1('views.generic.address.billing.DeleteValidationView')
                else
                    jtemp6 = this%jm_getCommand_0()
                if ((JR_compareTo(jtemp6, BillingAddressData_jstatic_SELECT()) == 0)) then
                    call this%jm_setName_1('Basic Billing Address View')
                    call this%jm_setObjectFile_1('views.generic.address.billing.SelectValidationView')
                else
                    jtemp7 = this%jm_getCommand_0()
                if ((JR_compareTo(jtemp7, BillingAddressData_jstatic_SETTOSHIPPINGADDRESS()) == 0)) then
                    call this%jm_setName_1('Basic Billing Address View')
                    call this%jm_setObjectFile_1('views.generic.address.billing.SetValidationView')
                else
                    error stop JR_toString(JR_newJObject('Exception'))
                end if
                end if
                end if
                end if
                end if
                end if
                end if
                jresult = this%StoreValidationTransformTag%jm_doStartTag_0()
                return
            end if
            error stop JR_toString(JR_newJObject('Exception'))
  end function
end module BillingAddressTag_m

function BillingAddressTag_jnew_0_jext() result(this)
  use BillingAddressTag_m, only: JObject, BillingAddressTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => BillingAddressTag_jnew_0()
end function

