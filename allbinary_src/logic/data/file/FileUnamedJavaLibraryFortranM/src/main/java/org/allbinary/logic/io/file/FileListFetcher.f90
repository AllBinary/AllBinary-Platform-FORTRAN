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
! package org.allbinary.logic.io.file
module FileListFetcher_m
  use JR_m
  use DirectoryBooleanFileVisitor_m
  use DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor_m
  use DirectoryOrIncludeFileExtensionBooleanFileVisitor_m
  use SubDirectory_m
  use VisitorFileFilter_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use System_m
  use AbFile_m
  implicit none

  type, extends(JObject) :: FileListFetcher
    class(SubDirectory), pointer :: f_subDirectory => null()
  contains
    procedure :: jm_getFiles_1 => FileListFetcher_jm_getFiles_1
    procedure :: jm_getFiles_2 => FileListFetcher_jm_getFiles_2
    procedure :: jm_getFiles_2b => FileListFetcher_jm_getFiles_2b
    procedure :: jm_getFiles_3 => FileListFetcher_jm_getFiles_3
    procedure :: jm_getTrackedFiles_2 => FileListFetcher_jm_getTrackedFiles_2
    procedure :: jm_getTrackedFiles_2b => FileListFetcher_jm_getTrackedFiles_2b
    procedure :: jm_getDirectories_1 => FileListFetcher_jm_getDirectories_1
  end type

  class(FileListFetcher), pointer, save :: FileListFetcher_jcell_instance => null()
  logical, save :: FileListFetcher_jset_instance = .false.

contains

  function FileListFetcher_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(FileListFetcher), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (FileListFetcher)
      jresult => object
    end select
  end function

  function FileListFetcher_jstatic_instance() result(jresult)
    class(FileListFetcher), pointer :: jresult
    if (.not. FileListFetcher_jset_instance) then
      FileListFetcher_jset_instance = .true.
      FileListFetcher_jcell_instance => FileListFetcher_jnew_0()
    end if
    jresult => FileListFetcher_jcell_instance
  end function

  subroutine FileListFetcher_jsetstatic_instance(jvalue)
    class(FileListFetcher), target, optional :: jvalue
    FileListFetcher_jset_instance = .true.
    if (present(jvalue)) then
      FileListFetcher_jcell_instance => jvalue
    else
      FileListFetcher_jcell_instance => null()
    end if
  end subroutine

  function FileListFetcher_jnew_0() result(this)
    class(FileListFetcher), pointer :: this
    allocate(this)
    this%jclass = 'FileListFetcher'
    this%f_subDirectory => SubDirectory_jm_getInstance_0()
  end function

  recursive function FileListFetcher_jm_getInstance_0() result(jresult)
    class(FileListFetcher), pointer :: jresult
        jresult => FileListFetcher_jstatic_instance()
        return
  end function

  recursive function FileListFetcher_jm_getFiles_1(this, j_path) result(jresult)
    class(FileListFetcher), target :: this
    character(len=*), intent(in) :: j_path
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_files
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_files => this%f_subDirectory%jm_search_1(AbFile_jm_createAbFile_1(j_path))
            jresult => j_files
            return
        jresult => null()
        return
  end function

  recursive function FileListFetcher_jm_getFiles_2(this, j_path, j_includeExtensions) result(jresult)
    class(FileListFetcher), target :: this
    character(len=*), intent(in) :: j_path
    type(JString) :: j_includeExtensions(:)
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_includeExtensionBasicArrayList
    integer(4) :: j_size
    integer(4) :: j_index
    class(VisitorFileFilter), pointer :: j_visitorFileFilter
    class(BasicArrayList), pointer :: j_files
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_includeExtensionBasicArrayList => BasicArrayListD_jnew_0()
            j_size = size(j_includeExtensions, 1)
            j_index = 0
            do while ((j_index < j_size))
                jdiscardBoolean = j_includeExtensionBasicArrayList%jm_add_1(JR_boxString(j_includeExtensions((j_index) + 1)%v))
                j_index = j_index + 1
            end do
            j_visitorFileFilter => VisitorFileFilter_jnew_1(DirectoryOrIncludeFileExtensionBooleanFileVisitor_jnew_1(j_includeExtensionBasicArrayList))
            j_files => this%f_subDirectory%jm_search_2(j_visitorFileFilter, AbFile_jm_createAbFile_1(j_path))
            jresult => j_files
            return
        jresult => null()
        return
  end function

  recursive function FileListFetcher_jm_getFiles_2b(this, j_path, j_includeExtension) result(jresult)
    class(FileListFetcher), target :: this
    character(len=*), intent(in) :: j_path
    character(len=*), intent(in) :: j_includeExtension
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_includeExtensionBasicArrayList
    class(VisitorFileFilter), pointer :: j_visitorFileFilter
    class(BasicArrayList), pointer :: j_files
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_includeExtensionBasicArrayList => BasicArrayListD_jnew_0()
            jdiscardBoolean = j_includeExtensionBasicArrayList%jm_add_1(JR_boxString(j_includeExtension))
            j_visitorFileFilter => VisitorFileFilter_jnew_1(DirectoryOrIncludeFileExtensionBooleanFileVisitor_jnew_1(j_includeExtensionBasicArrayList))
            j_files => this%f_subDirectory%jm_search_2(j_visitorFileFilter, AbFile_jm_createAbFile_1(j_path))
            jresult => j_files
            return
        jresult => null()
        return
  end function

  recursive function FileListFetcher_jm_getFiles_3(this, j_path, j_pathIncludes, j_includeExtension) result(jresult)
    class(FileListFetcher), target :: this
    character(len=*), intent(in) :: j_path
    character(len=*), intent(in) :: j_pathIncludes
    character(len=*), intent(in) :: j_includeExtension
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_includeExtensionBasicArrayList
    class(VisitorFileFilter), pointer :: j_visitorFileFilter
    class(BasicArrayList), pointer :: j_files
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_includeExtensionBasicArrayList => BasicArrayListD_jnew_0()
            jdiscardBoolean = j_includeExtensionBasicArrayList%jm_add_1(JR_boxString(j_includeExtension))
            j_visitorFileFilter => VisitorFileFilter_jnew_1(DirectoryOrIncludeFileExtensionBooleanFileVisitor_jnew_2(j_includeExtensionBasicArrayList, j_pathIncludes))
            j_files => this%f_subDirectory%jm_search_2(j_visitorFileFilter, AbFile_jm_createAbFile_1(j_path))
            jresult => j_files
            return
        jresult => null()
        return
  end function

  recursive function FileListFetcher_jm_getTrackedFiles_2(this, j_path, j_includeExtensions) result(jresult)
    class(FileListFetcher), target :: this
    character(len=*), intent(in) :: j_path
    type(JString) :: j_includeExtensions(:)
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_includeExtensionBasicArrayList
    integer(4) :: j_size
    integer(4) :: j_index
    class(VisitorFileFilter), pointer :: j_visitorFileFilter
    class(BasicArrayList), pointer :: j_files
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_includeExtensionBasicArrayList => BasicArrayListD_jnew_0()
            j_size = size(j_includeExtensions, 1)
            j_index = 0
            do while ((j_index < j_size))
                jdiscardBoolean = j_includeExtensionBasicArrayList%jm_add_1(JR_boxString(j_includeExtensions((j_index) + 1)%v))
                j_index = j_index + 1
            end do
            j_visitorFileFilter => VisitorFileFilter_jnew_1(DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVi_b936d55f(j_includeExtensionBasicArrayList))
            j_files => this%f_subDirectory%jm_search_2(j_visitorFileFilter, AbFile_jm_createAbFile_1(j_path))
            jresult => j_files
            return
        jresult => null()
        return
  end function

  recursive function FileListFetcher_jm_getTrackedFiles_2b(this, j_path, j_includeExtension) result(jresult)
    class(FileListFetcher), target :: this
    character(len=*), intent(in) :: j_path
    character(len=*), intent(in) :: j_includeExtension
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_includeExtensionBasicArrayList
    class(VisitorFileFilter), pointer :: j_visitorFileFilter
    class(BasicArrayList), pointer :: j_files
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_includeExtensionBasicArrayList => BasicArrayListD_jnew_0()
            jdiscardBoolean = j_includeExtensionBasicArrayList%jm_add_1(JR_boxString(j_includeExtension))
            j_visitorFileFilter => VisitorFileFilter_jnew_1(DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVi_b936d55f(j_includeExtensionBasicArrayList))
            j_files => this%f_subDirectory%jm_search_2(j_visitorFileFilter, AbFile_jm_createAbFile_1(j_path))
            jresult => j_files
            return
        jresult => null()
        return
  end function

  recursive function FileListFetcher_jm_getDirectories_1(this, j_path) result(jresult)
    class(FileListFetcher), target :: this
    character(len=*), intent(in) :: j_path
    class(BasicArrayList), pointer :: jresult
    class(VisitorFileFilter), pointer :: j_visitorFileFilter
    class(BasicArrayList), pointer :: j_files
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_visitorFileFilter => VisitorFileFilter_jnew_1(DirectoryBooleanFileVisitor_jnew_0())
            j_files => this%f_subDirectory%jm_search_2(j_visitorFileFilter, AbFile_jm_createAbFile_1(j_path))
            jresult => j_files
            return
        jresult => null()
        return
  end function
end module FileListFetcher_m

