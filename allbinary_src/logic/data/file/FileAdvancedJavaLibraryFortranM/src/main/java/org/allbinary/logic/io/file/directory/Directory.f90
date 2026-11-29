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
module Directory_m
  use JR_m
  use FileFilter_m
  use PreLogUtil_m
  use AbFile_m
  use FileFactory_m
  use FileWrapperUtil_m
  use AbPath_m
  use BasicArrayList_m
  use BasicArrayListD_m
  implicit none

  type, extends(JObject) :: Directory
  contains
    procedure :: jm_create_1 => Directory_jm_create_1
    procedure :: jm_remove_1 => Directory_jm_remove_1
    procedure :: jm_create_1b => Directory_jm_create_1b
    procedure :: jm_remove_1b => Directory_jm_remove_1b
    procedure :: jm_search_2 => Directory_jm_search_2
    procedure :: jm_search_3 => Directory_jm_search_3
    procedure :: jm_search_1 => Directory_jm_search_1
    procedure :: jm_search_2b => Directory_jm_search_2b
    procedure :: jm_search_2c => Directory_jm_search_2c
    procedure :: jm_search_3b => Directory_jm_search_3b
    procedure :: jm_search_2d => Directory_jm_search_2d
    procedure :: jm_search_3c => Directory_jm_search_3c
  end type

  class(Directory), pointer, save :: Directory_jcell_instance => null()
  logical, save :: Directory_jset_instance = .false.

contains

  function Directory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(Directory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (Directory)
      jresult => object
    end select
  end function

  function Directory_jstatic_instance() result(jresult)
    class(Directory), pointer :: jresult
    if (.not. Directory_jset_instance) then
      Directory_jset_instance = .true.
      Directory_jcell_instance => Directory_jnew_0()
    end if
    jresult => Directory_jcell_instance
  end function

  subroutine Directory_jsetstatic_instance(jvalue)
    class(Directory), target, optional :: jvalue
    Directory_jset_instance = .true.
    if (present(jvalue)) then
      Directory_jcell_instance => jvalue
    else
      Directory_jcell_instance => null()
    end if
  end subroutine

  recursive function Directory_jnew_0() result(this)
    class(Directory), pointer :: this
    allocate(this)
    this%jclass = 'Directory'
        continue
  end function

  recursive function Directory_jm_getInstance_0() result(jresult)
    class(Directory), pointer :: jresult
        jresult => Directory_jstatic_instance()
        return
  end function

  recursive function Directory_jm_create_1(this, j_directoryAbPath) result(jresult)
    class(Directory), target :: this
    class(AbPath), target, optional :: j_directoryAbPath
    logical :: jresult
        jresult = this%jm_create_1b(j_directoryAbPath%jm_toFileSystemString_0())
        return
  end function

  recursive subroutine Directory_jm_remove_1(this, j_existingDirectoryAbPath)
    class(Directory), target :: this
    class(AbPath), target, optional :: j_existingDirectoryAbPath
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_remove_1b(j_existingDirectoryAbPath%jm_toFileSystemString_0())
  end subroutine

  recursive function Directory_jm_create_1b(this, j_directory) result(jresult)
    class(Directory), target :: this
    character(len=*), intent(in) :: j_directory
    logical :: jresult
    class(AbFile), pointer :: j_directoryFile
    class(FileFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp1 => FileFactory_jm_getInstance_0()
            j_directoryFile => jtemp1%jm_getInstance_1(j_directory)
            if ((.not. j_directoryFile%jm_isDirectory_0())) then
                call PreLogUtil_jm_put_3(('Creating Directories: ' // j_directory), this, 'create')
                if ((.not. j_directoryFile%jm_mkdirs_0())) then
                    jresult = .false.
                    return
                end if
            end if
            jresult = .true.
            return
  end function

  recursive subroutine Directory_jm_remove_1b(this, j_existingDirectory)
    class(Directory), target :: this
    character(len=*), intent(in) :: j_existingDirectory
    class(AbFile), pointer :: j_existingDirectoryFile
    class(FileFactory), pointer :: jtemp2
    class(JObject), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp2 => FileFactory_jm_getInstance_0()
        j_existingDirectoryFile => jtemp2%jm_getInstance_1(j_existingDirectory)
        if (j_existingDirectoryFile%jm_isDirectory_0()) then
            jtemp3 => j_existingDirectoryFile%jm_list_0()
            if ((size(jtemp3, 1) > 0)) then
                error stop JR_toString(JR_newJObject('Exception'))
            else if (j_existingDirectoryFile%jm_delete_0()) then
                call PreLogUtil_jm_put_3(('Successfully Removed: ' // j_existingDirectory), 'Directory', 'remove')
            end if
        else
            error stop JR_toString(JR_newJObject('Exception'))
        end if
  end subroutine

  recursive function Directory_jm_search_2(this, j_fileFilter, j_file) result(jresult)
    class(Directory), target :: this
    class(FileFilter), target, optional :: j_fileFilter
    class(AbFile), target, optional :: j_file
    class(BasicArrayList), pointer :: jresult
        jresult => this%jm_search_3(j_fileFilter, j_file, .false.)
        return
  end function

  recursive function Directory_jm_search_3(this, j_fileFilter, j_file, j_isRecursiveSearch) result(jresult)
    class(Directory), target :: this
    class(FileFilter), target, optional :: j_fileFilter
    class(AbFile), target, optional :: j_file
    logical, value :: j_isRecursiveSearch
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_fileList
    class(BasicArrayList), pointer :: j_recursiveFileList
    type(JRef), allocatable :: j_fileArray(:)
    type(JRef), allocatable :: j_files(:)
    integer(4) :: j_size
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_fileList => BasicArrayListD_jnew_0()
        continue
        if (j_file%jm_isDirectory_0()) then
            j_fileArray = j_file%jm_listFilesFileFilter_1(j_fileFilter)
            if ((.not. allocated(j_fileArray))) then
                jresult => j_fileList
                return
            end if
            j_files = FileWrapperUtil_jm_wrapFiles_1(j_fileArray)
            if ((.not. allocated(j_files))) then
                jresult => j_fileList
                return
            end if
            j_size = size(j_files, 1)
            j_index = 0
            do while ((j_index < j_size))
                jdiscardBoolean = j_fileList%jm_add_1(AbFile_jcast(j_files((j_index) + 1)%v))
                if (j_isRecursiveSearch) then
                    j_recursiveFileList => this%jm_search_3(j_fileFilter, AbFile_jcast(j_files((j_index) + 1)%v), j_isRecursiveSearch)
                    jdiscardBoolean = j_fileList%jm_addAllList_1(j_recursiveFileList)
                end if
                j_index = j_index + 1
            end do
        end if
        jresult => j_fileList
        return
  end function

  recursive function Directory_jm_search_1(this, j_file) result(jresult)
    class(Directory), target :: this
    class(AbFile), target, optional :: j_file
    class(BasicArrayList), pointer :: jresult
        jresult => this%jm_search_2b(j_file, .false.)
        return
  end function

  recursive function Directory_jm_search_2b(this, j_file, j_isRecursiveSearch) result(jresult)
    class(Directory), target :: this
    class(AbFile), target, optional :: j_file
    logical, value :: j_isRecursiveSearch
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_fileList
    class(BasicArrayList), pointer :: j_recursiveFileList
    type(JRef), allocatable :: j_fileArray(:)
    type(JRef), allocatable :: j_files(:)
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_fileList => BasicArrayListD_jnew_0()
        continue
        if (j_file%jm_isDirectory_0()) then
            j_fileArray = j_file%jm_listFiles_0()
            if ((.not. allocated(j_fileArray))) then
                jresult => j_fileList
                return
            end if
            j_files = FileWrapperUtil_jm_wrapFiles_1(j_fileArray)
            if ((.not. allocated(j_files))) then
                jresult => j_fileList
                return
            end if
            j_index = 0
            do while ((j_index < size(j_files, 1)))
                jdiscardBoolean = j_fileList%jm_add_1(AbFile_jcast(j_files((j_index) + 1)%v))
                if (j_isRecursiveSearch) then
                    j_recursiveFileList => this%jm_search_2b(AbFile_jcast(j_files((j_index) + 1)%v), j_isRecursiveSearch)
                    jdiscardBoolean = j_fileList%jm_addAllList_1(j_recursiveFileList)
                end if
                j_index = j_index + 1
            end do
        end if
        jresult => j_fileList
        return
  end function

  recursive function Directory_jm_search_2c(this, j_searchValue, j_file) result(jresult)
    class(Directory), target :: this
    character(len=*), intent(in) :: j_searchValue
    class(AbFile), target, optional :: j_file
    class(BasicArrayList), pointer :: jresult
        jresult => this%jm_search_3b(j_searchValue, j_file, .false.)
        return
  end function

  recursive function Directory_jm_search_3b(this, j_searchValue, j_file, j_isRecursiveSearch) result(jresult)
    class(Directory), target :: this
    character(len=*), intent(in) :: j_searchValue
    class(AbFile), target, optional :: j_file
    logical, value :: j_isRecursiveSearch
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_fileList
    class(BasicArrayList), pointer :: j_recursiveFileList
    type(JRef), allocatable :: j_fileArray(:)
    type(JRef), allocatable :: j_files(:)
    integer(4) :: j_index
    class(JObject), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_fileList => BasicArrayListD_jnew_0()
        continue
        if (j_file%jm_isDirectory_0()) then
            j_fileArray = j_file%jm_listFiles_0()
            if ((.not. allocated(j_fileArray))) then
                jresult => j_fileList
                return
            end if
            j_files = FileWrapperUtil_jm_wrapFiles_1(j_fileArray)
            if ((.not. allocated(j_files))) then
                jresult => j_fileList
                return
            end if
            j_index = 0
            do while ((j_index < size(j_files, 1)))
                associate (jstaticref1 => AbFile_jcast(j_files((j_index) + 1)%v))
                jtemp4 => jstaticref1%jm_getPath_0()
                end associate
                if ((jtemp4%jm_indexOf_1(j_searchValue) >= 0)) then
                    jdiscardBoolean = j_fileList%jm_add_1(AbFile_jcast(j_files((j_index) + 1)%v))
                end if
                if (j_isRecursiveSearch) then
                    j_recursiveFileList => this%jm_search_3b(j_searchValue, AbFile_jcast(j_files((j_index) + 1)%v), j_isRecursiveSearch)
                    jdiscardBoolean = j_fileList%jm_addAllList_1(j_recursiveFileList)
                end if
                j_index = j_index + 1
            end do
        end if
        jresult => j_fileList
        return
  end function

  recursive function Directory_jm_search_2d(this, j_level, j_file) result(jresult)
    class(Directory), target :: this
    integer(4), value :: j_level
    class(AbFile), target, optional :: j_file
    class(BasicArrayList), pointer :: jresult
        jresult => this%jm_search_3c(j_level, j_file, .false.)
        return
  end function

  recursive function Directory_jm_search_3c(this, j_level, j_file, j_isRecursiveSearch) result(jresult)
    class(Directory), target :: this
    integer(4), value :: j_level
    class(AbFile), target, optional :: j_file
    logical, value :: j_isRecursiveSearch
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_fileList
    class(BasicArrayList), pointer :: j_recursiveFileList
    type(JRef), allocatable :: j_fileArray(:)
    type(JRef), allocatable :: j_files(:)
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_fileList => BasicArrayListD_jnew_0()
        continue
        if (j_file%jm_isDirectory_0()) then
            j_fileArray = j_file%jm_listFiles_0()
            if ((.not. allocated(j_fileArray))) then
                jresult => j_fileList
                return
            end if
            j_files = FileWrapperUtil_jm_wrapFiles_1(j_fileArray)
            if ((.not. allocated(j_files))) then
                jresult => j_fileList
                return
            end if
            j_index = 0
            do while ((j_index < size(j_files, 1)))
                jdiscardBoolean = j_fileList%jm_add_1(AbFile_jcast(j_files((j_index) + 1)%v))
                if ((j_level <= 0)) then
                    jresult => j_fileList
                    return
                end if
                j_recursiveFileList => this%jm_search_3c((j_level - 1), AbFile_jcast(j_files((j_index) + 1)%v), j_isRecursiveSearch)
                jdiscardBoolean = j_fileList%jm_addAllList_1(j_recursiveFileList)
                j_index = j_index + 1
            end do
        end if
        jresult => j_fileList
        return
  end function
end module Directory_m

