/*
 * Intel ACPI Component Architecture
 * AML/ASL+ Disassembler version 20200925 (64-bit version)
 * Copyright (c) 2000 - 2020 Intel Corporation
 * 
 * Disassembling to symbolic ASL+ operators
 *
 * Disassembly of iASL66boqk.aml, Sun Dec 13 21:35:40 2026
 *
 * Original Table Header:
 *     Signature        "SSDT"
 *     Length           0x0000056A (1386)
 *     Revision         0x02
 *     Checksum         0xC1
 *     OEM ID           "HUAWEI"
 *     OEM Table ID     "BATTHWEC"
 *     OEM Revision     0x00001008 (4104)
 *     Compiler ID      "INTL"
 *     Compiler Version 0x20250807 (539297799)
 */
DefinitionBlock ("", "SSDT", 2, "HUAWEI", "BATTHWEC", 0x00001008)
{
    External (_SB_.AC0_, DeviceObj)
    External (_SB_.AC0_.XPSR, MethodObj)    // 0 Arguments
    External (_SB_.PC00.LPCB.HWEC, DeviceObj)
    External (_SB_.PC00.LPCB.HWEC.BAT0, DeviceObj)
    External (_SB_.PC00.LPCB.HWEC.BAT0.DVOT, IntObj)
    External (_SB_.PC00.LPCB.HWEC.BAT0.XBIX, MethodObj)    // 0 Arguments
    External (_SB_.PC00.LPCB.HWEC.BAT0.XBST, MethodObj)    // 0 Arguments

    Method (B1B2, 2, NotSerialized)
    {
        Return ((Arg0 | (Arg1 << 0x08)))
    }

    Scope (_SB.PC00.LPCB.HWEC)
    {
        OperationRegion (ECX1, EmbeddedControl, Zero, 0xFF)
        Field (ECX1, ByteAcc, NoLock, Preserve)
        {
            Offset (0x81), 
            EPW1,   8, 
            EB01,   8, 
            Offset (0x92), 
            VL00,   8, 
            VL01,   8, 
            RC00,   8, 
            RC01,   8, 
            FC00,   8, 
            FC01,   8, 
            ST00,   8, 
            ST01,   8, 
            CC00,   8, 
            CC01,   8, 
            Offset (0xA2), 
            DC00,   8, 
            DC01,   8, 
            DV00,   8, 
            DV01,   8, 
            Offset (0xAA), 
            CT00,   8, 
            CT01,   8
        }
    }

    Scope (_SB.AC0)
    {
        Method (_PSR, 0, NotSerialized)  // _PSR: Power Source
        {
            If (_OSI ("Darwin"))
            {
                Return ((\_SB.PC00.LPCB.HWEC.EPW1 & One))
            }
            Else
            {
                Return (XPSR ())
            }
        }
    }

    Scope (_SB.PC00.LPCB.HWEC.BAT0)
    {
        Method (_BIX, 0, Serialized)  // _BIX: Battery Information Extended
        {
            If (_OSI ("Darwin"))
            {
                Name (BPK1, Package (0x15)
                {
                    One, 
                    Zero, 
                    0xFFFFFFFF, 
                    0xFFFFFFFF, 
                    One, 
                    0xFFFFFFFF, 
                    Zero, 
                    Zero, 
                    0x64, 
                    0x00017318, 
                    Zero, 
                    Zero, 
                    Zero, 
                    Zero, 
                    0x0100, 
                    0x40, 
                    "BASE-BAT", 
                    "123456789", 
                    "LION", 
                    "Simplo", 
                    Zero
                })
                Local0 = B1B2 (\_SB.PC00.LPCB.HWEC.DV00, \_SB.PC00.LPCB.HWEC.DV01)
                Local1 = B1B2 (\_SB.PC00.LPCB.HWEC.DC00, \_SB.PC00.LPCB.HWEC.DC01)
                Local2 = B1B2 (\_SB.PC00.LPCB.HWEC.FC00, \_SB.PC00.LPCB.HWEC.FC01)
                Local3 = B1B2 (\_SB.PC00.LPCB.HWEC.CT00, \_SB.PC00.LPCB.HWEC.CT01)
                If ((Local0 && (Local1 && Local2)))
                {
                    DVOT = Local0
                    BPK1 [0x02] = ((Local1 * Local0) / 0x03E8)
                    BPK1 [0x03] = ((Local2 * Local0) / 0x03E8)
                    BPK1 [0x05] = Local0
                    BPK1 [0x06] = ((DerefOf (BPK1 [0x03]) * 0x0A
                        ) / 0x64)
                    BPK1 [0x07] = ((DerefOf (BPK1 [0x03]) * 0x02
                        ) / 0x64)
                    BPK1 [0x08] = Local3
                    BPK1 [0x0B] = 0x0320
                    BPK1 [0x0A] = 0x251C
                }

                Return (BPK1) /* \_SB_.PC00.LPCB.HWEC.BAT0._BIX.BPK1 */
            }
            Else
            {
                Return (XBIX ())
            }
        }

        Method (_BST, 0, Serialized)  // _BST: Battery Status
        {
            If (_OSI ("Darwin"))
            {
                Name (PKG1, Package (0x04)
                {
                    0xFFFFFFFF, 
                    0xFFFFFFFF, 
                    0xFFFFFFFF, 
                    0xFFFFFFFF
                })
                Local0 = B1B2 (\_SB.PC00.LPCB.HWEC.ST00, \_SB.PC00.LPCB.HWEC.ST01)
                Local1 = B1B2 (\_SB.PC00.LPCB.HWEC.CC00, \_SB.PC00.LPCB.HWEC.CC01)
                Local2 = B1B2 (\_SB.PC00.LPCB.HWEC.RC00, \_SB.PC00.LPCB.HWEC.RC01)
                Local3 = B1B2 (\_SB.PC00.LPCB.HWEC.VL00, \_SB.PC00.LPCB.HWEC.VL01)
                Local4 = \_SB.PC00.LPCB.HWEC.EB01
                Local5 = Zero
                If ((\_SB.PC00.LPCB.HWEC.EPW1 & One))
                {
                    If (((Local4 & 0x02) && ((0x40 & Local0) == Zero)))
                    {
                        Local5 |= 0x02
                    }
                    ElseIf (((0x40 & Local0) && (0x8000 & Local1)))
                    {
                        Local5 |= One
                    }
                }
                Else
                {
                    Local5 |= One
                }

                If ((0x0300 & Local0))
                {
                    Local5 |= 0x04
                }

                If ((Local1 >= 0x8000))
                {
                    Local1 = (0xFFFF - Local1)
                    Local1 += One
                }

                PKG1 [Zero] = Local5
                PKG1 [One] = ((Local1 * DVOT) / 0x03E8)
                PKG1 [0x02] = ((Local2 * DVOT) / 0x03E8)
                PKG1 [0x03] = Local3
                Return (PKG1) /* \_SB_.PC00.LPCB.HWEC.BAT0._BST.PKG1 */
            }
            Else
            {
                Return (XBST ())
            }
        }
    }
}

