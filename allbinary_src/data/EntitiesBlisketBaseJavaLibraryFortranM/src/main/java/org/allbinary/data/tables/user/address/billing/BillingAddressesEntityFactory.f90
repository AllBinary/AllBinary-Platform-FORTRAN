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
! package org.allbinary.data.tables.user.address.billing
module BillingAddressesEntityFactory_m
  use JR_m
  use StreetAddressesEntity_m
  use LogUtil_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use BillingAddressesEntity_m
  implicit none

  type, extends(JObject) :: BillingAddressesEntityFactory
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_getInstance_1 => BillingAddressesEntityFactory_jm_getInstance_1
  end type

  class(BillingAddressesEntityFactory), pointer, save :: BillingAddressesEntityFactory_jcell_instance => null()
  logical, save :: BillingAddressesEntityFactory_jset_instance = .false.

contains

  function BillingAddressesEntityFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BillingAddressesEntityFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BillingAddressesEntityFactory)
      jresult => object
    end select
  end function

  function BillingAddressesEntityFactory_jstatic_instance() result(jresult)
    class(BillingAddressesEntityFactory), pointer :: jresult
    if (.not. BillingAddressesEntityFactory_jset_instance) then
      BillingAddressesEntityFactory_jset_instance = .true.
      BillingAddressesEntityFactory_jcell_instance => BillingAddressesEntityFactory_jnew_0()
    end if
    jresult => BillingAddressesEntityFactory_jcell_instance
  end function

  subroutine BillingAddressesEntityFactory_jsetstatic_instance(jvalue)
    class(BillingAddressesEntityFactory), target, optional :: jvalue
    BillingAddressesEntityFactory_jset_instance = .true.
    if (present(jvalue)) then
      BillingAddressesEntityFactory_jcell_instance => jvalue
    else
      BillingAddressesEntityFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function BillingAddressesEntityFactory_jnew_0() result(this)
    class(BillingAddressesEntityFactory), pointer :: this
    allocate(this)
    this%jclass = 'BillingAddressesEntityFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function BillingAddressesEntityFactory_jm_getInstance_0() result(jresult)
    class(BillingAddressesEntityFactory), pointer :: jresult
        jresult => BillingAddressesEntityFactory_jstatic_instance()
        return
  end function

  recursive function BillingAddressesEntityFactory_jm_getInstance_1(this, j_userName) result(jresult)
    class(BillingAddressesEntityFactory), target :: this
    character(len=*), intent(in) :: j_userName
    class(StreetAddressesEntity), pointer :: jresult
    class(CommonStrings), pointer :: j_commonStrings
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jresult => BillingAddressesEntity_jnew_1(j_userName)
            return
  end function
end module BillingAddressesEntityFactory_m

