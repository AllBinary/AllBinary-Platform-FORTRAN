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
! package org.allbinary.game.layer.geographic.map
module ImageMiniMapLayer_m
  use JR_m
  use Graphics_m
  use Image_m
  use NullImage_m
  use Anchor_m
  use PaintableToImageUtil_m
  use BasicGeographicMap_m
  use ViewPositionBase_m
  use MiniMapLayer_m
  implicit none

  type, extends(MiniMapLayer) :: ImageMiniMapLayer
    integer(4) :: f_anchor = 0
  contains
    procedure :: jm_init_0 => ImageMiniMapLayer_jm_init_0
    procedure :: jm_paint_1 => ImageMiniMapLayer_jm_paint_1
  end type


contains

  function ImageMiniMapLayer_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImageMiniMapLayer), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImageMiniMapLayer)
      jresult => object
    end select
  end function

  recursive function ImageMiniMapLayer_jnew_2(j_geographicMapInterface, j_viewPosition) result(this)
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
    class(ViewPositionBase), target, optional :: j_viewPosition
    class(ImageMiniMapLayer), pointer :: this
    allocate(this)
    this%jclass = 'ImageMiniMapLayer'
    this%f_image => NullImage_jstatic_NULL_IMAGE()
    this%f_anchor = Anchor_jstatic_TOP_LEFT()
        continue ! super()
  end function

  recursive subroutine ImageMiniMapLayer_jm_init_0(this)
    class(ImageMiniMapLayer), target :: this
    integer(4) :: j_aWidth
    integer(4) :: j_aHeight
        j_aWidth = this%f_allBinaryTiledLayer%jm_getWidth_0()
        j_aHeight = this%f_allBinaryTiledLayer%jm_getHeight_0()
        this%f_image => PaintableToImageUtil_jm_getImage_3(this%f_allBinaryTiledLayer, j_aWidth, j_aHeight)
  end subroutine

  recursive subroutine ImageMiniMapLayer_jm_paint_1(this, j_graphics)
    class(ImageMiniMapLayer), target :: this
    class(Graphics), target, optional :: j_graphics
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call j_graphics%jm_drawImage_4(this%f_image, this%f_x, this%f_y, this%f_anchor)
        call this%jm_paintDots_1(j_graphics)
  end subroutine
end module ImageMiniMapLayer_m

