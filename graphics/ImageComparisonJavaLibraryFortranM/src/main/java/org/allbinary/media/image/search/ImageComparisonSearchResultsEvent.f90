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
module ImageComparisonSearchResultsEvent_m
  use JR_m
  use AllBinaryEventObject_m
  use ImageComparisonSearch_m
  implicit none

  type, extends(AllBinaryEventObject) :: ImageComparisonSearchResultsEvent
    class(ImageComparisonSearch), pointer :: f_imageComparisonSearch => null()
  contains
    procedure :: jm_getImageComparisonSearch_0 => ImageComparisonSearchResultsEvent_jm_getImageComparisonSearch_0
    procedure :: jm_setImageComparisonSearch_1 => ImageComparisonSearchResultsEvent_jm_setImageComparisonSearch_1
  end type


contains

  function ImageComparisonSearchResultsEvent_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImageComparisonSearchResultsEvent), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImageComparisonSearchResultsEvent)
      jresult => object
    end select
  end function

  recursive function ImageComparisonSearchResultsEvent_jnew_2(j_anyType, j_imageComparisonSearch) result(this)
    class(JObject), target, optional :: j_anyType
    class(ImageComparisonSearch), target, optional :: j_imageComparisonSearch
    class(ImageComparisonSearchResultsEvent), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'ImageComparisonSearchResultsEvent'
    
        continue ! super()
        call this%jm_setImageComparisonSearch_1(j_imageComparisonSearch)
  end function

  recursive function ImageComparisonSearchResultsEvent_jm_getImageComparisonSearch_0(this) result(jresult)
    class(ImageComparisonSearchResultsEvent), target :: this
    class(ImageComparisonSearch), pointer :: jresult
        jresult => this%f_imageComparisonSearch
        return
  end function

  recursive subroutine ImageComparisonSearchResultsEvent_jm_setImageComparisonSearch_1(this, j_imageComparisonSearch)
    class(ImageComparisonSearchResultsEvent), target :: this
    class(ImageComparisonSearch), target, optional :: j_imageComparisonSearch
        this%f_imageComparisonSearch => j_imageComparisonSearch
  end subroutine
end module ImageComparisonSearchResultsEvent_m

