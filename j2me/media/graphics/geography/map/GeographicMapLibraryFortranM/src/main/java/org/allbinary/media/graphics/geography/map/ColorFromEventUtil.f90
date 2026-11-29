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
! package org.allbinary.media.graphics.geography.map
module ColorFromEventUtil_m
  use JR_m
  use AllBinaryGameCanvas_m
  use BasicColor_m
  use BasicColorFactory_m
  use GeographicMapCompositeInterface_m
  use BasicGeographicMap_m
  implicit none

  type, extends(JObject) :: ColorFromEventUtil
    class(BasicColor), pointer :: f_YELLOW => null()
    integer(4) :: f_COLOR_INT = 0
  contains
    procedure :: jm_getForegroundColor_1 => ColorFromEventUtil_jm_getForegroundColor_1
  end type

  class(ColorFromEventUtil), pointer, save :: ColorFromEventUtil_jcell_instance => null()
  logical, save :: ColorFromEventUtil_jset_instance = .false.

contains

  function ColorFromEventUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ColorFromEventUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ColorFromEventUtil)
      jresult => object
    end select
  end function

  function ColorFromEventUtil_jstatic_instance() result(jresult)
    class(ColorFromEventUtil), pointer :: jresult
    if (.not. ColorFromEventUtil_jset_instance) then
      ColorFromEventUtil_jset_instance = .true.
      ColorFromEventUtil_jcell_instance => ColorFromEventUtil_jnew_0()
    end if
    jresult => ColorFromEventUtil_jcell_instance
  end function

  subroutine ColorFromEventUtil_jsetstatic_instance(jvalue)
    class(ColorFromEventUtil), target, optional :: jvalue
    ColorFromEventUtil_jset_instance = .true.
    if (present(jvalue)) then
      ColorFromEventUtil_jcell_instance => jvalue
    else
      ColorFromEventUtil_jcell_instance => null()
    end if
  end subroutine

  function ColorFromEventUtil_jnew_0() result(this)
    class(ColorFromEventUtil), pointer :: this
    class(BasicColorFactory), pointer :: jtemp1
    allocate(this)
    this%jclass = 'ColorFromEventUtil'
    jtemp1 => BasicColorFactory_jm_getInstance_0()
    this%f_YELLOW => jtemp1%f_YELLOW
    this%f_COLOR_INT = this%f_YELLOW%jm_intValue_0()
  end function

  recursive function ColorFromEventUtil_jm_getInstance_0() result(jresult)
    class(ColorFromEventUtil), pointer :: jresult
        jresult => ColorFromEventUtil_jstatic_instance()
        return
  end function

  recursive function ColorFromEventUtil_jm_getForegroundColor_1(this, j_gameCanvasInterface) result(jresult)
    class(ColorFromEventUtil), target :: this
    class(AllBinaryGameCanvas), target, optional :: j_gameCanvasInterface
    class(BasicColor), pointer :: jresult
    class(BasicColor), pointer :: j_color
    class(GeographicMapCompositeInterface), pointer :: j_geographicMapCompositeInterface
    class(BasicGeographicMap), pointer :: j_geographicMapInterface
    class(BasicColor), pointer :: j_foregroundBasicColor
        j_color => this%f_YELLOW
        j_geographicMapCompositeInterface => GeographicMapCompositeInterface_jcast(j_gameCanvasInterface%jm_getLayerManager_0())
        associate (jstaticref1 => j_geographicMapCompositeInterface%jm_getGeographicMapInterface_0())
        j_geographicMapInterface => jstaticref1((0) + 1)
        end associate
        if (associated(j_geographicMapInterface)) then
            j_foregroundBasicColor => j_geographicMapInterface%jm_getForegroundBasicColor_0()
            j_color => j_foregroundBasicColor
        end if
        jresult => j_color
        return
  end function
end module ColorFromEventUtil_m

