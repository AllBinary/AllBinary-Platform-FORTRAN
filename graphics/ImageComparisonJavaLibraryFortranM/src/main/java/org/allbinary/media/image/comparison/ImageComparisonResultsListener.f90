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
! package org.allbinary.media.image.comparison
module ImageComparisonResultsListener_m
  use JR_m
  use BasicEventListenerInterface_m
  use ImageComparisonResultsEvent_m
  implicit none

  type, extends(BasicEventListenerInterface) :: ImageComparisonResultsListener
  contains
    procedure :: jm_onImageComparisonResultsEvent_1 => ImageComparisonResultsListener_jm_onImageComparisonRes_22f7c798
  end type


contains

  function ImageComparisonResultsListener_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImageComparisonResultsListener), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImageComparisonResultsListener)
      jresult => object
    end select
  end function

  function ImageComparisonResultsListener_jnew_0() result(this)
    class(ImageComparisonResultsListener), pointer :: this
    allocate(this)
    this%jclass = 'ImageComparisonResultsListener'
  end function

  recursive subroutine ImageComparisonResultsListener_jm_onImageComparisonRes_22f7c798(this, j_imageComparisonResultsEvent)
    class(ImageComparisonResultsListener), target :: this
    class(ImageComparisonResultsEvent), target, optional :: j_imageComparisonResultsEvent
    error stop 'AbstractMethodError: ImageComparisonResultsListener.onImageComparisonResultsEvent'
  end subroutine
end module ImageComparisonResultsListener_m

