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
module ImageUnifierUtil_m
  use JR_m
  use BufferedImage_m
  use LogUtil_m
  use CommonLabels_m
  use ImageUtil_m
  use GraphicsEnvironment_m
  use GraphicsDevice_m
  use GraphicsConfiguration_m
  use Graphics2D_m
  use ImageUnifierProperties_m
  use Integer_m
  use ImageUnifierCell_m
  implicit none

  type, extends(JObject) :: ImageUnifierUtil
    class(LogUtil), pointer :: f_logUtil => null()
    class(ImageUtil), pointer :: f_imageUtil => null()
  contains
    procedure :: jm_getDefaultConfiguration_0 => ImageUnifierUtil_jm_getDefaultConfiguration_0
    procedure :: jm_getImage_2 => ImageUnifierUtil_jm_getImage_2
  end type

  class(ImageUnifierUtil), pointer, save :: ImageUnifierUtil_jcell_instance => null()
  logical, save :: ImageUnifierUtil_jset_instance = .false.

contains

  function ImageUnifierUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImageUnifierUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImageUnifierUtil)
      jresult => object
    end select
  end function

  function ImageUnifierUtil_jstatic_instance() result(jresult)
    class(ImageUnifierUtil), pointer :: jresult
    if (.not. ImageUnifierUtil_jset_instance) then
      ImageUnifierUtil_jset_instance = .true.
      ImageUnifierUtil_jcell_instance => ImageUnifierUtil_jnew_0()
    end if
    jresult => ImageUnifierUtil_jcell_instance
  end function

  subroutine ImageUnifierUtil_jsetstatic_instance(jvalue)
    class(ImageUnifierUtil), target, optional :: jvalue
    ImageUnifierUtil_jset_instance = .true.
    if (present(jvalue)) then
      ImageUnifierUtil_jcell_instance => jvalue
    else
      ImageUnifierUtil_jcell_instance => null()
    end if
  end subroutine

  recursive function ImageUnifierUtil_jnew_0() result(this)
    class(ImageUnifierUtil), pointer :: this
    allocate(this)
    this%jclass = 'ImageUnifierUtil'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_imageUtil => ImageUtil_jm_getInstance_0()
        continue
  end function

  recursive function ImageUnifierUtil_jm_getInstance_0() result(jresult)
    class(ImageUnifierUtil), pointer :: jresult
        jresult => ImageUnifierUtil_jstatic_instance()
        return
  end function

  recursive function ImageUnifierUtil_jm_getDefaultConfiguration_0(this) result(jresult)
    class(ImageUnifierUtil), target :: this
    class(GraphicsConfiguration), pointer :: jresult
    class(GraphicsEnvironment), pointer :: j_ge
    class(GraphicsDevice), pointer :: j_gd
        j_ge => GraphicsEnvironment_jm_getLocalGraphicsEnvironment_0()
        j_gd => j_ge%jm_getDefaultScreenDevice_0()
        jresult => j_gd%jm_getDefaultConfiguration_0()
        return
  end function

  recursive function ImageUnifierUtil_jm_getImage_2(this, j_bufferedImageArray, j_imageUnifierProperties) result(jresult)
    class(ImageUnifierUtil), target :: this
    type(JRef) :: j_bufferedImageArray(:)
    class(ImageUnifierProperties), target, optional :: j_imageUnifierProperties
    class(BufferedImage), pointer :: jresult
    class(BufferedImage), pointer :: j_newBufferedImage
    class(CommonLabels), pointer :: j_commonLabels
    class(Graphics2D), pointer :: j_g
    integer(4) :: j_columnIndex
    integer(4) :: j_rowIndex
    integer(4) :: j_x
    integer(4) :: j_y
    integer(4) :: j_totalColumnsMinusOne
    integer(4) :: j_index
    integer(4) :: jtemp1
    class(ImageUnifierCell), pointer :: jtemp2
    integer(4) :: jtemp3
    integer(4) :: jtemp4
    class(ImageUnifierCell), pointer :: jtemp5
    integer(4) :: jtemp6
    class(ImageUnifierCell), pointer :: jtemp7
    integer(4) :: jtemp8
    class(ImageUnifierCell), pointer :: jtemp9
    integer(4) :: jtemp10
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_newBufferedImage => this%f_imageUtil%jm_create_2(j_imageUnifierProperties%jm_getWidth_0(), j_imageUnifierProperties%jm_getHeight_0())
        j_commonLabels => CommonLabels_jm_getInstance_0()
        call this%f_logUtil%jm_putF_3((((('Setting Image - ' // j_commonLabels%f_WIDTH_LABEL) // j_newBufferedImage%jm_getWidth_0()) // j_commonLabels%f_HEIGHT_LABEL) // j_newBufferedImage%jm_getHeight_0()), this, 'getImage')
        j_g => j_newBufferedImage%jm_createGraphics_0()
        j_columnIndex = 0
        j_rowIndex = 0
        j_index = 0
        do while ((j_index < size(j_bufferedImageArray, 1)))
            jtemp2 => j_imageUnifierProperties%jm_getImageUnifierCell_0()
            jtemp1 = jtemp2%jm_getWidth_0()
            jtemp3 = j_columnIndex
            j_columnIndex = j_columnIndex + 1
            j_x = (jtemp1%jm_intValue_0() * jtemp3)
            jtemp5 => j_imageUnifierProperties%jm_getImageUnifierCell_0()
            jtemp4 = jtemp5%jm_getHeight_0()
            j_y = (jtemp4%jm_intValue_0() * j_rowIndex)
            call this%f_logUtil%jm_putF_3(((((('Adding Image: ' // JR_intString(j_index)) // ' x: ') // JR_intString(j_x)) // ' y: ') // JR_intString(j_y)), this, 'getImage')
            jtemp7 => j_imageUnifierProperties%jm_getImageUnifierCell_0()
            jtemp9 => j_imageUnifierProperties%jm_getImageUnifierCell_0()
            jtemp6 = jtemp7%jm_getWidth_0()
            jtemp8 = jtemp9%jm_getHeight_0()
            call j_g%jm_drawImage_6(BufferedImage_jcast(j_bufferedImageArray((j_index) + 1)%v), j_x, j_y, jtemp6%jm_intValue_0(), jtemp8%jm_intValue_0(), null())
            jtemp10 = j_imageUnifierProperties%jm_getColumns_0()
            j_totalColumnsMinusOne = ((int(jtemp10, 4) - 1))
            if ((j_columnIndex > j_totalColumnsMinusOne)) then
                j_rowIndex = j_rowIndex + 1
                j_columnIndex = 0
            end if
            j_index = j_index + 1
        end do
        call j_g%jm_dispose_0()
        jresult => j_newBufferedImage
        return
  end function
end module ImageUnifierUtil_m

