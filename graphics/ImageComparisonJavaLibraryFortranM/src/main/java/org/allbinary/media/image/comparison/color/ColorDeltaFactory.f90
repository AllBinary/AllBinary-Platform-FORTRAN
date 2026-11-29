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
! package org.allbinary.media.image.comparison.color
module ColorDeltaFactory_m
  use JR_m
  use LogUtil_m
  use AutomaticCacheInterface_m
  use CacheInterfaceFactory_m
  use CachePolicyFactory_m
  use CacheTypeFactory_m
  use CommonStrings_m
  use ColorDelta_m
  implicit none

  type, extends(JObject) :: ColorDeltaFactory
    class(LogUtil), pointer :: f_logUtil => null()
  end type

  class(AutomaticCacheInterface), pointer, save :: ColorDeltaFactory_jcell_cacheInterface => null()
  logical, save :: ColorDeltaFactory_jset_cacheInterface = .false.

contains

  function ColorDeltaFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ColorDeltaFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ColorDeltaFactory)
      jresult => object
    end select
  end function

  function ColorDeltaFactory_jstatic_cacheInterface() result(jresult)
    class(AutomaticCacheInterface), pointer :: jresult
    if (.not. ColorDeltaFactory_jset_cacheInterface) then
      ColorDeltaFactory_jset_cacheInterface = .true.
      ColorDeltaFactory_jcell_cacheInterface => null()
    end if
    jresult => ColorDeltaFactory_jcell_cacheInterface
  end function

  subroutine ColorDeltaFactory_jsetstatic_cacheInterface(jvalue)
    class(AutomaticCacheInterface), target, optional :: jvalue
    ColorDeltaFactory_jset_cacheInterface = .true.
    if (present(jvalue)) then
      ColorDeltaFactory_jcell_cacheInterface => jvalue
    else
      ColorDeltaFactory_jcell_cacheInterface => null()
    end if
  end subroutine

  recursive function ColorDeltaFactory_jnew_0() result(this)
    class(ColorDeltaFactory), pointer :: this
    allocate(this)
    this%jclass = 'ColorDeltaFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function ColorDeltaFactory_jm_getInstance_2(j_rgb1, j_rgb2) result(jresult)
    integer(4), value :: j_rgb1
    integer(4), value :: j_rgb2
    class(ColorDelta), pointer :: jresult
    class(ColorDelta), pointer :: j_colorDelta
        associate (jstaticref1 => ColorDeltaFactory_jstatic_cacheInterface())
        j_colorDelta => ColorDelta_jcast(jstaticref1%jm_get_1(ColorDelta_jm_getKey_2(j_rgb1, j_rgb2)))
        end associate
        if ((.not. associated(j_colorDelta))) then
            j_colorDelta => ColorDelta_jnew_2(j_rgb1, j_rgb2)
        end if
        jresult => j_colorDelta
        return
  end function
end module ColorDeltaFactory_m

