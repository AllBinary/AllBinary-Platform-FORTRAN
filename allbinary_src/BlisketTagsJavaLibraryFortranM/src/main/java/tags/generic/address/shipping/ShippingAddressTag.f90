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
module ShippingAddressTag_m
  use JR_m
  use ShippingAddressData_m
  use AbResponseHandler_m
  use LicensingException_m
  use StoreValidationTransformTag_m
  use GLOBALS2_m
  use String_m
  implicit none

  type, extends(StoreValidationTransformTag) :: ShippingAddressTag
    character(len=:), allocatable :: f_value
  contains
    procedure :: jm_doStartTag_0 => ShippingAddressTag_jm_doStartTag_0
  end type


contains

  function ShippingAddressTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ShippingAddressTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ShippingAddressTag)
      jresult => object
    end select
  end function

  recursive function ShippingAddressTag_jnew_0() result(this)
    class(ShippingAddressTag), pointer :: this
    allocate(this)
    this%jclass = 'ShippingAddressTag'
    this%f_value = ''
    
        continue
  end function

  recursive function ShippingAddressTag_jm_doStartTag_0(this) result(jresult)
    class(ShippingAddressTag), target :: this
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
                    call this%jm_setName_1('Basic Shipping Address View')
                    call this%jm_setObjectFile_1('views.generic.address.shipping.ViewShippingAddressesView')
                else
                    jtemp2 = this%jm_getCommand_0()
                if ((JR_compareTo(jtemp2, GLOBALS2_jstatic_EDIT()) == 0)) then
                    call this%jm_setName_1('Basic Shipping Address View')
                    call this%jm_setObjectFile_1('views.generic.address.shipping.EditShippingAddressesView')
                else
                    jtemp3 = this%jm_getCommand_0()
                if ((JR_compareTo(jtemp3, GLOBALS2_jstatic_NEW()) == 0)) then
                    call this%jm_setName_1('Basic Shipping Address View')
                    call this%jm_setObjectFile_1('views.generic.address.shipping.NewShippingAddressesView')
                else
                    jtemp4 = this%jm_getCommand_0()
                if ((JR_compareTo(jtemp4, this%f_commonStrings%f_INSERT) == 0)) then
                    call this%jm_setName_1('Basic Shipping Address View')
                    call this%jm_setObjectFile_1('views.generic.address.shipping.AddShippingAddressesView')
                else
                    jtemp5 = this%jm_getCommand_0()
                if ((JR_compareTo(jtemp5, this%f_commonStrings%f_DELETE) == 0)) then
                    call this%jm_setName_1('Basic Shipping Address View')
                    call this%jm_setObjectFile_1('views.generic.address.shipping.DeleteShippingAddressesView')
                else
                    jtemp6 = this%jm_getCommand_0()
                if ((JR_compareTo(jtemp6, ShippingAddressData_jstatic_SELECT()) == 0)) then
                    call this%jm_setName_1('Basic Shipping Address View')
                    call this%jm_setObjectFile_1('views.generic.address.shipping.SelectShippingAddressesView')
                else
                    jtemp7 = this%jm_getCommand_0()
                if ((JR_compareTo(jtemp7, ShippingAddressData_jstatic_SETTOBILLINGADDRESS()) == 0)) then
                    call this%jm_setName_1('Basic Shipping Address View')
                    call this%jm_setObjectFile_1('views.generic.address.shipping.SetShippingAddressesView')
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
end module ShippingAddressTag_m

function ShippingAddressTag_jnew_0_jext() result(this)
  use ShippingAddressTag_m, only: JObject, ShippingAddressTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => ShippingAddressTag_jnew_0()
end function

