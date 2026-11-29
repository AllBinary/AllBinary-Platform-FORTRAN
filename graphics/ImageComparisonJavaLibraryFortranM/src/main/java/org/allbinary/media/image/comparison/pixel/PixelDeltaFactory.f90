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
! package org.allbinary.media.image.comparison.pixel
module PixelDeltaFactory_m
  use JR_m
  use GPoint_m
  use PointFactory_m
  use LogUtil_m
  use AutomaticCacheInterface_m
  use CacheInterfaceFactory_m
  use CachePolicyFactory_m
  use CacheTypeFactory_m
  use ColorDelta_m
  use ColorDeltaFactory_m
  use CommonStrings_m
  use PixelDelta_m
  implicit none

  type, extends(JObject) :: PixelDeltaFactory
    class(LogUtil), pointer :: f_logUtil => null()
  end type

  class(AutomaticCacheInterface), pointer, save :: PixelDeltaFactory_jcell_cacheInterface => null()
  logical, save :: PixelDeltaFactory_jset_cacheInterface = .false.

contains

  function PixelDeltaFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PixelDeltaFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PixelDeltaFactory)
      jresult => object
    end select
  end function

  function PixelDeltaFactory_jstatic_cacheInterface() result(jresult)
    class(AutomaticCacheInterface), pointer :: jresult
    if (.not. PixelDeltaFactory_jset_cacheInterface) then
      PixelDeltaFactory_jset_cacheInterface = .true.
      PixelDeltaFactory_jcell_cacheInterface => null()
    end if
    jresult => PixelDeltaFactory_jcell_cacheInterface
  end function

  subroutine PixelDeltaFactory_jsetstatic_cacheInterface(jvalue)
    class(AutomaticCacheInterface), target, optional :: jvalue
    PixelDeltaFactory_jset_cacheInterface = .true.
    if (present(jvalue)) then
      PixelDeltaFactory_jcell_cacheInterface => jvalue
    else
      PixelDeltaFactory_jcell_cacheInterface => null()
    end if
  end subroutine

  recursive function PixelDeltaFactory_jnew_0() result(this)
    class(PixelDeltaFactory), pointer :: this
    allocate(this)
    this%jclass = 'PixelDeltaFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function PixelDeltaFactory_jm_getInstance_4(j_x, j_y, j_rgb1, j_rgb2) result(jresult)
    integer(4), value :: j_x
    integer(4), value :: j_y
    integer(4), value :: j_rgb1
    integer(4), value :: j_rgb2
    class(PixelDelta), pointer :: jresult
    class(GPoint), pointer :: j_point
    class(ColorDelta), pointer :: j_colorDelta
    class(PixelDelta), pointer :: j_pixelDelta
    class(PointFactory), pointer :: jtemp3
        jtemp3 => PointFactory_jm_getInstance_0()
        j_point => jtemp3%jm_createXY_2(j_x, j_y)
        j_colorDelta => ColorDeltaFactory_jm_getInstance_2(j_rgb1, j_rgb2)
        associate (jstaticref1 => PixelDeltaFactory_jstatic_cacheInterface())
        j_pixelDelta => PixelDelta_jcast(jstaticref1%jm_get_1(PixelDelta_jm_getKey_2(j_point, j_colorDelta)))
        end associate
        if ((.not. associated(j_pixelDelta))) then
            j_pixelDelta => PixelDelta_jnew_2(j_point, j_colorDelta)
        end if
        jresult => j_pixelDelta
        return
  end function
end module PixelDeltaFactory_m

