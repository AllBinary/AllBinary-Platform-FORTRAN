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
! package org.allbinary.business.installer
module Portion_m
  use JR_m
  use HashMap_m
  use Integer_m
  implicit none

  type, extends(JObject) :: Portion
    integer(4) :: f_current = 0
    integer(4) :: f_total = 0
  contains
    procedure :: jm_getCurrent_0 => Portion_jm_getCurrent_0
    procedure :: jm_getTotal_0 => Portion_jm_getTotal_0
  end type


contains

  function Portion_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(Portion), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (Portion)
      jresult => object
    end select
  end function

  recursive function Portion_jnew_1(j_hashMap) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(Portion), pointer :: this
    allocate(this)
    this%jclass = 'Portion'
    
    
        this%f_current = JR_unboxInt(j_hashMap%jm_get_1('current'))
        this%f_total = JR_unboxInt(j_hashMap%jm_get_1('total'))
  end function

  recursive function Portion_jm_getCurrent_0(this) result(jresult)
    class(Portion), target :: this
    integer(4) :: jresult
        jresult = this%f_current
        return
  end function

  recursive function Portion_jm_getTotal_0(this) result(jresult)
    class(Portion), target :: this
    integer(4) :: jresult
        jresult = this%f_total
        return
  end function
end module Portion_m

