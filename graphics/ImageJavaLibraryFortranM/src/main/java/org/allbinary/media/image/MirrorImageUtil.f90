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
module MirrorImageUtil_m
  use JR_m
  use AffineTransform_m
  use AffineTransformOp_m
  use BufferedImage_m
  use LogUtil_m
  use ImageUtil_m
  use Graphics2D_m
  implicit none

  type, extends(JObject) :: MirrorImageUtil
    class(LogUtil), pointer :: f_logUtil => null()
    class(ImageUtil), pointer :: f_imageUtil => null()
  contains
    procedure :: jm_getImage_3 => MirrorImageUtil_jm_getImage_3
    procedure :: jm_getImages_3 => MirrorImageUtil_jm_getImages_3
  end type

  class(MirrorImageUtil), pointer, save :: MirrorImageUtil_jcell_instance => null()
  logical, save :: MirrorImageUtil_jset_instance = .false.

contains

  function MirrorImageUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MirrorImageUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MirrorImageUtil)
      jresult => object
    end select
  end function

  function MirrorImageUtil_jstatic_instance() result(jresult)
    class(MirrorImageUtil), pointer :: jresult
    if (.not. MirrorImageUtil_jset_instance) then
      MirrorImageUtil_jset_instance = .true.
      MirrorImageUtil_jcell_instance => MirrorImageUtil_jnew_0()
    end if
    jresult => MirrorImageUtil_jcell_instance
  end function

  subroutine MirrorImageUtil_jsetstatic_instance(jvalue)
    class(MirrorImageUtil), target, optional :: jvalue
    MirrorImageUtil_jset_instance = .true.
    if (present(jvalue)) then
      MirrorImageUtil_jcell_instance => jvalue
    else
      MirrorImageUtil_jcell_instance => null()
    end if
  end subroutine

  recursive function MirrorImageUtil_jnew_0() result(this)
    class(MirrorImageUtil), pointer :: this
    allocate(this)
    this%jclass = 'MirrorImageUtil'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_imageUtil => ImageUtil_jm_getInstance_0()
        continue
  end function

  recursive function MirrorImageUtil_jm_getInstance_0() result(jresult)
    class(MirrorImageUtil), pointer :: jresult
        jresult => MirrorImageUtil_jstatic_instance()
        return
  end function

  recursive function MirrorImageUtil_jm_getImage_3(this, j_bufferedImage, j_verticle, j_horizontal) result(jresult)
    class(MirrorImageUtil), target :: this
    class(BufferedImage), target, optional :: j_bufferedImage
    class(BufferedImage), pointer :: j_bufferedImage_jlocal
    logical, value :: j_verticle
    logical, value :: j_horizontal
    class(BufferedImage), pointer :: jresult
    class(BufferedImage), pointer :: j_newBufferedImage
    class(Graphics2D), pointer :: j_g
    class(AffineTransform), pointer :: j_tx
    class(AffineTransformOp), pointer :: j_op
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    j_bufferedImage_jlocal => null()
    if (present(j_bufferedImage)) j_bufferedImage_jlocal => j_bufferedImage
        call this%f_logUtil%jm_putF_3('Starting', this, 'getImage')
        j_newBufferedImage => this%f_imageUtil%jm_create_2(j_bufferedImage_jlocal%jm_getWidth_1(null()), j_bufferedImage_jlocal%jm_getHeight_1(null()))
        j_g => j_newBufferedImage%jm_createGraphics_0()
        if (j_verticle) then
            j_tx => AffineTransform_jm_getScaleInstance_2(1, (-1))
            call j_tx%jm_translate_2(0, (-j_bufferedImage_jlocal%jm_getHeight_1(null())))
            j_op => AffineTransformOp_jnew_2(j_tx, AffineTransformOp_jstatic_TYPE_NEAREST_NEIGHBOR())
            j_bufferedImage_jlocal => j_op%jm_filter_2(j_bufferedImage_jlocal, null())
        end if
        if (j_horizontal) then
            j_tx => AffineTransform_jm_getScaleInstance_2((-1), 1)
            call j_tx%jm_translate_2((-j_bufferedImage_jlocal%jm_getWidth_1(null())), 0)
            j_op => AffineTransformOp_jnew_2(j_tx, AffineTransformOp_jstatic_TYPE_NEAREST_NEIGHBOR())
            j_bufferedImage_jlocal => j_op%jm_filter_2(j_bufferedImage_jlocal, null())
        end if
        call j_g%jm_drawImage_6(j_bufferedImage_jlocal, 0, 0, j_bufferedImage_jlocal%jm_getWidth_1(null()), j_bufferedImage_jlocal%jm_getHeight_1(null()), null())
        call j_g%jm_dispose_0()
        jresult => j_newBufferedImage
        return
  end function

  recursive function MirrorImageUtil_jm_getImages_3(this, j_bufferedImage, j_verticle, j_horizontal) result(jresult)
    class(MirrorImageUtil), target :: this
    class(BufferedImage), target, optional :: j_bufferedImage
    logical, value :: j_verticle
    logical, value :: j_horizontal
    type(JRef), allocatable :: jresult(:)
    integer(4) :: j_width
    integer(4) :: j_height
    integer(4) :: j_cellHeight
    integer(4) :: j_cellWidth
    integer(4) :: j_numberOfFramesPerOrientation
    integer(4) :: j_numberOfFrames
    type(JRef), allocatable :: j_bufferedImageArray(:)
    integer(4) :: j_y
    integer(4) :: j_x
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_width = j_bufferedImage%jm_getWidth_0()
        j_height = j_bufferedImage%jm_getHeight_0()
        j_cellHeight = j_height
        j_cellWidth = j_height
        j_numberOfFramesPerOrientation = (j_width / j_cellWidth)
        j_numberOfFrames = j_numberOfFramesPerOrientation
        if (j_verticle) then
            j_numberOfFrames = (j_numberOfFrames * 2)
        end if
        if (j_horizontal) then
            j_numberOfFrames = (j_numberOfFrames * 2)
        end if
        call this%f_logUtil%jm_putF_3(((('numberOfFramesPerOrientation: ' // JR_intString(j_numberOfFramesPerOrientation)) // ' numberOfFrames: ') // JR_intString(j_numberOfFrames)), this, 'getImages')
        j_bufferedImageArray = JR_newRefArray(j_numberOfFrames)
        j_y = 0
        j_index = 0
        do while ((j_index < j_numberOfFramesPerOrientation))
            j_x = (j_index * j_cellWidth)
            j_bufferedImageArray((j_index) + 1)%v => j_bufferedImage%jm_getSubimage_4(j_x, j_y, j_cellWidth, j_cellHeight)
            j_index = j_index + 1
        end do
        j_index = 0
        do while ((j_index < j_numberOfFramesPerOrientation))
            j_bufferedImageArray(((j_index + j_numberOfFramesPerOrientation)) + 1)%v => this%jm_getImage_3(BufferedImage_jcast(j_bufferedImageArray((j_index) + 1)%v), j_verticle, j_horizontal)
            j_index = j_index + 1
        end do
        jresult = j_bufferedImageArray
        return
  end function
end module MirrorImageUtil_m

