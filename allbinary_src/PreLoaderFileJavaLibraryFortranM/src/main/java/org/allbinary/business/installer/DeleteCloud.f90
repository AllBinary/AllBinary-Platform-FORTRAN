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
module DeleteCloud_m
  use JR_m
  use URLGLOBALS_m
  use FileUploadData_m
  use LogUtil_m
  use AbIOSystem_m
  use AbFile_m
  use Directory_m
  use AbPath_m
  use StringMaker_m
  use StringUtil_m
  use BasicArrayList_m
  use String_m
  implicit none

  type, extends(JObject) :: DeleteCloud
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_delete_3 => DeleteCloud_jm_delete_3
  end type


contains

  function DeleteCloud_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(DeleteCloud), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (DeleteCloud)
      jresult => object
    end select
  end function

  recursive function DeleteCloud_jnew_0() result(this)
    class(DeleteCloud), pointer :: this
    allocate(this)
    this%jclass = 'DeleteCloud'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function DeleteCloud_jm_delete_3(this, j_prePath, j_current, j_total) result(jresult)
    class(DeleteCloud), target :: this
    character(len=*), intent(in) :: j_prePath
    integer(4), value :: j_current
    integer(4), value :: j_total
    logical :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(AbPath), pointer :: j_path
    class(AbFile), pointer :: j_file
    class(BasicArrayList), pointer :: j_fileBasicArrayList
    integer(4) :: j_size
    integer(4) :: j_portion
    integer(4) :: j_start
    integer(4) :: j_end
    class(AbFile), pointer :: j_nextFile
    integer(4) :: j_index
    class(AbIOSystem), pointer :: jtemp1
    class(StringUtil), pointer :: jtemp2
    class(Directory), pointer :: jtemp3
    character(len=:), allocatable :: jtemp4
    class(FileUploadData), pointer :: jtemp5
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
                jdiscardRef => j_stringBuffer%jm_append_1(j_prePath)
                jtemp2 => StringUtil_jm_getInstance_0()
                j_path => AbPath_jnew_2(j_stringBuffer%jm_toString_0(), jtemp2%f_EMPTY_STRING)
                j_file => AbFile_jm_createAbFileFromAbPath_1(j_path)
                jtemp3 => Directory_jm_getInstance_0()
                j_fileBasicArrayList => jtemp3%jm_search_2(j_file, .true.)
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
                    continue ! try
                        jtemp5 => FileUploadData_jm_getInstance_0()
                        jtemp4 = j_nextFile%jm_getPath_0()
                        if ((JR_indexOf(jtemp4, jtemp5%f_FILE) < 0)) then
                            jdiscardBoolean = j_nextFile%jm_delete_0()
                        end if
                    j_index = j_index + 1
                end do
                call this%f_logUtil%jm_putF_3('Deleted Files From Cloud', this, 'initialize()')
            end if
            jresult = .true.
            return
  end function
end module DeleteCloud_m

