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
module ImageComparisonSearchResultsListener_m
  use JR_m
  use BasicEventListenerInterface_m
  use ImageComparisonSearchResultsEvent_m
  implicit none

  type, extends(BasicEventListenerInterface) :: ImageComparisonSearchResultsListener
  contains
    procedure :: jm_onImageComparisonResultsEvent_1 => ImageComparisonSearchResultsListener_jm_onImageCompari_80948c60
  end type


contains

  function ImageComparisonSearchResultsListener_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImageComparisonSearchResultsListener), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImageComparisonSearchResultsListener)
      jresult => object
    end select
  end function

  function ImageComparisonSearchResultsListener_jnew_0() result(this)
    class(ImageComparisonSearchResultsListener), pointer :: this
    allocate(this)
    this%jclass = 'ImageComparisonSearchResultsListener'
  end function

  recursive subroutine ImageComparisonSearchResultsListener_jm_onImageCompari_80948c60(this, j_imageComparisonSearchResultsEvent)
    class(ImageComparisonSearchResultsListener), target :: this
    class(ImageComparisonSearchResultsEvent), target, optional :: j_imageComparisonSearchResultsEvent
    error stop 'AbstractMethodError: ImageComparisonSearchResultsListener.onImageComparisonResultsEvent'
  end subroutine
end module ImageComparisonSearchResultsListener_m

