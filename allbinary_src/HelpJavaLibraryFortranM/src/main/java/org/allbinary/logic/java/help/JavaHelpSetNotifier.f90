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
! package org.allbinary.logic.java.help
module JavaHelpSetNotifier_m
  use JR_m
  use URL_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use String_m
  implicit none

  type, extends(JObject) :: JavaHelpSetNotifier
  end type

  class(BasicArrayList), pointer, save :: JavaHelpSetNotifier_jcell_vector => null()
  logical, save :: JavaHelpSetNotifier_jset_vector = .false.

contains

  function JavaHelpSetNotifier_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(JavaHelpSetNotifier), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (JavaHelpSetNotifier)
      jresult => object
    end select
  end function

  function JavaHelpSetNotifier_jstatic_vector() result(jresult)
    class(BasicArrayList), pointer :: jresult
    if (.not. JavaHelpSetNotifier_jset_vector) then
      JavaHelpSetNotifier_jset_vector = .true.
      JavaHelpSetNotifier_jcell_vector => BasicArrayListD_jnew_0()
    end if
    jresult => JavaHelpSetNotifier_jcell_vector
  end function

  subroutine JavaHelpSetNotifier_jsetstatic_vector(jvalue)
    class(BasicArrayList), target, optional :: jvalue
    JavaHelpSetNotifier_jset_vector = .true.
    if (present(jvalue)) then
      JavaHelpSetNotifier_jcell_vector => jvalue
    else
      JavaHelpSetNotifier_jcell_vector => null()
    end if
  end subroutine

  recursive function JavaHelpSetNotifier_jnew_0() result(this)
    class(JavaHelpSetNotifier), pointer :: this
    allocate(this)
    this%jclass = 'JavaHelpSetNotifier'
        continue
  end function

  recursive function JavaHelpSetNotifier_jm_get_0() result(jresult)
    class(BasicArrayList), pointer :: jresult
        jresult => JavaHelpSetNotifier_jstatic_vector()
        return
  end function

  recursive function JavaHelpSetNotifier_jm_isNotified_1(j_helpSet) result(jresult)
    class(HelpSet), target, optional :: j_helpSet
    logical :: jresult
    logical :: j_isNotified
    class(URL), pointer :: j_url
    integer(4) :: j_size
    type(JRef), allocatable :: j_urlArray(:)
    class(URL), pointer :: j_nextURL
    integer(4) :: j_i
    character(len=:), allocatable :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_isNotified = .false.
        j_url => j_helpSet%jm_getHelpSetURL_0()
        associate (jstaticref1 => JavaHelpSetNotifier_jstatic_vector())
        j_size = jstaticref1%jm_size_0()
        end associate
        associate (jstaticref2 => JavaHelpSetNotifier_jstatic_vector())
        j_urlArray = jstaticref2%jm_toArray_0()
        end associate
        j_i = 0
        do while ((j_i < j_size))
            j_nextURL => URL_jcast(j_urlArray((j_i) + 1)%v)
            jtemp1 = j_url%jm_toString_0()
            if ((JR_compareTo(jtemp1, j_nextURL%jm_toString_0()) == 0)) then
                j_isNotified = .true.
            end if
            j_i = j_i + 1
        end do
        associate (jstaticref3 => JavaHelpSetNotifier_jstatic_vector())
        jdiscardBoolean = jstaticref3%jm_add_1(j_url)
        end associate
        jresult = j_isNotified
        return
  end function
end module JavaHelpSetNotifier_m

