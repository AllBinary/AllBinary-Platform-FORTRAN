! 
! AllBinary Open License Version 1 
! Copyright (c) 2003 AllBinary 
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
module RTSLayerHudPaintable_m
  use JR_m
  use Font_m
  use Graphics_m
  use StringUtil_m
  use AndroidUtil_m
  use CollidableDestroyableDamageableLayer_m
  use BasicWeaponPart_m
  use UpdateMyFontInterface_m
  use SelectionHudPaintable_m
  use RTSLayer_m
  use WeaponProperties_m
  implicit none

  type, extends(SelectionHudPaintable) :: RTSLayerHudPaintable
    type(JString), allocatable :: f_weaponProperties(:)
    class(CollidableDestroyableDamageableLayer), pointer :: f_rtsLayer => null()
    integer(4) :: f_costY = 0
    integer(4) :: f_costY1 = 0
    integer(4) :: f_fontHeight = 0
  contains
    procedure :: jm_updateMeasurement_1 => RTSLayerHudPaintable_jm_updateMeasurement_1
    procedure :: jm_updateSelectionInfo_0 => RTSLayerHudPaintable_jm_updateSelectionInfo_0
    procedure :: jm_paint_1 => RTSLayerHudPaintable_jm_paint_1
    procedure :: jm_setRtsLayer_1 => RTSLayerHudPaintable_jm_setRtsLayer_1
    procedure :: jm_getRtsLayer_0 => RTSLayerHudPaintable_jm_getRtsLayer_0
  end type

  ! RTSLayerHudPaintable used as a UpdateMyFontInterface
  type, extends(UpdateMyFontInterface) :: RTSLayerHudPaintable_jas_UpdateMyFontInterface
    class(RTSLayerHudPaintable), pointer :: jtarget => null()
  contains
    procedure :: jm_updateMeasurement_1 => RTSLayerHudPaintable_jas_UpdateMyFontInterface_jm_upda_85769214
  end type

  class(RTSLayerHudPaintable), pointer, save :: RTSLayerHudPaintable_jcell_instance => null()
  logical, save :: RTSLayerHudPaintable_jset_instance = .false.

contains

  function RTSLayerHudPaintable_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RTSLayerHudPaintable), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RTSLayerHudPaintable)
      jresult => object
    class is (RTSLayerHudPaintable_jas_UpdateMyFontInterface)
      jresult => object%jtarget
    end select
  end function

  function RTSLayerHudPaintable_jas_UpdateMyFontInterface_jnew(object) result(jresult)
    class(RTSLayerHudPaintable), target :: object
    class(RTSLayerHudPaintable_jas_UpdateMyFontInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'RTSLayerHudPaintable'
    jresult%jtarget => object
  end function

  recursive subroutine RTSLayerHudPaintable_jas_UpdateMyFontInterface_jm_upda_85769214(this, j_graphics)
    class(RTSLayerHudPaintable_jas_UpdateMyFontInterface), target :: this
    class(Graphics), target, optional :: j_graphics
    call this%jtarget%jm_updateMeasurement_1(j_graphics)
  end subroutine

  function RTSLayerHudPaintable_jstatic_instance() result(jresult)
    class(RTSLayerHudPaintable), pointer :: jresult
    if (.not. RTSLayerHudPaintable_jset_instance) then
      RTSLayerHudPaintable_jset_instance = .true.
      RTSLayerHudPaintable_jcell_instance => RTSLayerHudPaintable_jnew_0()
    end if
    jresult => RTSLayerHudPaintable_jcell_instance
  end function

  subroutine RTSLayerHudPaintable_jsetstatic_instance(jvalue)
    class(RTSLayerHudPaintable), target, optional :: jvalue
    RTSLayerHudPaintable_jset_instance = .true.
    if (present(jvalue)) then
      RTSLayerHudPaintable_jcell_instance => jvalue
    else
      RTSLayerHudPaintable_jcell_instance => null()
    end if
  end subroutine

  recursive function RTSLayerHudPaintable_jnew_0() result(this)
    class(RTSLayerHudPaintable), pointer :: this
    class(StringUtil), pointer :: jtemp1
    allocate(this)
    this%jclass = 'RTSLayerHudPaintable'
    jtemp1 => StringUtil_jm_getInstance_0()
    this%f_weaponProperties = jtemp1%jm_getArrayInstance_0()
    this%f_rtsLayer => CollidableDestroyableDamageableLayer_jm_getNullInstance_0()
    
    
    
        continue
  end function

  recursive function RTSLayerHudPaintable_jm_getInstance_0() result(jresult)
    class(RTSLayerHudPaintable), pointer :: jresult
        jresult => RTSLayerHudPaintable_jstatic_instance()
        return
  end function

  recursive subroutine RTSLayerHudPaintable_jm_updateMeasurement_1(this, j_graphics)
    class(RTSLayerHudPaintable), target :: this
    class(Graphics), target, optional :: j_graphics
    class(Font), pointer :: j_font
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%SelectionHudPaintable%jm_updateMeasurement_1(j_graphics)
        j_font => j_graphics%jm_getFont_0()
        this%f_fontHeight = j_font%jm_getHeight_0()
        this%f_costY1 = ((this%f_y + ((((size(this%f_weaponProperties, 1) + 1)) * this%f_fontHeight))))
        if ((.not. AndroidUtil_jm_isAndroid_0())) then
            this%f_costY = this%f_costY1
        else
            this%f_costY = ((this%f_y + ((((size(this%f_weaponProperties, 1) + 2)) * this%f_fontHeight))))
        end if
  end subroutine

  recursive subroutine RTSLayerHudPaintable_jm_updateSelectionInfo_0(this)
    class(RTSLayerHudPaintable), target :: this
    class(BasicWeaponPart), pointer :: j_partInterface
    class(CollidableDestroyableDamageableLayer), pointer :: jtemp2
    class(CollidableDestroyableDamageableLayer), pointer :: jtemp3
    class(WeaponProperties), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp2 => this%jm_getRtsLayer_0()
        call this%jm_setName_1(jtemp2%jm_getName_0())
        jtemp3 => this%jm_getRtsLayer_0()
        associate (jstaticref1 => jtemp3%jm_getPartInterfaceArray_0())
        j_partInterface => BasicWeaponPart_jcast(jstaticref1((0) + 1))
        end associate
        jtemp4 => j_partInterface%jm_getWeaponProperties_0()
        this%f_weaponProperties = jtemp4%jm_toStringArray_0()
        this%f_myFontProcessor => this%f_updateMyFontProcessor
  end subroutine

  recursive subroutine RTSLayerHudPaintable_jm_paint_1(this, j_graphics)
    class(RTSLayerHudPaintable), target :: this
    class(Graphics), target, optional :: j_graphics
    integer(4) :: j_size
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%SelectionHudPaintable%jm_paint_1(j_graphics)
        j_size = size(this%f_weaponProperties, 1)
        j_index = 0
        do while ((j_index < j_size))
            call j_graphics%jm_drawString_4(this%f_weaponProperties((j_index) + 1)%v, this%f_textX, (this%f_y + ((((j_index + 1)) * this%f_fontHeight))), 0)
            j_index = j_index + 1
        end do
  end subroutine

  recursive subroutine RTSLayerHudPaintable_jm_setRtsLayer_1(this, j_rtsLayer)
    class(RTSLayerHudPaintable), target :: this
    class(RTSLayer), target, optional :: j_rtsLayer
        this%f_rtsLayer => j_rtsLayer
  end subroutine

  recursive function RTSLayerHudPaintable_jm_getRtsLayer_0(this) result(jresult)
    class(RTSLayerHudPaintable), target :: this
    class(CollidableDestroyableDamageableLayer), pointer :: jresult
        jresult => this%f_rtsLayer
        return
  end function
end module RTSLayerHudPaintable_m

function RTSLayerHudPaintable_jnew_0_jext() result(this)
  use RTSLayerHudPaintable_m, only: JObject, RTSLayerHudPaintable_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => RTSLayerHudPaintable_jnew_0()
end function

