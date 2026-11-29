! 
! AllBinary Open License Version 1 
! Copyright (c) 2006 AllBinary 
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
! package org.allbinary.game.layer
module TileLayerItem_m
  use JR_m
  use Graphics_m
  use Screen_m
  use ABCustomItem_m
  use ABCustomItemInterface_m
  use BasicColor_m
  use AllBinaryTiledLayer_m
  implicit none

  type, extends(ABCustomItem) :: TileLayerItem
    class(AllBinaryTiledLayer), pointer :: f_tiledLayer => null()
  contains
    procedure :: jm_setOwner_1 => TileLayerItem_jm_setOwner_1
    procedure :: jm_getMinimumWidth_0 => TileLayerItem_jm_getMinimumWidth_0
    procedure :: jm_getMinimumHeight_0 => TileLayerItem_jm_getMinimumHeight_0
    procedure :: jm_getMinContentHeight_0 => TileLayerItem_jm_getMinContentHeight_0
    procedure :: jm_getMinContentWidth_0 => TileLayerItem_jm_getMinContentWidth_0
    procedure :: jm_getPrefContentHeight_1 => TileLayerItem_jm_getPrefContentHeight_1
    procedure :: jm_getPrefContentWidth_1 => TileLayerItem_jm_getPrefContentWidth_1
    procedure :: jm_paintXY_3 => TileLayerItem_jm_paintXY_3
    procedure :: jm_paintUnselected_3 => TileLayerItem_jm_paintUnselected_3
    procedure :: jm_getLabel_0 => TileLayerItem_jm_getLabel_0
  end type

  ! TileLayerItem used as a ABCustomItemInterface
  type, extends(ABCustomItemInterface) :: TileLayerItem_jas_ABCustomItemInterface
    class(TileLayerItem), pointer :: jtarget => null()
  contains
    procedure :: jm_getMinimumWidth_0 => TileLayerItem_jas_ABCustomItemInterface_jm_getMinimumWidth_0
    procedure :: jm_getMinimumHeight_0 => TileLayerItem_jas_ABCustomItemInterface_jm_getMinimumHeight_0
    procedure :: jm_paintXY_3 => TileLayerItem_jas_ABCustomItemInterface_jm_paintXY_3
    procedure :: jm_paintUnselected_3 => TileLayerItem_jas_ABCustomItemInterface_jm_paintUnselected_3
    procedure :: jm_getLabel_0 => TileLayerItem_jas_ABCustomItemInterface_jm_getLabel_0
  end type


contains

  function TileLayerItem_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TileLayerItem), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TileLayerItem)
      jresult => object
    class is (TileLayerItem_jas_ABCustomItemInterface)
      jresult => object%jtarget
    end select
  end function

  function TileLayerItem_jas_ABCustomItemInterface_jnew(object) result(jresult)
    class(TileLayerItem), target :: object
    class(TileLayerItem_jas_ABCustomItemInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'TileLayerItem'
    jresult%jtarget => object
  end function

  recursive function TileLayerItem_jas_ABCustomItemInterface_jm_getMinimumWidth_0(this) result(jresult)
    class(TileLayerItem_jas_ABCustomItemInterface), target :: this
    integer(4) :: jresult
    jresult = this%jtarget%jm_getMinimumWidth_0()
  end function

  recursive function TileLayerItem_jas_ABCustomItemInterface_jm_getMinimumHeight_0(this) result(jresult)
    class(TileLayerItem_jas_ABCustomItemInterface), target :: this
    integer(4) :: jresult
    jresult = this%jtarget%jm_getMinimumHeight_0()
  end function

  recursive subroutine TileLayerItem_jas_ABCustomItemInterface_jm_paintXY_3(this, j_graphics, j_x, j_y)
    class(TileLayerItem_jas_ABCustomItemInterface), target :: this
    class(Graphics), target, optional :: j_graphics
    integer(4), value :: j_x
    integer(4), value :: j_y
    call this%jtarget%jm_paintXY_3(j_graphics, j_x, j_y)
  end subroutine

  recursive subroutine TileLayerItem_jas_ABCustomItemInterface_jm_paintUnselected_3(this, j_graphics, j_x, j_y)
    class(TileLayerItem_jas_ABCustomItemInterface), target :: this
    class(Graphics), target, optional :: j_graphics
    integer(4), value :: j_x
    integer(4), value :: j_y
    call this%jtarget%jm_paintUnselected_3(j_graphics, j_x, j_y)
  end subroutine

  recursive function TileLayerItem_jas_ABCustomItemInterface_jm_getLabel_0(this) result(jresult)
    class(TileLayerItem_jas_ABCustomItemInterface), target :: this
    character(len=:), allocatable :: jresult
    jresult = this%jtarget%jm_getLabel_0()
  end function

  recursive function TileLayerItem_jnew_6(j_label, j_tiledLayer, j_layout, j_altText, j_backgroundBasicColor, j_foregroundBasicColor) result(this)
    character(len=*), intent(in) :: j_label
    class(AllBinaryTiledLayer), target, optional :: j_tiledLayer
    integer(4), value :: j_layout
    character(len=*), intent(in) :: j_altText
    class(BasicColor), target, optional :: j_backgroundBasicColor
    class(BasicColor), target, optional :: j_foregroundBasicColor
    class(TileLayerItem), pointer :: this
    allocate(this)
    this%jclass = 'TileLayerItem'
    
        continue ! super()
        this%f_tiledLayer => j_tiledLayer
  end function

  recursive subroutine TileLayerItem_jm_setOwner_1(this, j_owner)
    class(TileLayerItem), target :: this
    class(Screen), target, optional :: j_owner
    continue
  end subroutine

  recursive function TileLayerItem_jm_getMinimumWidth_0(this) result(jresult)
    class(TileLayerItem), target :: this
    integer(4) :: jresult
        jresult = this%f_tiledLayer%jm_getWidth_0()
        return
  end function

  recursive function TileLayerItem_jm_getMinimumHeight_0(this) result(jresult)
    class(TileLayerItem), target :: this
    integer(4) :: jresult
        jresult = this%f_tiledLayer%jm_getHeight_0()
        return
  end function

  recursive function TileLayerItem_jm_getMinContentHeight_0(this) result(jresult)
    class(TileLayerItem), target :: this
    integer(4) :: jresult
        jresult = this%f_tiledLayer%jm_getHeight_0()
        return
  end function

  recursive function TileLayerItem_jm_getMinContentWidth_0(this) result(jresult)
    class(TileLayerItem), target :: this
    integer(4) :: jresult
        jresult = this%f_tiledLayer%jm_getWidth_0()
        return
  end function

  recursive function TileLayerItem_jm_getPrefContentHeight_1(this, j_width) result(jresult)
    class(TileLayerItem), target :: this
    integer(4), value :: j_width
    integer(4) :: jresult
        jresult = this%f_tiledLayer%jm_getHeight_0()
        return
  end function

  recursive function TileLayerItem_jm_getPrefContentWidth_1(this, j_height) result(jresult)
    class(TileLayerItem), target :: this
    integer(4), value :: j_height
    integer(4) :: jresult
        jresult = this%f_tiledLayer%jm_getWidth_0()
        return
  end function

  recursive subroutine TileLayerItem_jm_paintXY_3(this, j_graphics, j_x, j_y)
    class(TileLayerItem), target :: this
    class(Graphics), target, optional :: j_graphics
    integer(4), value :: j_x
    integer(4), value :: j_y
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_tiledLayer%jm_setPosition_3(j_x, j_y, this%f_tiledLayer%jm_getZP_0())
        call this%f_tiledLayer%jm_paint_1(j_graphics)
  end subroutine

  recursive subroutine TileLayerItem_jm_paintUnselected_3(this, j_graphics, j_x, j_y)
    class(TileLayerItem), target :: this
    class(Graphics), target, optional :: j_graphics
    integer(4), value :: j_x
    integer(4), value :: j_y
    continue
  end subroutine

  recursive function TileLayerItem_jm_getLabel_0(this) result(jresult)
    class(TileLayerItem), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%ABCustomItem%jm_getLabel_0()
        return
  end function
end module TileLayerItem_m

