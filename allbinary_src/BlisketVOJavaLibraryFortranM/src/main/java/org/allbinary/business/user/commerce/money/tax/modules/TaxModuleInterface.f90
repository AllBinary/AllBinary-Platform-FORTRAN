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
! package org.allbinary.business.user.commerce.money.tax.modules
module TaxModuleInterface_m
  use JR_m
  use StoreFrontInterface_m
  use StreetAddress_m
  use Float_m
  use Boolean_m
  implicit none

  type, extends(JObject) :: TaxModuleInterface
  contains
    procedure :: jm_getTaxRate_2 => TaxModuleInterface_jm_getTaxRate_2
    procedure :: jm_isValid_2 => TaxModuleInterface_jm_isValid_2
  end type


contains

  function TaxModuleInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TaxModuleInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TaxModuleInterface)
      jresult => object
    end select
  end function

  function TaxModuleInterface_jnew_0() result(this)
    class(TaxModuleInterface), pointer :: this
    allocate(this)
    this%jclass = 'TaxModuleInterface'
  end function

  recursive function TaxModuleInterface_jm_getTaxRate_2(this, j_streetAddress, j_storeFrontInterface) result(jresult)
    class(TaxModuleInterface), target :: this
    class(StreetAddress), target, optional :: j_streetAddress
    class(StoreFrontInterface), target, optional :: j_storeFrontInterface
    real(4) :: jresult
    error stop 'AbstractMethodError: TaxModuleInterface.getTaxRate'
  end function

  recursive function TaxModuleInterface_jm_isValid_2(this, j_streetAddress, j_storeFrontInterface) result(jresult)
    class(TaxModuleInterface), target :: this
    class(StreetAddress), target, optional :: j_streetAddress
    class(StoreFrontInterface), target, optional :: j_storeFrontInterface
    logical :: jresult
    error stop 'AbstractMethodError: TaxModuleInterface.isValid'
  end function
end module TaxModuleInterface_m

