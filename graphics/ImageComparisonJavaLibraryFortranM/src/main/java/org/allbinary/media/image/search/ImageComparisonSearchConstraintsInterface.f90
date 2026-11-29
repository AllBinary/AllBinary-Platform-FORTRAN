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
module ImageComparisonSearchConstraintsInterface_m
  use JR_m
  use BasicArrayList_m
  implicit none

  type, extends(JObject) :: ImageComparisonSearchConstraintsInterface
  contains
    procedure :: jm_getStatisticalMatchConstraintsVector_0 => ImageComparisonSearchConstraintsInterface_jm_getStatis_0c13ee56
  end type


contains

  function ImageComparisonSearchConstraintsInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImageComparisonSearchConstraintsInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImageComparisonSearchConstraintsInterface)
      jresult => object
    end select
  end function

  function ImageComparisonSearchConstraintsInterface_jnew_0() result(this)
    class(ImageComparisonSearchConstraintsInterface), pointer :: this
    allocate(this)
    this%jclass = 'ImageComparisonSearchConstraintsInterface'
  end function

  recursive function ImageComparisonSearchConstraintsInterface_jm_getStatis_0c13ee56(this) result(jresult)
    class(ImageComparisonSearchConstraintsInterface), target :: this
    class(BasicArrayList), pointer :: jresult
    error stop 'AbstractMethodError: ImageComparisonSearchConstraintsInterface.getStatisticalMatchConstraintsVector'
  end function
end module ImageComparisonSearchConstraintsInterface_m

