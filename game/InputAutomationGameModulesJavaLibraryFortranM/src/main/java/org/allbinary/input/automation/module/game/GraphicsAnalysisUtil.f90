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
! package org.allbinary.input.automation.module.game
module GraphicsAnalysisUtil_m
  use JR_m
  use BufferedImage_m
  use ColorCacheFactory_m
  use ColorCacheable_m
  use AutomaticCacheInterface_m
  use Integer_m
  use Color_m
  implicit none

  type, extends(JObject) :: GraphicsAnalysisUtil
  end type

  integer(4), save :: GraphicsAnalysisUtil_jcell_MAX
  logical, save :: GraphicsAnalysisUtil_jset_MAX = .false.

contains

  function GraphicsAnalysisUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GraphicsAnalysisUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GraphicsAnalysisUtil)
      jresult => object
    end select
  end function

  function GraphicsAnalysisUtil_jstatic_MAX() result(jresult)
    integer(4) :: jresult
    if (.not. GraphicsAnalysisUtil_jset_MAX) then
      GraphicsAnalysisUtil_jset_MAX = .true.
      GraphicsAnalysisUtil_jcell_MAX = 122
    end if
    jresult = GraphicsAnalysisUtil_jcell_MAX
  end function

  subroutine GraphicsAnalysisUtil_jsetstatic_MAX(jvalue)
    integer(4), value :: jvalue
    GraphicsAnalysisUtil_jset_MAX = .true.
    GraphicsAnalysisUtil_jcell_MAX = jvalue
  end subroutine

  recursive function GraphicsAnalysisUtil_jnew_0() result(this)
    class(GraphicsAnalysisUtil), pointer :: this
    allocate(this)
    this%jclass = 'GraphicsAnalysisUtil'
        continue
  end function

  recursive function GraphicsAnalysisUtil_jm_getNominator_4(j_bufferedImage, j_min_x, j_max_x, j_y) result(jresult)
    class(BufferedImage), target, optional :: j_bufferedImage
    integer(4), value :: j_min_x
    integer(4), value :: j_max_x
    integer(4), value :: j_y
    real(8) :: jresult
    integer(4) :: j_colorInteger
    class(AutomaticCacheInterface), pointer :: j_automaticCacheInterface
    class(ColorCacheable), pointer :: j_colorCacheable
    class(Color), pointer :: j_color
    integer(4) :: j_index
    logical :: jsc_N67449
    logical :: jsc_N67453
        j_index = int(j_max_x, 4)
        do while ((j_index > int(j_min_x, 4)))
            j_colorInteger = j_bufferedImage%jm_getRGB_2(j_index, int(j_y, 4))
            j_automaticCacheInterface => ColorCacheFactory_jm_getInstance_0()
            j_colorCacheable => ColorCacheable_jcast(j_automaticCacheInterface%jm_get_1(JR_boxInt(j_colorInteger)))
            j_color => j_colorCacheable%jm_getColor_0()
            jsc_N67453 = (j_color%jm_getRed_0() < GraphicsAnalysisUtil_jstatic_MAX())
            if (jsc_N67453) then
                jsc_N67453 = (j_color%jm_getGreen_0() < GraphicsAnalysisUtil_jstatic_MAX())
            end if
            jsc_N67449 = jsc_N67453
            if (jsc_N67449) then
                jsc_N67449 = (j_color%jm_getBlue_0() < GraphicsAnalysisUtil_jstatic_MAX())
            end if
            if (jsc_N67449) then
                continue
            else
                jresult = real((j_index - int(j_min_x, 4)), 8)
                return
            end if
            j_index = (j_index - 1)
        end do
        jresult = 0.0d0
        return
  end function
end module GraphicsAnalysisUtil_m

