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
! package org.allbinary.media.image.analysis
module ImageAnalysisResults_m
  use JR_m
  use ImageColorRangeResults_m
  use ImageColorResults_m
  implicit none

  type, extends(JObject) :: ImageAnalysisResults
    class(ImageColorRangeResults), pointer :: f_imageColorRangeResults => null()
    class(ImageColorResults), pointer :: f_imageColorResults => null()
    real(4) :: f_averageAmbientLevel = 0.0
  contains
    procedure :: jm_getImageColorRangeResults_0 => ImageAnalysisResults_jm_getImageColorRangeResults_0
    procedure :: jm_setImageColorRangeResults_1 => ImageAnalysisResults_jm_setImageColorRangeResults_1
    procedure :: jm_getAverageAmbientLevel_0 => ImageAnalysisResults_jm_getAverageAmbientLevel_0
    procedure :: jm_setAverageAmbientLevel_1 => ImageAnalysisResults_jm_setAverageAmbientLevel_1
    procedure :: jm_getImageColorResults_0 => ImageAnalysisResults_jm_getImageColorResults_0
    procedure :: jm_setImageColorResults_1 => ImageAnalysisResults_jm_setImageColorResults_1
  end type


contains

  function ImageAnalysisResults_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImageAnalysisResults), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImageAnalysisResults)
      jresult => object
    end select
  end function

  recursive function ImageAnalysisResults_jnew_0() result(this)
    class(ImageAnalysisResults), pointer :: this
    allocate(this)
    this%jclass = 'ImageAnalysisResults'
    
    
    
        this%f_imageColorRangeResults => ImageColorRangeResults_jnew_0()
        this%f_imageColorResults => ImageColorResults_jnew_0()
  end function

  recursive function ImageAnalysisResults_jm_getImageColorRangeResults_0(this) result(jresult)
    class(ImageAnalysisResults), target :: this
    class(ImageColorRangeResults), pointer :: jresult
        jresult => this%f_imageColorRangeResults
        return
  end function

  recursive subroutine ImageAnalysisResults_jm_setImageColorRangeResults_1(this, j_imageColorRangeResults)
    class(ImageAnalysisResults), target :: this
    class(ImageColorRangeResults), target, optional :: j_imageColorRangeResults
        this%f_imageColorRangeResults => j_imageColorRangeResults
  end subroutine

  recursive function ImageAnalysisResults_jm_getAverageAmbientLevel_0(this) result(jresult)
    class(ImageAnalysisResults), target :: this
    real(4) :: jresult
        jresult = this%f_averageAmbientLevel
        return
  end function

  recursive subroutine ImageAnalysisResults_jm_setAverageAmbientLevel_1(this, j_averageAmbientLevel)
    class(ImageAnalysisResults), target :: this
    real(4), value :: j_averageAmbientLevel
        this%f_averageAmbientLevel = j_averageAmbientLevel
  end subroutine

  recursive function ImageAnalysisResults_jm_getImageColorResults_0(this) result(jresult)
    class(ImageAnalysisResults), target :: this
    class(ImageColorResults), pointer :: jresult
        jresult => this%f_imageColorResults
        return
  end function

  recursive subroutine ImageAnalysisResults_jm_setImageColorResults_1(this, j_imageColorResults)
    class(ImageAnalysisResults), target :: this
    class(ImageColorResults), target, optional :: j_imageColorResults
        this%f_imageColorResults => j_imageColorResults
  end subroutine
end module ImageAnalysisResults_m

