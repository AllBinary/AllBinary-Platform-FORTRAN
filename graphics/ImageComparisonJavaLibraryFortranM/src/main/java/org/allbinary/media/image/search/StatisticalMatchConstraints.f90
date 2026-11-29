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
! package org.allbinary.media.image.search
module StatisticalMatchConstraints_m
  use JR_m
  implicit none

  type, extends(JObject) :: StatisticalMatchConstraints
  end type


contains

  function StatisticalMatchConstraints_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StatisticalMatchConstraints), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StatisticalMatchConstraints)
      jresult => object
    end select
  end function

  recursive function StatisticalMatchConstraints_jnew_0() result(this)
    class(StatisticalMatchConstraints), pointer :: this
    allocate(this)
    this%jclass = 'StatisticalMatchConstraints'
        continue
  end function
end module StatisticalMatchConstraints_m

