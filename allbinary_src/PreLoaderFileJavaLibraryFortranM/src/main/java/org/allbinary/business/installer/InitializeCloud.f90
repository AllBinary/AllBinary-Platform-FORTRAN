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
! package org.allbinary.business.installer
module InitializeCloud_m
  use JR_m
  use PATH_GLOBALS_m
  use URLGLOBALS_m
  use LogUtil_m
  use AbIOSystem_m
  use AbFile_m
  use FileUtil_m
  use Directory_m
  use AbPath_m
  use StringMaker_m
  use StringUtil_m
  use BasicArrayList_m
  implicit none

  type, extends(JObject) :: InitializeCloud
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_initialize_5 => InitializeCloud_jm_initialize_5
  end type

  character(len=:), allocatable, save :: InitializeCloud_jcell_CLOUD
  logical, save :: InitializeCloud_jset_CLOUD = .false.
  character(len=:), allocatable, save :: InitializeCloud_jcell_CLOUD_UPDATE
  logical, save :: InitializeCloud_jset_CLOUD_UPDATE = .false.

contains

  function InitializeCloud_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InitializeCloud), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InitializeCloud)
      jresult => object
    end select
  end function

  function InitializeCloud_jstatic_CLOUD() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. InitializeCloud_jset_CLOUD) then
      InitializeCloud_jset_CLOUD = .true.
      InitializeCloud_jcell_CLOUD = 'cloud/'
    end if
    jresult = InitializeCloud_jcell_CLOUD
  end function

  subroutine InitializeCloud_jsetstatic_CLOUD(jvalue)
    character(len=*), intent(in) :: jvalue
    InitializeCloud_jset_CLOUD = .true.
    InitializeCloud_jcell_CLOUD = jvalue
  end subroutine

  function InitializeCloud_jstatic_CLOUD_UPDATE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. InitializeCloud_jset_CLOUD_UPDATE) then
      InitializeCloud_jset_CLOUD_UPDATE = .true.
      InitializeCloud_jcell_CLOUD_UPDATE = 'cloudupdate/'
    end if
    jresult = InitializeCloud_jcell_CLOUD_UPDATE
  end function

  subroutine InitializeCloud_jsetstatic_CLOUD_UPDATE(jvalue)
    character(len=*), intent(in) :: jvalue
    InitializeCloud_jset_CLOUD_UPDATE = .true.
    InitializeCloud_jcell_CLOUD_UPDATE = jvalue
  end subroutine

  recursive function InitializeCloud_jnew_0() result(this)
    class(InitializeCloud), pointer :: this
    allocate(this)
    this%jclass = 'InitializeCloud'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function InitializeCloud_jm_initialize_5(this, j_cloud, j_overwriteNewer, j_overwriteAll, j_current, j_total) result(jresult)
    class(InitializeCloud), target :: this
    character(len=*), intent(in) :: j_cloud
    logical, value :: j_overwriteNewer
    logical, value :: j_overwriteAll
    integer(4), value :: j_current
    integer(4), value :: j_total
    logical :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(AbPath), pointer :: j_path
    class(AbPath), pointer :: j_realPath
    class(AbFile), pointer :: j_file
    class(BasicArrayList), pointer :: j_fileBasicArrayList
    integer(4) :: j_size
    integer(4) :: j_portion
    integer(4) :: j_start
    integer(4) :: j_end
    class(AbFile), pointer :: j_nextFile
    integer(4) :: j_index
    class(AbIOSystem), pointer :: jtemp1
    class(PATH_GLOBALS), pointer :: jtemp2
    class(StringUtil), pointer :: jtemp3
    class(StringUtil), pointer :: jtemp4
    class(Directory), pointer :: jtemp5
    class(FileUtil), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp1 => AbIOSystem_jm_getInstance_0()
            if (jtemp1%jm_isType_1('com.vobject.appengine.java.io')) then
                j_stringBuffer => StringMaker_jnew_0()
                jdiscardRef => j_stringBuffer%jm_append_1(URLGLOBALS_jm_getWebappPath_0())
                jdiscardRef => j_stringBuffer%jm_append_1(j_cloud)
                jtemp2 => PATH_GLOBALS_jm_getInstance_0()
                jdiscardRef => j_stringBuffer%jm_append_1(jtemp2%f_DATA_PATH)
                jtemp3 => StringUtil_jm_getInstance_0()
                j_path => AbPath_jnew_2(j_stringBuffer%jm_toString_0(), jtemp3%f_EMPTY_STRING)
                jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
                jdiscardRef => j_stringBuffer%jm_append_1(URLGLOBALS_jm_getWebappPath_0())
                jtemp4 => StringUtil_jm_getInstance_0()
                j_realPath => AbPath_jnew_2(j_stringBuffer%jm_toString_0(), jtemp4%f_EMPTY_STRING)
                j_file => AbFile_jm_createAbFileFromAbPath_1(j_path)
                jtemp5 => Directory_jm_getInstance_0()
                j_fileBasicArrayList => jtemp5%jm_search_2(j_file, .true.)
                j_size = j_fileBasicArrayList%jm_size_0()
                jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
                jdiscardRef => j_stringBuffer%jm_append_1('Searched: ')
                jdiscardRef => j_stringBuffer%jm_append_1(j_path%jm_toFileSystemString_0())
                jdiscardRef => j_stringBuffer%jm_append_1(' BasicArrayList: ')
                jdiscardRef => j_stringBuffer%jm_appendint_1(j_size)
                j_portion = ((j_size / j_total) + 1)
                j_start = (j_portion * j_current)
                j_end = (j_start + j_portion)
                if ((j_end > j_size)) then
                    j_end = j_size
                end if
                jdiscardRef => j_stringBuffer%jm_append_1(' Section: ')
                jdiscardRef => j_stringBuffer%jm_appendint_1(j_start)
                jdiscardRef => j_stringBuffer%jm_append_1(' - ')
                jdiscardRef => j_stringBuffer%jm_appendint_1(j_end)
                call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'initialize()')
                continue
                j_index = j_start
                do while ((j_index < j_end))
                    j_nextFile => AbFile_jcast(j_fileBasicArrayList%jm_get_1(j_index))
                    if (j_nextFile%jm_isDirectory_0()) then
                        continue
                    else
                        jtemp6 => FileUtil_jm_getInstance_0()
                        call jtemp6%jm_copyToCloud_6(j_nextFile, j_path, j_realPath, j_cloud, j_overwriteNewer, j_overwriteAll)
                    end if
                    j_index = j_index + 1
                end do
                call this%f_logUtil%jm_putF_3('Copied Files To Cloud', this, 'initialize()')
            end if
            jresult = .true.
            return
  end function
end module InitializeCloud_m

