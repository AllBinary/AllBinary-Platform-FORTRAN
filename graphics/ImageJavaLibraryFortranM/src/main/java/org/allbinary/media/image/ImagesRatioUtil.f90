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
! package org.allbinary.media.image
module ImagesRatioUtil_m
  use JR_m
  use BufferedImage_m
  use LogUtil_m
  use CommonLabels_m
  use ImageUtil_m
  use Point_m
  use Graphics2D_m
  implicit none

  type, extends(JObject) :: ImagesRatioUtil
    class(LogUtil), pointer :: f_logUtil => null()
    class(ImageUtil), pointer :: f_imageUtil => null()
  contains
    procedure :: jm_isEqual_2 => ImagesRatioUtil_jm_isEqual_2
    procedure :: jm_getAverage_2 => ImagesRatioUtil_jm_getAverage_2
    procedure :: jm_fudge_2 => ImagesRatioUtil_jm_fudge_2
    procedure :: jm_fudge_3 => ImagesRatioUtil_jm_fudge_3
  end type

  class(ImagesRatioUtil), pointer, save :: ImagesRatioUtil_jcell_instance => null()
  logical, save :: ImagesRatioUtil_jset_instance = .false.

contains

  function ImagesRatioUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImagesRatioUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImagesRatioUtil)
      jresult => object
    end select
  end function

  function ImagesRatioUtil_jstatic_instance() result(jresult)
    class(ImagesRatioUtil), pointer :: jresult
    if (.not. ImagesRatioUtil_jset_instance) then
      ImagesRatioUtil_jset_instance = .true.
      ImagesRatioUtil_jcell_instance => ImagesRatioUtil_jnew_0()
    end if
    jresult => ImagesRatioUtil_jcell_instance
  end function

  subroutine ImagesRatioUtil_jsetstatic_instance(jvalue)
    class(ImagesRatioUtil), target, optional :: jvalue
    ImagesRatioUtil_jset_instance = .true.
    if (present(jvalue)) then
      ImagesRatioUtil_jcell_instance => jvalue
    else
      ImagesRatioUtil_jcell_instance => null()
    end if
  end subroutine

  recursive function ImagesRatioUtil_jnew_0() result(this)
    class(ImagesRatioUtil), pointer :: this
    allocate(this)
    this%jclass = 'ImagesRatioUtil'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_imageUtil => ImageUtil_jm_getInstance_0()
        continue
  end function

  recursive function ImagesRatioUtil_jm_getInstance_0() result(jresult)
    class(ImagesRatioUtil), pointer :: jresult
        jresult => ImagesRatioUtil_jstatic_instance()
        return
  end function

  recursive function ImagesRatioUtil_jm_isEqual_2(this, j_bufferedImageArray, j_totalImages) result(jresult)
    class(ImagesRatioUtil), target :: this
    type(JRef) :: j_bufferedImageArray(:)
    integer(4), value :: j_totalImages
    logical :: jresult
    integer(4) :: j_end
    real(8) :: j_ratio
    integer(4) :: j_index
        j_end = j_totalImages
        if ((size(j_bufferedImageArray, 1) < j_totalImages)) then
            j_end = size(j_bufferedImageArray, 1)
        end if
        associate (jstaticref1 => BufferedImage_jcast(j_bufferedImageArray((0) + 1)%v))
        j_ratio = ((real(jstaticref1%jm_getWidth_0(), 8) / real(jstaticref1%jm_getHeight_0(), 8)))
        end associate
        j_index = 1
        do while ((j_index < j_end))
            associate (jstaticref2 => BufferedImage_jcast(j_bufferedImageArray((j_index) + 1)%v))
            if ((j_ratio /= ((real(jstaticref2%jm_getWidth_0(), 8) / real(jstaticref2%jm_getHeight_0(), 8))))) then
                jresult = .false.
                return
            end if
            end associate
            j_index = j_index + 1
        end do
        jresult = .true.
        return
  end function

  recursive function ImagesRatioUtil_jm_getAverage_2(this, j_bufferedImageArray, j_totalImages) result(jresult)
    class(ImagesRatioUtil), target :: this
    type(JRef) :: j_bufferedImageArray(:)
    integer(4), value :: j_totalImages
    real(8) :: jresult
    real(8) :: j_ratio
    integer(4) :: j_end
    integer(4) :: j_index
        j_ratio = 0.0d0
        j_end = j_totalImages
        if ((size(j_bufferedImageArray, 1) < j_totalImages)) then
            j_end = size(j_bufferedImageArray, 1)
        end if
        j_index = 0
        do while ((j_index < j_end))
            associate (jstaticref3 => BufferedImage_jcast(j_bufferedImageArray((j_index) + 1)%v))
            j_ratio = (j_ratio + ((real(jstaticref3%jm_getWidth_0(), 8) / real(jstaticref3%jm_getHeight_0(), 8))))
            end associate
            j_index = j_index + 1
        end do
        jresult = ((j_ratio / real(j_end, 8)))
        return
  end function

  recursive function ImagesRatioUtil_jm_fudge_2(this, j_bufferedImage, j_ratio) result(jresult)
    class(ImagesRatioUtil), target :: this
    class(BufferedImage), target, optional :: j_bufferedImage
    real(8), value :: j_ratio
    class(BufferedImage), pointer :: jresult
    real(8) :: j_imageRatio
    class(Point), pointer :: j_point
    integer(4) :: j_newHeight
    integer(4) :: j_newWidth
    class(CommonLabels), pointer :: j_commonLabels
    class(BufferedImage), pointer :: j_newBufferedImage
    class(Graphics2D), pointer :: j_g
    class(BufferedImage), pointer :: j_firstColumnBufferedImage
    class(BufferedImage), pointer :: j_lastColumnBufferedImage
    integer(4) :: j_index
    class(BufferedImage), pointer :: j_firstRowBufferedImage
    class(BufferedImage), pointer :: j_lastRowBufferedImage
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_imageRatio = ((real(j_bufferedImage%jm_getWidth_0(), 8) / real(j_bufferedImage%jm_getHeight_0(), 8)))
        j_point => Point_jnew_0()
        j_newHeight = j_bufferedImage%jm_getHeight_0()
        j_newWidth = j_bufferedImage%jm_getWidth_0()
        if ((j_ratio > j_imageRatio)) then
            j_newWidth = JR_d2i(real(((real(j_bufferedImage%jm_getHeight_0(), 8) * j_ratio)), 8))
            j_point%f_x = (((j_newWidth - j_bufferedImage%jm_getWidth_0())) / 2)
        else
            j_newHeight = JR_d2i(real(((real(j_bufferedImage%jm_getWidth_0(), 8) / j_ratio)), 8))
            j_point%f_y = (((j_newHeight - j_bufferedImage%jm_getHeight_0())) / 2)
        end if
        j_commonLabels => CommonLabels_jm_getInstance_0()
        call this%f_logUtil%jm_putF_3((((((((((j_commonLabels%f_WIDTH_LABEL // JR_intString(j_bufferedImage%jm_getWidth_0())) // ' newWidth: ') // JR_intString(j_newWidth)) // j_commonLabels%f_HEIGHT_LABEL) // JR_intString(j_bufferedImage%jm_getHeight_0())) // ' newHeight: ') // JR_intString(j_newHeight)) // ' needed ratio: ') // JR_doubleString(((real(j_newWidth, 8) / real(j_newHeight, 8))))), this, 'fudge')
        j_newBufferedImage => this%f_imageUtil%jm_create_2(j_newWidth, j_newHeight)
        j_g => j_newBufferedImage%jm_createGraphics_0()
        if ((j_point%f_x > 0)) then
            j_firstColumnBufferedImage => j_bufferedImage%jm_getSubimage_4(0, 0, 1, j_bufferedImage%jm_getHeight_0())
            j_lastColumnBufferedImage => j_bufferedImage%jm_getSubimage_4((j_bufferedImage%jm_getWidth_0() - 1), 0, 1, j_bufferedImage%jm_getHeight_0())
            call this%f_logUtil%jm_putF_3('Draw some columns to fill in gap', this, 'fudge')
            j_index = 0
            do while ((j_index < j_point%f_x))
                call j_g%jm_drawImage_4(j_firstColumnBufferedImage, j_index, 0, null())
                call j_g%jm_drawImage_4(j_lastColumnBufferedImage, (j_newWidth - j_index), 0, null())
                j_index = j_index + 1
            end do
        end if
        if ((j_point%f_y > 0)) then
            j_firstRowBufferedImage => j_bufferedImage%jm_getSubimage_4(0, 0, j_bufferedImage%jm_getWidth_0(), 1)
            j_lastRowBufferedImage => j_bufferedImage%jm_getSubimage_4(0, (j_bufferedImage%jm_getHeight_0() - 1), j_bufferedImage%jm_getWidth_0(), 1)
            call this%f_logUtil%jm_putF_3('Draw some rows to fill in gap', this, 'fudge')
            j_index = 0
            do while ((j_index < j_point%f_y))
                call j_g%jm_drawImage_4(j_firstRowBufferedImage, 0, j_index, null())
                call j_g%jm_drawImage_4(j_lastRowBufferedImage, 0, (j_newHeight - j_index), null())
                j_index = j_index + 1
            end do
        end if
        call j_g%jm_drawImage_6(j_bufferedImage, j_point%f_x, j_point%f_y, j_bufferedImage%jm_getWidth_0(), j_bufferedImage%jm_getHeight_0(), null())
        jresult => j_newBufferedImage
        return
  end function

  recursive function ImagesRatioUtil_jm_fudge_3(this, j_bufferedImageArray, j_totalImages, j_ratio) result(jresult)
    class(ImagesRatioUtil), target :: this
    type(JRef) :: j_bufferedImageArray(:)
    integer(4), value :: j_totalImages
    real(8), value :: j_ratio
    type(JRef), allocatable :: jresult(:)
    integer(4) :: j_end
    type(JRef), allocatable :: j_fudgedBufferedImageArray(:)
    integer(4) :: j_index
        j_end = j_totalImages
        if ((size(j_bufferedImageArray, 1) < j_totalImages)) then
            j_end = size(j_bufferedImageArray, 1)
        end if
        j_fudgedBufferedImageArray = JR_newRefArray(j_end)
        j_index = 0
        do while ((j_index < j_end))
            j_fudgedBufferedImageArray((j_index) + 1)%v => this%jm_fudge_2(BufferedImage_jcast(j_bufferedImageArray((j_index) + 1)%v), j_ratio)
            j_index = j_index + 1
        end do
        jresult = j_fudgedBufferedImageArray
        return
  end function
end module ImagesRatioUtil_m

