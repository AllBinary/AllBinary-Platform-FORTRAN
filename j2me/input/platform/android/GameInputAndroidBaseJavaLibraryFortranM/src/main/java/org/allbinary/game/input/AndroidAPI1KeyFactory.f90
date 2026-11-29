! Generated Code Do Not Modify
! package org.allbinary.game.input
module AndroidAPI1KeyFactory_m
  use JR_m
  use NullUtil_m
  use AndroidKeyFactory_m
  implicit none

  type, extends(AndroidKeyFactory) :: AndroidAPI1KeyFactory
  end type

  class(JObject), pointer, save :: AndroidAPI1KeyFactory_jcell_instance => null()
  logical, save :: AndroidAPI1KeyFactory_jset_instance = .false.

contains

  function AndroidAPI1KeyFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AndroidAPI1KeyFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AndroidAPI1KeyFactory)
      jresult => object
    end select
  end function

  function AndroidAPI1KeyFactory_jstatic_instance() result(jresult)
    class(JObject), pointer :: jresult
    class(NullUtil), pointer :: jtemp1
    if (.not. AndroidAPI1KeyFactory_jset_instance) then
      AndroidAPI1KeyFactory_jset_instance = .true.
      jtemp1 => NullUtil_jm_getInstance_0()
    AndroidAPI1KeyFactory_jcell_instance => jtemp1%f_NULL_OBJECT
    end if
    jresult => AndroidAPI1KeyFactory_jcell_instance
  end function

  subroutine AndroidAPI1KeyFactory_jsetstatic_instance(jvalue)
    class(JObject), target, optional :: jvalue
    AndroidAPI1KeyFactory_jset_instance = .true.
    if (present(jvalue)) then
      AndroidAPI1KeyFactory_jcell_instance => jvalue
    else
      AndroidAPI1KeyFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function AndroidAPI1KeyFactory_jnew_0() result(this)
    class(AndroidAPI1KeyFactory), pointer :: this
    allocate(this)
    this%jclass = 'AndroidAPI1KeyFactory'
        continue
  end function

  recursive function AndroidAPI1KeyFactory_jm_getInstance_0() result(jresult)
    class(AndroidAPI1KeyFactory), pointer :: jresult
    class(NullUtil), pointer :: jtemp2
        jtemp2 => NullUtil_jm_getInstance_0()
        if (JR_same(AndroidAPI1KeyFactory_jstatic_instance(), jtemp2%f_NULL_OBJECT)) then
            call AndroidAPI1KeyFactory_jsetstatic_instance(AndroidAPI1KeyFactory_jnew_0())
        end if
        jresult => AndroidAPI1KeyFactory_jcast(AndroidAPI1KeyFactory_jstatic_instance())
        return
  end function
end module AndroidAPI1KeyFactory_m

function AndroidAPI1KeyFactory_jnew_0_jext() result(this)
  use AndroidAPI1KeyFactory_m, only: JObject, AndroidAPI1KeyFactory_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => AndroidAPI1KeyFactory_jnew_0()
end function

