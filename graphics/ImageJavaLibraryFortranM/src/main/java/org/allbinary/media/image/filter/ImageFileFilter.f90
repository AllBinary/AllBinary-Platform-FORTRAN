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
! package org.allbinary.media.image.filter
module ImageFileFilter_m
  use JR_m
  use File_m
  use String_m
  implicit none

  type, extends(FileFilter) :: ImageFileFilter
  contains
    procedure :: jm_accept_1 => ImageFileFilter_jm_accept_1
    procedure :: jm_getDescription_0 => ImageFileFilter_jm_getDescription_0
  end type


contains

  function ImageFileFilter_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImageFileFilter), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImageFileFilter)
      jresult => object
    end select
  end function

  function ImageFileFilter_jnew_0() result(this)
    class(ImageFileFilter), pointer :: this
    allocate(this)
    this%jclass = 'ImageFileFilter'
  end function

  recursive function ImageFileFilter_jm_accept_1(this, j_f) result(jresult)
    class(ImageFileFilter), target :: this
    class(File), target, optional :: j_f
    logical :: jresult
    character(len=:), allocatable :: j_s
    integer(4) :: j_i
    character(len=:), allocatable :: j_ext
    character(len=:), allocatable :: jtemp1
    logical :: jsc_N66628
    logical :: jsc_N66767
        if (j_f%jm_isDirectory_0()) then
            jresult = .true.
            return
        end if
        j_s = j_f%jm_getName_0()
        j_i = JR_lastIndexOf(j_s, iachar('.'))
        jsc_N66628 = (j_i > 0)
        if (jsc_N66628) then
            jsc_N66628 = (j_i < (len(j_s) - 1))
        end if
        if (jsc_N66628) then
            jtemp1 = JR_substring(j_s, (j_i + 1))
            j_ext = JR_toLowerCase(jtemp1)
            jsc_N66767 = JR_strEquals(j_ext, 'jpg')
            if (.not. jsc_N66767) then
                jsc_N66767 = JR_strEquals(j_ext, 'jpeg')
            end if
            if (jsc_N66767) then
                jresult = .true.
            return
            end if
        end if
        jresult = .false.
        return
  end function

  recursive function ImageFileFilter_jm_getDescription_0(this) result(jresult)
    class(ImageFileFilter), target :: this
    character(len=:), allocatable :: jresult
        jresult = 'Accepts .jpg and .jpeg files'
        return
  end function
end module ImageFileFilter_m

function ImageFileFilter_jnew_0_jext() result(this)
  use ImageFileFilter_m, only: JObject, ImageFileFilter_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => ImageFileFilter_jnew_0()
end function

