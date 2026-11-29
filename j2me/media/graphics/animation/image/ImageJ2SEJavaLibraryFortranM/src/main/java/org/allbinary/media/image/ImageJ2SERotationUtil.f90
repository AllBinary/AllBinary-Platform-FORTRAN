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
module ImageJ2SERotationUtil_m
  use JR_m
  use Graphics2D_m
  use Image_m
  use BufferedImage_m
  use ImageUtil_m
  use ImageJ2SEUtil_m
  implicit none

  type, extends(JObject) :: ImageJ2SERotationUtil
    class(ImageUtil), pointer :: f_imageUtil => null()
    class(ImageJ2SEUtil), pointer :: f_imageJ2SEUtil => null()
    real(8) :: f_TWO_PIE = 0.0d0
  contains
    procedure :: jm_getRotatedImage_2 => ImageJ2SERotationUtil_jm_getRotatedImage_2
    procedure :: jm_getRotatedImageRadians_2 => ImageJ2SERotationUtil_jm_getRotatedImageRadians_2
    procedure :: jm_drawRotatedImageRadians_4 => ImageJ2SERotationUtil_jm_drawRotatedImageRadians_4
    procedure :: jm_rotateImage_3 => ImageJ2SERotationUtil_jm_rotateImage_3
    procedure :: jm_createRotatedImage_3 => ImageJ2SERotationUtil_jm_createRotatedImage_3
    procedure :: jm_getRotatedImages_3 => ImageJ2SERotationUtil_jm_getRotatedImages_3
    procedure :: jm_createSpriteImage_1 => ImageJ2SERotationUtil_jm_createSpriteImage_1
  end type

  class(ImageJ2SERotationUtil), pointer, save :: ImageJ2SERotationUtil_jcell_instance => null()
  logical, save :: ImageJ2SERotationUtil_jset_instance = .false.

contains

  function ImageJ2SERotationUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImageJ2SERotationUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImageJ2SERotationUtil)
      jresult => object
    end select
  end function

  function ImageJ2SERotationUtil_jstatic_instance() result(jresult)
    class(ImageJ2SERotationUtil), pointer :: jresult
    if (.not. ImageJ2SERotationUtil_jset_instance) then
      ImageJ2SERotationUtil_jset_instance = .true.
      ImageJ2SERotationUtil_jcell_instance => ImageJ2SERotationUtil_jnew_0()
    end if
    jresult => ImageJ2SERotationUtil_jcell_instance
  end function

  subroutine ImageJ2SERotationUtil_jsetstatic_instance(jvalue)
    class(ImageJ2SERotationUtil), target, optional :: jvalue
    ImageJ2SERotationUtil_jset_instance = .true.
    if (present(jvalue)) then
      ImageJ2SERotationUtil_jcell_instance => jvalue
    else
      ImageJ2SERotationUtil_jcell_instance => null()
    end if
  end subroutine

  recursive function ImageJ2SERotationUtil_jnew_0() result(this)
    class(ImageJ2SERotationUtil), pointer :: this
    allocate(this)
    this%jclass = 'ImageJ2SERotationUtil'
    this%f_imageUtil => ImageUtil_jm_getInstance_0()
    this%f_imageJ2SEUtil => ImageJ2SEUtil_jm_getInstance_0()
    this%f_TWO_PIE = (2.0d0 * Math_jstatic_PI())
        continue
  end function

  recursive function ImageJ2SERotationUtil_jm_getInstance_0() result(jresult)
    class(ImageJ2SERotationUtil), pointer :: jresult
        jresult => ImageJ2SERotationUtil_jstatic_instance()
        return
  end function

  recursive function ImageJ2SERotationUtil_jm_getRotatedImage_2(this, j_bufferedImage, j_totalAngle) result(jresult)
    class(ImageJ2SERotationUtil), target :: this
    class(Image), target, optional :: j_bufferedImage
    integer(4), value :: j_totalAngle
    class(BufferedImage), pointer :: jresult
        jresult => this%jm_getRotatedImageRadians_2(j_bufferedImage, ((this%f_TWO_PIE * real(j_totalAngle, 8)) / 360.0d0))
        return
  end function

  recursive function ImageJ2SERotationUtil_jm_getRotatedImageRadians_2(this, j_bufferedImage, j_radians) result(jresult)
    class(ImageJ2SERotationUtil), target :: this
    class(Image), target, optional :: j_bufferedImage
    real(8), value :: j_radians
    class(BufferedImage), pointer :: jresult
    class(BufferedImage), pointer :: j_newBufferedImage
        j_newBufferedImage => this%f_imageUtil%jm_create_2(j_bufferedImage%jm_getWidth_1(null()), j_bufferedImage%jm_getHeight_1(null()))
        jresult => this%jm_drawRotatedImageRadians_4(j_bufferedImage, j_newBufferedImage, j_newBufferedImage%jm_createGraphics_0(), j_radians)
        return
  end function

  recursive function ImageJ2SERotationUtil_jm_drawRotatedImageRadians_4(this, j_bufferedImage, j_newBufferedImage, j_g, j_radians) result(jresult)
    class(ImageJ2SERotationUtil), target :: this
    class(Image), target, optional :: j_bufferedImage
    class(BufferedImage), target, optional :: j_newBufferedImage
    class(Graphics2D), target, optional :: j_g
    real(8), value :: j_radians
    class(BufferedImage), pointer :: jresult
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call j_g%jm_rotate_3(j_radians, (j_newBufferedImage%jm_getWidth_1(null()) / 2), (j_newBufferedImage%jm_getHeight_1(null()) / 2))
        call j_g%jm_drawImage_6(j_bufferedImage, 0, 0, j_bufferedImage%jm_getWidth_1(null()), j_bufferedImage%jm_getHeight_1(null()), null())
        call j_g%jm_dispose_0()
        jresult => j_newBufferedImage
        return
  end function

  recursive function ImageJ2SERotationUtil_jm_rotateImage_3(this, j_bufferedImage, j_newBufferedImage, j_totalAngle) result(jresult)
    class(ImageJ2SERotationUtil), target :: this
    class(Image), target, optional :: j_bufferedImage
    class(BufferedImage), target, optional :: j_newBufferedImage
    integer(4), value :: j_totalAngle
    class(BufferedImage), pointer :: jresult
    class(Graphics2D), pointer :: j_g
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_g => j_newBufferedImage%jm_createGraphics_0()
        call j_g%jm_setBackground_1(this%f_imageJ2SEUtil%f_TRANSPARENT_COLOR)
        call j_g%jm_clearRect_4(0, 0, j_newBufferedImage%jm_getWidth_0(), j_newBufferedImage%jm_getHeight_0())
        jresult => this%jm_drawRotatedImageRadians_4(j_bufferedImage, j_newBufferedImage, j_g, ((this%f_TWO_PIE * real(j_totalAngle, 8)) / 360.0d0))
        return
  end function

  recursive function ImageJ2SERotationUtil_jm_createRotatedImage_3(this, j_bufferedImage, j_newBufferedImage, j_totalAngle) result(jresult)
    class(ImageJ2SERotationUtil), target :: this
    class(Image), target, optional :: j_bufferedImage
    class(BufferedImage), target, optional :: j_newBufferedImage
    integer(4), value :: j_totalAngle
    class(BufferedImage), pointer :: jresult
    class(Graphics2D), pointer :: j_g
        j_g => j_newBufferedImage%jm_createGraphics_0()
        jresult => this%jm_drawRotatedImageRadians_4(j_bufferedImage, j_newBufferedImage, j_g, ((this%f_TWO_PIE * real(j_totalAngle, 8)) / 360.0d0))
        return
  end function

  recursive function ImageJ2SERotationUtil_jm_getRotatedImages_3(this, j_bufferedImage, j_numberOfFrames, j_totalAngle) result(jresult)
    class(ImageJ2SERotationUtil), target :: this
    class(Image), target, optional :: j_bufferedImage
    integer(4), value :: j_numberOfFrames
    integer(4), value :: j_totalAngle
    type(JRef), allocatable :: jresult(:)
    type(JRef), allocatable :: j_bufferedImageArray(:)
    real(8) :: j_arc
    integer(4) :: j_size
    real(8) :: j_radians
    integer(4) :: j_index
        j_bufferedImageArray = JR_newRefArray(j_numberOfFrames)
        j_arc = ((this%f_TWO_PIE * real(j_totalAngle, 8)) / 360.0d0)
        j_size = size(j_bufferedImageArray, 1)
        j_index = 0
        do while ((j_index < j_size))
            j_radians = (((j_arc / real(j_size, 8))) * real(j_index, 8))
            j_bufferedImageArray((j_index) + 1)%v => this%jm_getRotatedImageRadians_2(j_bufferedImage, j_radians)
            j_index = j_index + 1
        end do
        jresult = j_bufferedImageArray
        return
  end function

  recursive function ImageJ2SERotationUtil_jm_createSpriteImage_1(this, j_bufferedImageArray) result(jresult)
    class(ImageJ2SERotationUtil), target :: this
    type(JRef) :: j_bufferedImageArray(:)
    class(BufferedImage), pointer :: jresult
    integer(4) :: j_columns
    integer(4) :: j_rows
    integer(4) :: j_size
    class(BufferedImage), pointer :: j_firstBufferedImage
    class(BufferedImage), pointer :: j_bufferedImage
    class(Graphics2D), pointer :: j_g
    integer(4) :: j_columnIndex
    integer(4) :: j_rowIndex
    class(BufferedImage), pointer :: j_nextBufferedImage
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_columns = 9
        j_rows = 0
        j_size = size(j_bufferedImageArray, 1)
        if ((j_size < j_columns)) then
            j_columns = j_size
        end if
        j_rows = ((j_size / j_columns))
        if ((mod(j_size, j_columns) /= 0)) then
            j_rows = j_rows + 1
        end if
        j_firstBufferedImage => BufferedImage_jcast(j_bufferedImageArray((0) + 1)%v)
        j_bufferedImage => this%f_imageUtil%jm_create_2((j_firstBufferedImage%jm_getWidth_1(null()) * j_columns), (j_firstBufferedImage%jm_getHeight_1(null()) * j_rows))
        j_g => j_bufferedImage%jm_createGraphics_0()
        j_columnIndex = 0
        j_rowIndex = 0
        continue
        j_index = 0
        do while ((j_index < j_size))
            if ((((j_index / 9) /= 0) .and. (mod(j_index, 9) == 0))) then
                j_rowIndex = j_rowIndex + 1
                j_columnIndex = 0
            end if
            j_nextBufferedImage => BufferedImage_jcast(j_bufferedImageArray((j_index) + 1)%v)
            call j_g%jm_drawImage_6(j_nextBufferedImage, (j_nextBufferedImage%jm_getWidth_1(null()) * j_columnIndex), (j_nextBufferedImage%jm_getHeight_1(null()) * j_rowIndex), j_nextBufferedImage%jm_getWidth_1(null()), j_nextBufferedImage%jm_getHeight_1(null()), null())
            j_columnIndex = j_columnIndex + 1
            j_index = j_index + 1
        end do
        call j_g%jm_dispose_0()
        jresult => j_bufferedImage
        return
  end function
end module ImageJ2SERotationUtil_m

