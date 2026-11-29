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
! package org.allbinary.business.advertisement.affiliate.sales
module AffiliateSales_m
  use JR_m
  use Boolean_m
  implicit none

  type, extends(JObject) :: AffiliateSales
  contains
    procedure :: jm_isValid_0 => AffiliateSales_jm_isValid_0
  end type


contains

  function AffiliateSales_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AffiliateSales), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AffiliateSales)
      jresult => object
    end select
  end function

  recursive function AffiliateSales_jnew_0() result(this)
    class(AffiliateSales), pointer :: this
    allocate(this)
    this%jclass = 'AffiliateSales'
        continue
  end function

  recursive function AffiliateSales_jm_isValid_0(this) result(jresult)
    class(AffiliateSales), target :: this
    logical :: jresult
        jresult = .true.
        return
  end function
end module AffiliateSales_m

