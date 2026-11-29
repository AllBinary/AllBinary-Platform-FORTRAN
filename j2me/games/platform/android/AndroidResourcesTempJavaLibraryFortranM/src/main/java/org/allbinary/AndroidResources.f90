! Generated Code Do Not Modify
! package org.allbinary
module AndroidResources_m
  use JR_m
  use R_m
  implicit none

  type, extends(JObject) :: AndroidResources
    class(drawable), pointer :: f_drawable => null()
    class(id), pointer :: f_id => null()
    class(layout), pointer :: f_layout => null()
    class(raw), pointer :: f_raw => null()
    class(string), pointer :: f_string => null()
  end type

  class(AndroidResources), pointer, save :: AndroidResources_jcell_instance => null()
  logical, save :: AndroidResources_jset_instance = .false.

contains

  function AndroidResources_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AndroidResources), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AndroidResources)
      jresult => object
    end select
  end function

  function AndroidResources_jstatic_instance() result(jresult)
    class(AndroidResources), pointer :: jresult
    if (.not. AndroidResources_jset_instance) then
      AndroidResources_jset_instance = .true.
      AndroidResources_jcell_instance => AndroidResources_jnew_0()
    end if
    jresult => AndroidResources_jcell_instance
  end function

  subroutine AndroidResources_jsetstatic_instance(jvalue)
    class(AndroidResources), target, optional :: jvalue
    AndroidResources_jset_instance = .true.
    if (present(jvalue)) then
      AndroidResources_jcell_instance => jvalue
    else
      AndroidResources_jcell_instance => null()
    end if
  end subroutine

  function AndroidResources_jnew_0() result(this)
    class(AndroidResources), pointer :: this
    allocate(this)
    this%jclass = 'AndroidResources'
    this%f_drawable => drawable_jnew_0()
    this%f_id => id_jnew_0()
    this%f_layout => layout_jnew_0()
    this%f_raw => raw_jnew_0()
    this%f_string => string_jnew_0()
  end function

  recursive function AndroidResources_jm_getInstance_0() result(jresult)
    class(AndroidResources), pointer :: jresult
        jresult => AndroidResources_jstatic_instance()
        return
  end function
end module AndroidResources_m

