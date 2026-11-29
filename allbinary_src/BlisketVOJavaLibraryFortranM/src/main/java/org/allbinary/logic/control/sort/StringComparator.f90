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
! package org.allbinary.logic.control.sort
module StringComparator_m
  use JR_m
  use Comparator_m
  implicit none

  type, extends(JObject) :: StringComparator
  contains
    procedure :: jm_compare_2 => StringComparator_jm_compare_2
  end type


contains

  function StringComparator_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StringComparator), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StringComparator)
      jresult => object
    end select
  end function

  recursive function StringComparator_jnew_0() result(this)
    class(StringComparator), pointer :: this
    allocate(this)
    this%jclass = 'StringComparator'
        continue
  end function

  recursive function StringComparator_jm_compare_2(this, j_anyType, j_object2) result(jresult)
    class(StringComparator), target :: this
    class(JObject), target, optional :: j_anyType
    class(JObject), target, optional :: j_object2
    integer(4) :: jresult
    character(len=:), allocatable :: j_string
    character(len=:), allocatable :: j_string2
        j_string = j_anyType
        j_string2 = j_object2
        jresult = JR_compareTo(j_string, j_string2)
        return
  end function
end module StringComparator_m

