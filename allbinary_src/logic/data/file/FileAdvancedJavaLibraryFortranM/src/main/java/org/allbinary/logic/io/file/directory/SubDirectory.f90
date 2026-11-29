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
! package org.allbinary.logic.io.file.directory
module SubDirectory_m
  use JR_m
  use FileFilter_m
  use AbFile_m
  use StringMaker_m
  use CommonSeps_m
  use BasicArrayList_m
  use Directory_m
  implicit none

  type, extends(JObject) :: SubDirectory
    class(Directory), pointer :: f_directory => null()
  contains
    procedure :: jm_search_2 => SubDirectory_jm_search_2
    procedure :: jm_search_1 => SubDirectory_jm_search_1
    procedure :: jm_search_2b => SubDirectory_jm_search_2b
    procedure :: jm_search_2c => SubDirectory_jm_search_2c
  end type

  class(SubDirectory), pointer, save :: SubDirectory_jcell_instance => null()
  logical, save :: SubDirectory_jset_instance = .false.

contains

  function SubDirectory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SubDirectory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SubDirectory)
      jresult => object
    end select
  end function

  function SubDirectory_jstatic_instance() result(jresult)
    class(SubDirectory), pointer :: jresult
    if (.not. SubDirectory_jset_instance) then
      SubDirectory_jset_instance = .true.
      SubDirectory_jcell_instance => SubDirectory_jnew_0()
    end if
    jresult => SubDirectory_jcell_instance
  end function

  subroutine SubDirectory_jsetstatic_instance(jvalue)
    class(SubDirectory), target, optional :: jvalue
    SubDirectory_jset_instance = .true.
    if (present(jvalue)) then
      SubDirectory_jcell_instance => jvalue
    else
      SubDirectory_jcell_instance => null()
    end if
  end subroutine

  recursive function SubDirectory_jnew_0() result(this)
    class(SubDirectory), pointer :: this
    allocate(this)
    this%jclass = 'SubDirectory'
    this%f_directory => Directory_jm_getInstance_0()
        continue
  end function

  recursive function SubDirectory_jm_getInstance_0() result(jresult)
    class(SubDirectory), pointer :: jresult
        jresult => SubDirectory_jstatic_instance()
        return
  end function

  recursive function SubDirectory_jm_search_2(this, j_fileFilter, j_file) result(jresult)
    class(SubDirectory), target :: this
    class(FileFilter), target, optional :: j_fileFilter
    class(AbFile), target, optional :: j_file
    class(BasicArrayList), pointer :: jresult
        jresult => this%f_directory%jm_search_3(j_fileFilter, j_file, .true.)
        return
  end function

  recursive function SubDirectory_jm_search_1(this, j_file) result(jresult)
    class(SubDirectory), target :: this
    class(AbFile), target, optional :: j_file
    class(BasicArrayList), pointer :: jresult
        jresult => this%f_directory%jm_search_2(j_file, .true.)
        return
  end function

  recursive function SubDirectory_jm_search_2b(this, j_searchValue, j_file) result(jresult)
    class(SubDirectory), target :: this
    character(len=*), intent(in) :: j_searchValue
    class(AbFile), target, optional :: j_file
    class(BasicArrayList), pointer :: jresult
        jresult => this%f_directory%jm_search_3(j_searchValue, j_file, .true.)
        return
  end function

  recursive function SubDirectory_jm_search_2c(this, j_level, j_file) result(jresult)
    class(SubDirectory), target :: this
    integer(4), value :: j_level
    class(AbFile), target, optional :: j_file
    class(BasicArrayList), pointer :: jresult
        jresult => this%f_directory%jm_search_3(j_level, j_file, .true.)
        return
  end function

  recursive function SubDirectory_jm_toString_1(j_files) result(jresult)
    class(BasicArrayList), target, optional :: j_files
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    character(len=:), allocatable :: j_NEW_LINE
    integer(4) :: j_size
    class(AbFile), pointer :: j_file
    integer(4) :: j_index
    class(CommonSeps), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jtemp1 => CommonSeps_jm_getInstance_0()
        j_NEW_LINE = jtemp1%f_NEW_LINE
        j_size = j_files%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_file => AbFile_jcast(j_files%jm_get_1(j_index))
            jdiscardRef => j_stringBuffer%jm_append_1(j_file%jm_getPath_0())
            jdiscardRef => j_stringBuffer%jm_append_1(j_NEW_LINE)
            j_index = j_index + 1
        end do
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function
end module SubDirectory_m

