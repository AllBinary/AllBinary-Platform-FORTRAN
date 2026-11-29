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
module ImageComparisonResultsEvent_m
  use JR_m
  use AllBinaryEventObject_m
  use ImageComparisonResult_m
  implicit none

  type, extends(AllBinaryEventObject) :: ImageComparisonResultsEvent
    class(ImageComparisonResult), pointer :: f_imageComparisonResult => null()
  contains
    procedure :: jm_getImageComparisonResult_0 => ImageComparisonResultsEvent_jm_getImageComparisonResult_0
    procedure :: jm_setImageComparisonResult_1 => ImageComparisonResultsEvent_jm_setImageComparisonResult_1
  end type


contains

  function ImageComparisonResultsEvent_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImageComparisonResultsEvent), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImageComparisonResultsEvent)
      jresult => object
    end select
  end function

  recursive function ImageComparisonResultsEvent_jnew_2(j_anyType, j_imageComparisonInfo) result(this)
    class(JObject), target, optional :: j_anyType
    class(ImageComparisonResult), target, optional :: j_imageComparisonInfo
    class(ImageComparisonResultsEvent), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'ImageComparisonResultsEvent'
    
        continue ! super()
        call this%jm_setImageComparisonResult_1(j_imageComparisonInfo)
  end function

  recursive function ImageComparisonResultsEvent_jm_getImageComparisonResult_0(this) result(jresult)
    class(ImageComparisonResultsEvent), target :: this
    class(ImageComparisonResult), pointer :: jresult
        jresult => this%f_imageComparisonResult
        return
  end function

  recursive subroutine ImageComparisonResultsEvent_jm_setImageComparisonResult_1(this, j_imageComparisonResult)
    class(ImageComparisonResultsEvent), target :: this
    class(ImageComparisonResult), target, optional :: j_imageComparisonResult
        this%f_imageComparisonResult => j_imageComparisonResult
  end subroutine
end module ImageComparisonResultsEvent_m

