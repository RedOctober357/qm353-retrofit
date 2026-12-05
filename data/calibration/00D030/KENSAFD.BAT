@ECHO OFF
SET COPYCMD=/Y
ECHO **********************************************************
ECHO *                                                        *
ECHO *  Ready to copy Compensation parameter file             *
ECHO *                              to Maintenance Diskette.  *
ECHO *  c:\GENE to Maintenance Diskette                       *
ECHO *                                                        *
ECHO *  Set protect switch OFF (Writable position)            *
ECHO *                              on Maintenance Diskette.  *
ECHO *                                                        *
ECHO **********************************************************
PAUSE
IF NOT EXIST C:\GENE\CMMCOMP.DAT GOTO HD_ERR
IF NOT EXIST A:\CDF\NUL GOTO FD_ERR
IF NOT EXIST A:\CDF\CMMCOMP.DAT GOTO CPY
IF NOT EXIST A:\CDF\CMMCOMP.BAK GOTO BAKUP
ATTRIB -R A:\CDF\CMMCOMP.BAK
DEL A:\CDF\CMMCOMP.BAK
:BAKUP
REN A:\CDF\CMMCOMP.DAT CMMCOMP.BAK
ATTRIB +R A:\CDF\CMMCOMP.BAK
:CPY
COPY C:\GENE\CMMCOMP.DAT A:\CDF
IF ERRORLEVEL 1 GOTO CPY_ERR
ATTRIB +R A:\CDF\CMMCOMP.DAT
IF NOT EXIST A:\DPROCUST.FIL GOTO BACK
COPY A:\DPROCUST.FIL A:\DPROCUST.BAK
:BACK
COPY C:\GEO\DPROCUST.FIL A:\
CLS
ECHO **********************************************************
ECHO *                                                        *
ECHO *  Parameter file is copied properly.                    *
ECHO *                                                        *
ECHO *  Set protect switch ON (Protect position)              *
ECHO *                              on Maintenance Diskette.  *
ECHO *   This Diskette is important.                          *
ECHO *    Please keep this Diskette carefully.                *
ECHO *                                                        *
ECHO **********************************************************
GOTO END
:HD_ERR
ECHO **********************************************************
ECHO *                                                        *
ECHO *  Error occurred.                                       *
ECHO *   Parameter file not found in Hard Disk.               *
ECHO *                                                        *
ECHO **********************************************************
GOTO END
:FD_ERR
ECHO **********************************************************
ECHO *                                                        *
ECHO *  Error occurred.                                       *
ECHO *   Directory not found in Maintenance Diskette.         *
ECHO *                                                        *
ECHO **********************************************************
GOTO END
:CPY_ERR
ECHO **********************************************************
ECHO *                                                        *
ECHO *  Error occurred.                                       *
ECHO *   Can't copy to Maintenance Diskette.                  *
ECHO *                                                        *
ECHO **********************************************************
GOTO END
:END
