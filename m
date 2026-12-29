Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.97.196.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798587642;
	b=K/fgQkKfeh0U1W9lI5pQXCgm+qUf1ZVreCrhrkqy52loHdmmpoi9QoQ6BWij15gicKNG
	 E3hBSNU+w0hvbWUBOcw0rMpFTQEKN9hEVipOmkwe2BHx2cdpGGBO1T2b9qfNwSMQwnJFs
	 uOYesZ9q3O2YSxUnDsIhjKWGUF6JohwYZ9Obx1D6K767+OjLBqFG4ZXTDc1tI2NpaN3TW
	 nMFqzeKh7SkJJSS19WGLWB1FXwzbucVQ6jW0RiUMBHW4p4Rj2041M5IotIEA81jE3twjd
	 Frxb/cJveawEEIizEwKovde/CANvQVYJs4Ndj6phDLvRXVvyYEaSuZGnyqeOyuLLhvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798587642;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-FN-MUUID:
	 X-Scan-TS;
	bh=qY9mOVHuz6KKiCKjWbR7lGOFt87fLQNQV0hexcUYkxc=;
	b=cq2i2O22glp6H7yxX+70y+WrMU1SFGBK4EWgnppQTvnZo/ArXQabBKTUozMFaiLPhcCU
	 O/tw/EDR2fPc2du05PHuJcq6UOjlkencBamdKn3cLbpfnqlZJr+jsllRUwOZfdUH1zUAf
	 yOGjTOJp8JsYQyd1YxLlT7UtuTK3fWs9areZqV+/ch2qEy7UugSktmnC4wHLrJYRTSXcR
	 gtUVmrUETvo1ZG1ryNhxdtVRAyouY5hVVUD+LeX2NdIRcR4rAGHgWszAjcRkv/tv3LzBD
	 BTUhY8WpFFdWfVBg13R3afDfSFlCHgcEAhnbbtztasvNHIkuBM3dp/8GXeksa/EoObA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=freenet.de;
	spf=pass smtp.mailfrom=freenet.de;
	dkim=pass header.d=freenet.de header.i=@freenet.de header.a=rsa-sha256 header.s=mjaymdexmjqk header.b="Qufh/LcJ";
	arc=none smtp.remote-ip=194.97.196.12
Received: from mout.freenet.de (mout.freenet.de [194.97.196.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3173D606A31F;
	Tue, 29 Dec 2026 23:40:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3173D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=freenet.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=freenet.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=freenet.de header.i=@freenet.de header.a=rsa-sha256 header.s=mjaymdexmjqk header.b=Qufh/LcJ
Received: from [2001:748:400:1319::5] (helo=sub7.mail.fnrz.de)
	by mout4.mail.fnrz.de with esmtpa (ID viktor.jaegerskuepper@freenet.de) (port 25) (Exim 4.98.2 #2)
	id 1xignu-00000004YE7-3Gdl;
	Wed, 30 Dec 2026 00:40:30 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=freenet.de;
	s=mjaymdexmjqk; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:
	References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID;
	bh=qY9mOVHuz6KKiCKjWbR7lGOFt87fLQNQV0hexcUYkxc=; b=Qufh/LcJdHqtPiTRaK3kH1t1KX
	YbBmT+xTILlSL80PJ+2ft8ScZSUKTwOBfdTj7JaDRQFnG4IvSEHmMRqEuABi00IMD1aQItuXM7H2/
	QqDjv6aqwmwfIacWBB65TOQztQHvlevjF9oNwDbKkBfUvbPj8xJLCKHKs1zBy0mL15EY8jpz/2/Qh
	neObtDVTc4qNX04bY5QjaCnY/DuiFmShwj0HPiMjR+yA9Svn6ojOGqWC7xGa8ElCyRTv/JrzmOTsY
	U3D1h+2r5f9QJxlOrD9yw+sebiMDTBN0jx13FZSlT87tZChpDFIizw836i+RXH4J/+VhXz5Ok9/Jx
	t3K0v5KQ==;
Authentication-Results: freenet.de;
	iprev=fail smtp.remote-ip=2a02:8071:6b15:3140:4119:a4be:4226:7e9b;
	auth=pass (PLAIN) smtp.auth=viktor.jaegerskuepper@freenet.de
Received: from [2a02:8071:6b15:3140:4119:a4be:4226:7e9b] (port=35308 helo=[127.0.0.1])
	by sub7.mail.fnrz.de with esmtpsa (ID viktor.jaegerskuepper@freenet.de) (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (port 465) (Exim 4.98.2 #2)
	id 1xignu-0000000Gg4k-2GxQ;
	Wed, 30 Dec 2026 00:40:30 +0100
Message-ID: <7a7728b8-1a5e-4bff-ba03-3999a9b7833a@freenet.de>
Date: Wed, 30 Dec 2026 00:40:23 +0100
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [REGRESSION] iommu/amd: Completion-Wait loop timeout with AMD
 Pitcairn GPU
Content-Language: en-US
To: Mario Limonciello <superm1@kernel.org>, iommu@lists.linux.dev
Cc: Joerg Roedel <joerg.roedel@amd.com>, Vasant Hegde <vasant.hegde@amd.com>,
 =?UTF-8?Q?Timur_Krist=C3=B3f?= <timur.kristof@gmail.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 regressions@lists.linux.dev, viktor_jaegerskuepper@freenet.de
References: <d23ec496-c9e3-48c5-b627-1069b233aad4@freenet.de>
 <9fb85ae9-a8bc-47fe-ac97-89f17c7349a4@kernel.org>
From: =?UTF-8?B?VmlrdG9yIErDpGdlcnNrw7xwcGVy?=
 <viktor_jaegerskuepper@freenet.de>
In-Reply-To: <9fb85ae9-a8bc-47fe-ac97-89f17c7349a4@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-FN-MUUID: 17985876304371AD444549O
X-Scan-TS: Wed, 30 Dec 2026 00:40:30 +0100

On 12/29/26 20:44, Mario Limonciello wrote:
> On 12/29/26 08:00, Viktor Jägersküpper wrote:
>> Hi,
>>
>> after commit 18886e37a23d there is an issue with IOMMU on my system. I see the
>> following line appearing in dmesg several times (full dmesg below)
> 
> Can you please confirm how you arrived at the conclusion this was caused by 18886e37a23d?  Did you bisect?  Can you please share the bisect log? I'm most interested to understand which other IOMMU related steps were touched.

I didn't observe this issue with any of the 7.4-rc releases and the final 7.4
release. The first broken mainline kernel I built and booted was built from
commit a79543c10b20. My first guess was this could have been caused by the IOMMU
changes, so I searched the git commit log and built the kernel from commit
7f24f90d33af which was the HEAD of the amd/amd-vi branch in the iommu repo.
This kernel was broken, the branch was based on v7.4-rc4, so I ran 'git bisect',
here is the log:

git bisect start
# status: waiting for both 'good' and 'bad' commits
# bad: [7f24f90d33af11cfde15927efcb5b8caec742dd1] iommu/amd: Don't force identity mode for GPU VFs
git bisect bad 7f24f90d33af11cfde15927efcb5b8caec742dd1
# status: waiting for 'good' commit(s), 'bad' commit known
# good: [b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f] Linux 7.4-rc4
git bisect good b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
# good: [58b1aa43fc83076b990c91c0caa97dd63892fceb] iommu/amd: Do not allocate GCR3 tables when clearing a PASID
git bisect good 58b1aa43fc83076b990c91c0caa97dd63892fceb
# good: [5ecffefa6085ac7b7546740bfcf93d2ee9682020] iommu/amd: Complete an aborted PPR group only on its last page
git bisect good 5ecffefa6085ac7b7546740bfcf93d2ee9682020
# good: [1ddc97c7f1e611a627c70964b309e7e30bb1b517] iommu/amd: Don't detach SVA PASIDs from the mm release notifier
git bisect good 1ddc97c7f1e611a627c70964b309e7e30bb1b517
# good: [3969a88262cf86976797737ebdec07f6192badc1] iommu/amd: Remove the RMP lookup and PSMASH from IOMMU page reclaim
git bisect good 3969a88262cf86976797737ebdec07f6192badc1
# bad: [18886e37a23d08adfacb383a618e9d95f60eb180] iommu/amd: Don't force identity mode for dGPUs with a ROM BAR
git bisect bad 18886e37a23d08adfacb383a618e9d95f60eb180
# good: [2b5c030ae26f04b77c2f2d557f8f035f8ffd3cd2] crypto/ccp: Complete SNP shutdown cleanup if IOMMU reclaim fails
git bisect good 2b5c030ae26f04b77c2f2d557f8f035f8ffd3cd2
# first 'bad' commit: [18886e37a23d08adfacb383a618e9d95f60eb180] iommu/amd: Don't force identity mode for dGPUs with a ROM BAR

This is the output of 'grep -i iommu .config' (identical for all builds):
# CONFIG_GART_IOMMU is not set
CONFIG_IOMMU_MM_DATA=y
CONFIG_IOMMU_IOVA=y
CONFIG_IOMMU_API=y
CONFIG_IOMMU_SUPPORT=y
# Generic IOMMU Pagetable Support
# end of Generic IOMMU Pagetable Support
# CONFIG_IOMMU_DEBUGFS is not set
# CONFIG_IOMMU_DEFAULT_DMA_STRICT is not set
CONFIG_IOMMU_DEFAULT_DMA_LAZY=y
# CONFIG_IOMMU_DEFAULT_PASSTHROUGH is not set
CONFIG_IOMMU_DMA=y
CONFIG_IOMMU_SVA=y
CONFIG_IOMMU_IOPF=y
CONFIG_AMD_IOMMU=y
CONFIG_INTEL_IOMMU=y
CONFIG_INTEL_IOMMU_SVM=y
# CONFIG_INTEL_IOMMU_DEFAULT_ON is not set
CONFIG_INTEL_IOMMU_SCALABLE_MODE_DEFAULT_ON=y
CONFIG_INTEL_IOMMU_PERF_EVENTS=y
# CONFIG_HYPERV_PVIOMMU is not set
# CONFIG_IOMMUFD is not set
# CONFIG_VIRTIO_IOMMU is not set
CONFIG_IOMMU_PT=y
CONFIG_IOMMU_PT_AMDV1=y
CONFIG_IOMMU_PT_VTDSS=y
# CONFIG_IOMMU_PT_RISCV64 is not set
CONFIG_IOMMU_PT_X86_64=y
# CONFIG_IOMMU_PT_BCM2712 is not set

>>
>> AMD-Vi: IOMMU 0000:00:00.2: Completion-Wait loop timed out
>>
>> followed by
>>
>> iommu ivhd0: AMD-Vi: Raw event: evt[0]=0x00000600, evt[1]=0x70000000, evt[2]=0x00364a60, evt[3]=0x00000001
>> iommu ivhd0: AMD-Vi: Event logged [IOTLB_INV_TIMEOUT device=0000:06:00.0 address=0x100364a60]
>>
>> It seems that this leads to a cascade of errors/crashes affecting the system,
>> starting with btrfs errors, but I don't understand what's going on.
>>
>> Some system specs:
>> CPU: AMD Ryzen 9 5900X
>>
>> 00:00.2 IOMMU: Advanced Micro Devices, Inc. [AMD] Starship/Matisse IOMMU
>>     Subsystem: Advanced Micro Devices, Inc. [AMD] Starship/Matisse IOMMU
>>     Control: I/O- Mem- BusMaster- SpecCycle- MemWINV- VGASnoop- ParErr+ Stepping- SERR- FastB2B- DisINTx+
>>     Status: Cap+ 66MHz- UDF- FastB2B- ParErr- DEVSEL=fast >TAbort- <TAbort- <MAbort- >SERR- <PERR- INTx-
>>     Interrupts: MSI(X) routed to IRQ 25
>>     Capabilities: [40] Secure device <?>
>>     Capabilities: [64] MSI: Enable+ Count=1/4 Maskable- 64bit+
>>         Address: 00000000fee04000  Data: 0020
>>     Capabilities: [74] HyperTransport: MSI Mapping Enable+ Fixed+
>>     Capabilities: [c8] Vendor Specific Information: Len=18 <?>
>>
>> 06:00.0 VGA compatible controller: Advanced Micro Devices, Inc. [AMD/ATI] Pitcairn PRO [Radeon HD 7850 / R7 265 / R9 270 1024SP] (prog-if 00 [VGA controller])
>>     Subsystem: PC Partner Limited / Sapphire Technology Radeon HD 7850 2GB GDDR5 DVI-I/DVI-D/HDMI/DP
>>     Control: I/O+ Mem+ BusMaster+ SpecCycle- MemWINV- VGASnoop- ParErr- Stepping- SERR- FastB2B- DisINTx+
>>     Status: Cap+ 66MHz- UDF- FastB2B- ParErr- DEVSEL=fast >TAbort- <TAbort- <MAbort- >SERR- <PERR- INTx-
>>     Latency: 0, Cache Line Size: 64 bytes
>>     Interrupts: pin B disabled, MSI(X) routed to IRQ 107
>>     IOMMU group: 16
>>     Region 0: Memory at e0000000 (64-bit, prefetchable) [size=256M]
>>     Region 2: Memory at fce00000 (64-bit, non-prefetchable) [size=256K]
>>     Region 4: I/O ports at e000 [size=256]
>>     Expansion ROM at 000c0000 [disabled] [size=128K]
>>     Capabilities: [48] Vendor Specific Information: Len=08 <?>
>>     Capabilities: [50] Power Management version 3
>>         Flags: PMEClk- DSI- D1+ D2+ AuxCurrent=0mA PME(D0-,D1+,D2+,D3hot+,D3cold-)
>>         Status: D0 NoSoftRst- PME-Enable- DSel=0 DScale=0 PME-
>>     Capabilities: [58] Express (v2) Legacy Endpoint, IntMsgNum 0
>>         DevCap:    MaxPayload 256 bytes, PhantFunc 0, Latency L0s <4us, L1 unlimited
>>             ExtTag+ AttnBtn- AttnInd- PwrInd- RBE+ FLReset- TEE-IO-
>>         DevCtl:    CorrErr+ NonFatalErr+ FatalErr+ UnsupReq+
>>             RlxdOrd+ ExtTag+ PhantFunc- AuxPwr- NoSnoop+
>>             MaxPayload 256 bytes, MaxReadReq 512 bytes
>>         DevSta:    CorrErr+ NonFatalErr- FatalErr- UnsupReq+ AuxPwr- TransPend-
>>         LnkCap:    Port #0, Speed 8GT/s, Width x16, ASPM L0s L1, Exit Latency L0s <64ns, L1 <1us
>>             ClockPM- Surprise- LLActRep- BwNot- ASPMOptComp+
>>         LnkCtl:    ASPM Disabled; RCB 64 bytes, LnkDisable- CommClk+
>>             ExtSynch- ClockPM- AutWidDis- BWInt- AutBWInt- FltModeDis-
>>         LnkSta:    Speed 8GT/s, Width x16
>>             TrErr- Train- SlotClk+ DLActive- BWMgmt- ABWMgmt-
>>         DevCap2: Completion Timeout: Not Supported, TimeoutDis- NROPrPrP- LTR-
>>              10BitTagComp- 10BitTagReq- OBFF Not Supported, ExtFmt+ EETLPPrefix+, MaxEETLPPrefixes 1
>>              EmergencyPowerReduction Not Supported, EmergencyPowerReductionInit-
>>              FRS-
>>              AtomicOpsCap: 32bit- 64bit- 128bitCAS-
>>         DevCtl2: Completion Timeout: 50us to 50ms, TimeoutDis-
>>              AtomicOpsCtl: ReqEn-
>>              IDOReq- IDOCompl- LTR- EmergencyPowerReductionReq-
>>              10BitTagReq- OBFF Disabled, EETLPPrefixBlk-
>>         LnkCap2: Supported Link Speeds: 2.5-8GT/s, Crosslink- Retimer- 2Retimers- DRS-
>>         LnkCtl2: Target Link Speed: 8GT/s, EnterCompliance- SpeedDis-
>>              Transmit Margin: Normal Operating Range, EnterModifiedCompliance- ComplianceSOS-
>>              Compliance Preset/De-emphasis: -6dB de-emphasis, 0dB preshoot
>>         LnkSta2: Current De-emphasis Level: -3.5dB, EqualizationComplete+ EqualizationPhase1-
>>              EqualizationPhase2- EqualizationPhase3- LinkEqualizationRequest-
>>              Retimer- 2Retimers- CrosslinkRes: unsupported, FltMode-
>>     Capabilities: [a0] MSI: Enable+ Count=1/1 Maskable- 64bit+
>>         Address: 00000000fee00000  Data: 0000
>>     Capabilities: [100 v1] Vendor Specific Information: ID=0001 Rev=1 Len=010 <?>
>>     Capabilities: [150 v2] Advanced Error Reporting
>>         UESta:    DLP- SDES- TLP- FCP- CmpltTO- CmpltAbrt- UnxCmplt- RxOF- MalfTLP-
>>             ECRC- UnsupReq- ACSViol- UncorrIntErr- BlockedTLP- AtomicOpBlocked- TLPBlockedErr-
>>             PoisonTLPBlocked- DMWrReqBlocked- IDECheck- MisIDETLP- PCRC_CHECK- TLPXlatBlocked-
>>         UEMsk:    DLP- SDES- TLP- FCP- CmpltTO- CmpltAbrt- UnxCmplt- RxOF- MalfTLP-
>>             ECRC- UnsupReq- ACSViol- UncorrIntErr- BlockedTLP- AtomicOpBlocked- TLPBlockedErr-
>>             PoisonTLPBlocked- DMWrReqBlocked- IDECheck- MisIDETLP- PCRC_CHECK- TLPXlatBlocked-
>>         UESvrt:    DLP+ SDES+ TLP- FCP+ CmpltTO- CmpltAbrt- UnxCmplt- RxOF+ MalfTLP+
>>             ECRC- UnsupReq- ACSViol- UncorrIntErr+ BlockedTLP- AtomicOpBlocked- TLPBlockedErr-
>>             PoisonTLPBlocked- DMWrReqBlocked- IDECheck- MisIDETLP- PCRC_CHECK- TLPXlatBlocked-
>>         CESta:    RxErr- BadTLP- BadDLLP- Rollover- Timeout- AdvNonFatalErr- CorrIntErr- HeaderOF-
>>         CEMsk:    RxErr- BadTLP- BadDLLP- Rollover- Timeout- AdvNonFatalErr- CorrIntErr- HeaderOF-
>>         AERCap:    First Error Pointer: 14, ECRCGenCap+ ECRCGenEn- ECRCChkCap+ ECRCChkEn-
>>             MultHdrRecCap- MultHdrRecEn- TLPPfxPres- HdrLogCap-
>>         HeaderLog: 04000001 0000200f 06020000 00000000
>>     Capabilities: [270 v1] Secondary PCI Express
>>         LnkCtl3: LnkEquIntrruptEn- PerformEqu-
>>         LaneErrStat: 0
>>     Capabilities: [2b0 v1] Address Translation Service (ATS)
>>         ATSCap:    Invalidate Queue Depth: 00
>>         ATSCtl:    Enable+, Smallest Translation Unit: 00
>>     Capabilities: [2c0 v1] Page Request Interface (PRI)
>>         PRICtl: Enable+ Reset-
>>         PRISta: RF- UPRGI- Stopped+ PASID-
>>         Page Request Capacity: 00000020, Page Request Allocation: 00000020
>>     Capabilities: [2d0 v1] Process Address Space ID (PASID)
>>         PASIDCap: Exec+ Priv+, Max PASID Width: 10
>>         PASIDCtl: Enable- Exec- Priv-
>>     Kernel driver in use: amdgpu
>>     Kernel modules: radeon, amdgpu
>>
>> Also CCing Timur, Alex and Christian because they might know what's going on.
>>
>> #regzbot introduced: 18886e37a23d08adfacb383a618e9d95f60eb180
>>
>> Regards,
>> Viktor
>>
>>
>> dmesg output from journalctl:
>> Dez 28 23:03:30 archlinux kernel: Linux version 7.4.0-rc4-00042-g18886e37a23d (viktor@einstein) (gcc (GCC) 16.2.1 20260810, GNU ld (GNU Binutils) 2.47) #1 SMP PREEMPT_DYNAMIC Mon Dec 28 22:59:14 CET 2026
>> Dez 28 23:03:30 archlinux kernel: Command line: BOOT_IMAGE=/vmlinuz-linux-upstream root=/dev/mapper/nvme0n1p3-encrypted rw rd.luks.name=f57b6e73-6f79-41f3-b733-266aa9695b49=nvme0n1p3-encrypted loglevel=3 zswap.enabled=0 modprobe.blacklist=radeon mitigations=off
>> Dez 28 23:03:30 archlinux kernel: BIOS-provided physical RAM map:
>> Dez 28 23:03:30 archlinux kernel: BIOS-e820: [mem 0x0000000000000000-0x000000000009ffff]  System RAM
>> Dez 28 23:03:30 archlinux kernel: BIOS-e820: [mem 0x00000000000a0000-0x00000000000fffff]  device reserved
>> Dez 28 23:03:30 archlinux kernel: BIOS-e820: [mem 0x0000000000100000-0x0000000009c3efff]  System RAM
>> Dez 28 23:03:30 archlinux kernel: BIOS-e820: [mem 0x0000000009c3f000-0x0000000009ffffff]  device reserved
>> Dez 28 23:03:30 archlinux kernel: BIOS-e820: [mem 0x000000000a000000-0x000000000a1fffff]  System RAM
>> Dez 28 23:03:30 archlinux kernel: BIOS-e820: [mem 0x000000000a200000-0x000000000a20dfff]  ACPI NVS
>> Dez 28 23:03:30 archlinux kernel: BIOS-e820: [mem 0x000000000a20e000-0x000000000affffff]  System RAM
>> Dez 28 23:03:30 archlinux kernel: BIOS-e820: [mem 0x000000000b000000-0x000000000b01ffff]  device reserved
>> Dez 28 23:03:30 archlinux kernel: BIOS-e820: [mem 0x000000000b020000-0x00000000b9d68fff]  System RAM
>> Dez 28 23:03:30 archlinux kernel: BIOS-e820: [mem 0x00000000b9d69000-0x00000000bc925fff]  device reserved
>> Dez 28 23:03:30 archlinux kernel: BIOS-e820: [mem 0x00000000bc926000-0x00000000bc975fff]  ACPI data
>> Dez 28 23:03:30 archlinux kernel: BIOS-e820: [mem 0x00000000bc976000-0x00000000bd066fff]  ACPI NVS
>> Dez 28 23:03:30 archlinux kernel: BIOS-e820: [mem 0x00000000bd067000-0x00000000bddfefff]  device reserved
>> Dez 28 23:03:30 archlinux kernel: BIOS-e820: [mem 0x00000000bddff000-0x00000000beffffff]  System RAM
>> Dez 28 23:03:30 archlinux kernel: BIOS-e820: [mem 0x00000000bf000000-0x00000000bfffffff]  device reserved
>> Dez 28 23:03:30 archlinux kernel: BIOS-e820: [gap 0x00000000c0000000-0x00000000efffffff]
>> Dez 28 23:03:30 archlinux kernel: BIOS-e820: [mem 0x00000000f0000000-0x00000000f7ffffff]  device reserved
>> Dez 28 23:03:30 archlinux kernel: BIOS-e820: [gap 0x00000000f8000000-0x00000000fd1fffff]
>> Dez 28 23:03:30 archlinux kernel: BIOS-e820: [mem 0x00000000fd200000-0x00000000fd2fffff]  device reserved
>> Dez 28 23:03:30 archlinux kernel: BIOS-e820: [gap 0x00000000fd300000-0x00000000fd5fffff]
>> Dez 28 23:03:30 archlinux kernel: BIOS-e820: [mem 0x00000000fd600000-0x00000000fd7fffff]  device reserved
>> Dez 28 23:03:30 archlinux kernel: BIOS-e820: [gap 0x00000000fd800000-0x00000000fe9fffff]
>> Dez 28 23:03:30 archlinux kernel: BIOS-e820: [mem 0x00000000fea00000-0x00000000fea0ffff]  device reserved
>> Dez 28 23:03:30 archlinux kernel: BIOS-e820: [gap 0x00000000fea10000-0x00000000feb7ffff]
>> Dez 28 23:03:30 archlinux kernel: BIOS-e820: [mem 0x00000000feb80000-0x00000000fec01fff]  device reserved
>> Dez 28 23:03:30 archlinux kernel: BIOS-e820: [gap 0x00000000fec02000-0x00000000fec0ffff]
>> Dez 28 23:03:30 archlinux kernel: BIOS-e820: [mem 0x00000000fec10000-0x00000000fec10fff]  device reserved
>> Dez 28 23:03:30 archlinux kernel: BIOS-e820: [gap 0x00000000fec11000-0x00000000fec2ffff]
>> Dez 28 23:03:30 archlinux kernel: BIOS-e820: [mem 0x00000000fec30000-0x00000000fec30fff]  device reserved
>> Dez 28 23:03:30 archlinux kernel: BIOS-e820: [gap 0x00000000fec31000-0x00000000fecfffff]
>> Dez 28 23:03:30 archlinux kernel: BIOS-e820: [mem 0x00000000fed00000-0x00000000fed00fff]  device reserved
>> Dez 28 23:03:30 archlinux kernel: BIOS-e820: [gap 0x00000000fed01000-0x00000000fed3ffff]
>> Dez 28 23:03:30 archlinux kernel: BIOS-e820: [mem 0x00000000fed40000-0x00000000fed44fff]  device reserved
>> Dez 28 23:03:30 archlinux kernel: BIOS-e820: [gap 0x00000000fed45000-0x00000000fed7ffff]
>> Dez 28 23:03:30 archlinux kernel: BIOS-e820: [mem 0x00000000fed80000-0x00000000fed8ffff]  device reserved
>> Dez 28 23:03:30 archlinux kernel: BIOS-e820: [gap 0x00000000fed90000-0x00000000fedc1fff]
>> Dez 28 23:03:30 archlinux kernel: BIOS-e820: [mem 0x00000000fedc2000-0x00000000fedcffff]  device reserved
>> Dez 28 23:03:30 archlinux kernel: BIOS-e820: [gap 0x00000000fedd0000-0x00000000fedd3fff]
>> Dez 28 23:03:30 archlinux kernel: BIOS-e820: [mem 0x00000000fedd4000-0x00000000fedd5fff]  device reserved
>> Dez 28 23:03:30 archlinux kernel: BIOS-e820: [gap 0x00000000fedd6000-0x00000000feffffff]
>> Dez 28 23:03:30 archlinux kernel: BIOS-e820: [mem 0x00000000ff000000-0x00000000ffffffff]  device reserved
>> Dez 28 23:03:30 archlinux kernel: BIOS-e820: [mem 0x0000000100000000-0x000000103f2fffff]  System RAM
>> Dez 28 23:03:30 archlinux kernel: BIOS-e820: [mem 0x000000103f300000-0x000000103fffffff]  device reserved
>> Dez 28 23:03:30 archlinux kernel: NX (Execute Disable) protection: active
>> Dez 28 23:03:30 archlinux kernel: APIC: Static calls initialized
>> Dez 28 23:03:30 archlinux kernel: efi: EFI v2.7 by American Megatrends
>> Dez 28 23:03:30 archlinux kernel: efi: ACPI=0xbd050000 ACPI 2.0=0xbd050014 TPMFinalLog=0xbd01a000 SMBIOS=0xbdbdd000 SMBIOS 3.0=0xbdbdc000 MEMATTR=0xb55ad018 ESRT=0xb8058d18 INITRD=0xb55aca18 RNG=0xbc958018 TPMEventLog=0xbc930018
>> Dez 28 23:03:30 archlinux kernel: random: crng init done
>> Dez 28 23:03:30 archlinux kernel: efi: Remove mem315: MMIO range=[0xf0000000-0xf7ffffff] (128MB) from e820 map
>> Dez 28 23:03:30 archlinux kernel: e820: remove [mem 0xf0000000-0xf7ffffff] device reserved
>> Dez 28 23:03:30 archlinux kernel: efi: Remove mem316: MMIO range=[0xfd200000-0xfd2fffff] (1MB) from e820 map
>> Dez 28 23:03:30 archlinux kernel: e820: remove [mem 0xfd200000-0xfd2fffff] device reserved
>> Dez 28 23:03:30 archlinux kernel: efi: Remove mem317: MMIO range=[0xfd600000-0xfd7fffff] (2MB) from e820 map
>> Dez 28 23:03:30 archlinux kernel: e820: remove [mem 0xfd600000-0xfd7fffff] device reserved
>> Dez 28 23:03:30 archlinux kernel: efi: Not removing mem318: MMIO range=[0xfea00000-0xfea0ffff] (64KB) from e820 map
>> Dez 28 23:03:30 archlinux kernel: efi: Remove mem319: MMIO range=[0xfeb80000-0xfec01fff] (0MB) from e820 map
>> Dez 28 23:03:30 archlinux kernel: e820: remove [mem 0xfeb80000-0xfec01fff] device reserved
>> Dez 28 23:03:30 archlinux kernel: efi: Not removing mem320: MMIO range=[0xfec10000-0xfec10fff] (4KB) from e820 map
>> Dez 28 23:03:30 archlinux kernel: efi: Not removing mem321: MMIO range=[0xfec30000-0xfec30fff] (4KB) from e820 map
>> Dez 28 23:03:30 archlinux kernel: efi: Not removing mem322: MMIO range=[0xfed00000-0xfed00fff] (4KB) from e820 map
>> Dez 28 23:03:30 archlinux kernel: efi: Not removing mem323: MMIO range=[0xfed40000-0xfed44fff] (20KB) from e820 map
>> Dez 28 23:03:30 archlinux kernel: efi: Not removing mem324: MMIO range=[0xfed80000-0xfed8ffff] (64KB) from e820 map
>> Dez 28 23:03:30 archlinux kernel: efi: Not removing mem325: MMIO range=[0xfedc2000-0xfedcffff] (56KB) from e820 map
>> Dez 28 23:03:30 archlinux kernel: efi: Not removing mem326: MMIO range=[0xfedd4000-0xfedd5fff] (8KB) from e820 map
>> Dez 28 23:03:30 archlinux kernel: efi: Remove mem327: MMIO range=[0xff000000-0xffffffff] (16MB) from e820 map
>> Dez 28 23:03:30 archlinux kernel: e820: remove [mem 0xff000000-0xffffffff] device reserved
>> Dez 28 23:03:30 archlinux kernel: DMI: SMBIOS 3.3.0 present.
>> Dez 28 23:03:30 archlinux kernel: DMI: Gigabyte Technology Co., Ltd. B550 AORUS MASTER/B550 AORUS MASTER, BIOS F19a 04/14/2026
>> Dez 28 23:03:30 archlinux kernel: DMI: Memory slots populated: 2/4
>> Dez 28 23:03:30 archlinux kernel: tsc: Fast TSC calibration using PIT
>> Dez 28 23:03:30 archlinux kernel: tsc: Detected 3692.933 MHz processor
>> Dez 28 23:03:30 archlinux kernel: e820: update [mem 0x00000000-0x00000fff] System RAM ==> device reserved
>> Dez 28 23:03:30 archlinux kernel: e820: remove [mem 0x000a0000-0x000fffff] System RAM
>> Dez 28 23:03:30 archlinux kernel: last_pfn = 0x103f300 max_arch_pfn = 0x400000000
>> Dez 28 23:03:30 archlinux kernel: total RAM covered: 3071M
>> Dez 28 23:03:30 archlinux kernel: Found optimal setting for mtrr clean up
>> Dez 28 23:03:30 archlinux kernel:  gran_size: 64K         chunk_size: 64M         num_reg: 3          lose cover RAM: 0G
>> Dez 28 23:03:30 archlinux kernel: MTRR map: 7 entries (3 fixed + 4 variable; max 20), built from 9 variable MTRRs
>> Dez 28 23:03:30 archlinux kernel: x86/PAT: Configuration [0-7]: WB  WC  UC- UC  WB  WP  UC- WT
>> Dez 28 23:03:30 archlinux kernel: e820: update [mem 0xbcae0000-0xbcaeffff] System RAM ==> device reserved
>> Dez 28 23:03:30 archlinux kernel: e820: update [mem 0xc0000000-0xffffffff] System RAM ==> device reserved
>> Dez 28 23:03:30 archlinux kernel: last_pfn = 0xbf000 max_arch_pfn = 0x400000000
>> Dez 28 23:03:30 archlinux kernel: esrt: Reserving ESRT space from 0x00000000b8058d18 to 0x00000000b8058d50.
>> Dez 28 23:03:30 archlinux kernel: e820: update [mem 0xb8058000-0xb8058fff] System RAM ==> device reserved
>> Dez 28 23:03:30 archlinux kernel: Using GB pages for direct mapping
>> Dez 28 23:03:30 archlinux kernel: Secure boot disabled
>> Dez 28 23:03:30 archlinux kernel: RAMDISK: [mem 0xaea1d000-0xafa0afff]
>> Dez 28 23:03:30 archlinux kernel: ACPI: Early table checksum verification disabled
>> Dez 28 23:03:30 archlinux kernel: ACPI: RSDP 0x00000000BD050014 000024 (v02 ALASKA)
>> Dez 28 23:03:30 archlinux kernel: ACPI: XSDT 0x00000000BD04F728 0000E4 (v01 ALASKA A M I    01072009 AMI  01000013)
>> Dez 28 23:03:30 archlinux kernel: ACPI: FACP 0x00000000BC95C000 000114 (v06 ALASKA A M I    01072009 AMI  00010013)
>> Dez 28 23:03:30 archlinux kernel: ACPI: DSDT 0x00000000BC933000 00684A (v02 ALASKA A M I    01072009 INTL 20190509)
>> Dez 28 23:03:30 archlinux kernel: ACPI: FACS 0x00000000BD04A000 000040
>> Dez 28 23:03:30 archlinux kernel: ACPI: SSDT 0x00000000BC96B000 00AFCE (v02 GBT    GSWApp   00000001 INTL 20190509)
>> Dez 28 23:03:30 archlinux kernel: ACPI: SSDT 0x00000000BC962000 008CE9 (v02 AMD    AmdTable 00000002 MSFT 04000000)
>> Dez 28 23:03:30 archlinux kernel: ACPI: SSDT 0x00000000BC95E000 003D7C (v02 AMD    AMD AOD  00000001 INTL 20190509)
>> Dez 28 23:03:30 archlinux kernel: ACPI: SSDT 0x00000000BC95D000 000309 (v02 ALASKA CPUSSDT  01072009 AMI  01072009)
>> Dez 28 23:03:30 archlinux kernel: ACPI: FIDT 0x00000000BC955000 00009C (v01 ALASKA A M I    01072009 AMI  00010013)
>> Dez 28 23:03:30 archlinux kernel: ACPI: MCFG 0x00000000BC954000 00003C (v01 ALASKA A M I    01072009 MSFT 00010013)
>> Dez 28 23:03:30 archlinux kernel: ACPI: HPET 0x00000000BC953000 000038 (v01 ALASKA A M I    01072009 AMI  00000005)
>> Dez 28 23:03:30 archlinux kernel: ACPI: IVRS 0x00000000BC952000 0001A4 (v02 AMD    AmdTable 00000001 AMD  00000001)
>> Dez 28 23:03:30 archlinux kernel: ACPI: FPDT 0x00000000BC951000 000044 (v01 ALASKA A M I    01072009 AMI  01000013)
>> Dez 28 23:03:30 archlinux kernel: ACPI: BGRT 0x00000000BC950000 000038 (v01 ALASKA A M I    01072009 AMI  00010013)
>> Dez 28 23:03:30 archlinux kernel: ACPI: TPM2 0x00000000BC94F000 00004C (v04 ALASKA A M I    00000001 AMI  00000000)
>> Dez 28 23:03:30 archlinux kernel: ACPI: PCCT 0x00000000BC94E000 00006E (v02 AMD    AmdTable 00000001 AMD  00000001)
>> Dez 28 23:03:30 archlinux kernel: ACPI: SSDT 0x00000000BC947000 0061A3 (v02 AMD    AmdTable 00000001 AMD  00000001)
>> Dez 28 23:03:30 archlinux kernel: ACPI: CRAT 0x00000000BC945000 001190 (v01 AMD    AmdTable 00000001 AMD  00000001)
>> Dez 28 23:03:30 archlinux kernel: ACPI: CDIT 0x00000000BC944000 000029 (v01 AMD    AmdTable 00000001 AMD  00000001)
>> Dez 28 23:03:30 archlinux kernel: ACPI: SSDT 0x00000000BC943000 000625 (v02 AMD    ArticDGP 00000001 INTL 20190509)
>> Dez 28 23:03:30 archlinux kernel: ACPI: SSDT 0x00000000BC941000 001512 (v02 AMD    ArticTPX 00000001 INTL 20190509)
>> Dez 28 23:03:30 archlinux kernel: ACPI: SSDT 0x00000000BC940000 000788 (v02 AMD    ArticNOI 00000001 INTL 20190509)
>> Dez 28 23:03:30 archlinux kernel: ACPI: SSDT 0x00000000BC93C000 003A23 (v02 AMD    ArticN   00000001 INTL 20190509)
>> Dez 28 23:03:30 archlinux kernel: ACPI: WSMT 0x00000000BC93B000 000028 (v01 ALASKA A M I    01072009 AMI  00010013)
>> Dez 28 23:03:30 archlinux kernel: ACPI: APIC 0x00000000BC93A000 00015E (v04 ALASKA A M I    01072009 AMI  00010013)
>> Dez 28 23:03:30 archlinux kernel: ACPI: SSDT 0x00000000BC95A000 00147F (v02 AMD    ArticC   00000001 INTL 20190509)
>> Dez 28 23:03:30 archlinux kernel: ACPI: SSDT 0x00000000BC959000 0000BF (v01 AMD    AmdTable 00001000 INTL 20190509)
>> Dez 28 23:03:30 archlinux kernel: ACPI: Reserving FACP table memory at [mem 0xbc95c000-0xbc95c113]
>> Dez 28 23:03:30 archlinux kernel: ACPI: Reserving DSDT table memory at [mem 0xbc933000-0xbc939849]
>> Dez 28 23:03:30 archlinux kernel: ACPI: Reserving FACS table memory at [mem 0xbd04a000-0xbd04a03f]
>> Dez 28 23:03:30 archlinux kernel: ACPI: Reserving SSDT table memory at [mem 0xbc96b000-0xbc975fcd]
>> Dez 28 23:03:30 archlinux kernel: ACPI: Reserving SSDT table memory at [mem 0xbc962000-0xbc96ace8]
>> Dez 28 23:03:30 archlinux kernel: ACPI: Reserving SSDT table memory at [mem 0xbc95e000-0xbc961d7b]
>> Dez 28 23:03:30 archlinux kernel: ACPI: Reserving SSDT table memory at [mem 0xbc95d000-0xbc95d308]
>> Dez 28 23:03:30 archlinux kernel: ACPI: Reserving FIDT table memory at [mem 0xbc955000-0xbc95509b]
>> Dez 28 23:03:30 archlinux kernel: ACPI: Reserving MCFG table memory at [mem 0xbc954000-0xbc95403b]
>> Dez 28 23:03:30 archlinux kernel: ACPI: Reserving HPET table memory at [mem 0xbc953000-0xbc953037]
>> Dez 28 23:03:30 archlinux kernel: ACPI: Reserving IVRS table memory at [mem 0xbc952000-0xbc9521a3]
>> Dez 28 23:03:30 archlinux kernel: ACPI: Reserving FPDT table memory at [mem 0xbc951000-0xbc951043]
>> Dez 28 23:03:30 archlinux kernel: ACPI: Reserving BGRT table memory at [mem 0xbc950000-0xbc950037]
>> Dez 28 23:03:30 archlinux kernel: ACPI: Reserving TPM2 table memory at [mem 0xbc94f000-0xbc94f04b]
>> Dez 28 23:03:30 archlinux kernel: ACPI: Reserving PCCT table memory at [mem 0xbc94e000-0xbc94e06d]
>> Dez 28 23:03:30 archlinux kernel: ACPI: Reserving SSDT table memory at [mem 0xbc947000-0xbc94d1a2]
>> Dez 28 23:03:30 archlinux kernel: ACPI: Reserving CRAT table memory at [mem 0xbc945000-0xbc94618f]
>> Dez 28 23:03:30 archlinux kernel: ACPI: Reserving CDIT table memory at [mem 0xbc944000-0xbc944028]
>> Dez 28 23:03:30 archlinux kernel: ACPI: Reserving SSDT table memory at [mem 0xbc943000-0xbc943624]
>> Dez 28 23:03:30 archlinux kernel: ACPI: Reserving SSDT table memory at [mem 0xbc941000-0xbc942511]
>> Dez 28 23:03:30 archlinux kernel: ACPI: Reserving SSDT table memory at [mem 0xbc940000-0xbc940787]
>> Dez 28 23:03:30 archlinux kernel: ACPI: Reserving SSDT table memory at [mem 0xbc93c000-0xbc93fa22]
>> Dez 28 23:03:30 archlinux kernel: ACPI: Reserving WSMT table memory at [mem 0xbc93b000-0xbc93b027]
>> Dez 28 23:03:30 archlinux kernel: ACPI: Reserving APIC table memory at [mem 0xbc93a000-0xbc93a15d]
>> Dez 28 23:03:30 archlinux kernel: ACPI: Reserving SSDT table memory at [mem 0xbc95a000-0xbc95b47e]
>> Dez 28 23:03:30 archlinux kernel: ACPI: Reserving SSDT table memory at [mem 0xbc959000-0xbc9590be]
>> Dez 28 23:03:30 archlinux kernel: No NUMA configuration found
>> Dez 28 23:03:30 archlinux kernel: Faking a node at [mem 0x0000000000000000-0x000000103f2fffff]
>> Dez 28 23:03:30 archlinux kernel: NODE_DATA(0) allocated [mem 0x103f2d5200-0x103f2fffff]
>> Dez 28 23:03:30 archlinux kernel: ACPI: PM-Timer IO Port: 0x808
>> Dez 28 23:03:30 archlinux kernel: ACPI: LAPIC_NMI (acpi_id[0xff] high edge lint[0x1])
>> Dez 28 23:03:30 archlinux kernel: IOAPIC[0]: apic_id 25, version 33, address 0xfec00000, GSI 0-23
>> Dez 28 23:03:30 archlinux kernel: IOAPIC[1]: apic_id 26, version 33, address 0xfec01000, GSI 24-55
>> Dez 28 23:03:30 archlinux kernel: ACPI: INT_SRC_OVR (bus 0 bus_irq 0 global_irq 2 dfl dfl)
>> Dez 28 23:03:30 archlinux kernel: ACPI: INT_SRC_OVR (bus 0 bus_irq 9 global_irq 9 low level)
>> Dez 28 23:03:30 archlinux kernel: ACPI: Using ACPI (MADT) for SMP configuration information
>> Dez 28 23:03:30 archlinux kernel: ACPI: HPET id: 0x10228201 base: 0xfed00000
>> Dez 28 23:03:30 archlinux kernel: e820: update [mem 0xb5b58000-0xb5baefff] System RAM ==> device reserved
>> Dez 28 23:03:30 archlinux kernel: CPU topo: Max. logical packages:   1
>> Dez 28 23:03:30 archlinux kernel: CPU topo: Max. logical nodes:      1
>> Dez 28 23:03:30 archlinux kernel: CPU topo: Num. nodes per package:  1
>> Dez 28 23:03:30 archlinux kernel: CPU topo: Max. logical dies:       1
>> Dez 28 23:03:30 archlinux kernel: CPU topo: Max. dies per package:   1
>> Dez 28 23:03:30 archlinux kernel: CPU topo: Max. threads per core:   2
>> Dez 28 23:03:30 archlinux kernel: CPU topo: Num. cores per package:    12
>> Dez 28 23:03:30 archlinux kernel: CPU topo: Num. threads per package:  24
>> Dez 28 23:03:30 archlinux kernel: CPU topo: Allowing 24 present CPUs plus 0 hotplug CPUs
>> Dez 28 23:03:30 archlinux kernel: PM: hibernation: Registered nosave memory: [mem 0x00000000-0x00000fff]
>> Dez 28 23:03:30 archlinux kernel: PM: hibernation: Registered nosave memory: [mem 0x000a0000-0x000fffff]
>> Dez 28 23:03:30 archlinux kernel: PM: hibernation: Registered nosave memory: [mem 0x09c3f000-0x09ffffff]
>> Dez 28 23:03:30 archlinux kernel: PM: hibernation: Registered nosave memory: [mem 0x0a200000-0x0a20dfff]
>> Dez 28 23:03:30 archlinux kernel: PM: hibernation: Registered nosave memory: [mem 0x0b000000-0x0b01ffff]
>> Dez 28 23:03:30 archlinux kernel: PM: hibernation: Registered nosave memory: [mem 0xb5b58000-0xb5baefff]
>> Dez 28 23:03:30 archlinux kernel: PM: hibernation: Registered nosave memory: [mem 0xb8058000-0xb8058fff]
>> Dez 28 23:03:30 archlinux kernel: PM: hibernation: Registered nosave memory: [mem 0xb9d69000-0xbddfefff]
>> Dez 28 23:03:30 archlinux kernel: PM: hibernation: Registered nosave memory: [mem 0xbf000000-0xffffffff]
>> Dez 28 23:03:30 archlinux kernel: [gap 0xc0000000-0xfe9fffff] available for PCI devices
>> Dez 28 23:03:30 archlinux kernel: Booting paravirtualized kernel on bare hardware
>> Dez 28 23:03:30 archlinux kernel: clocksource: refined-jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 1910969940391419 ns
>> Dez 28 23:03:30 archlinux kernel: Zone ranges:
>> Dez 28 23:03:30 archlinux kernel:   DMA      [mem 0x0000000000001000-0x0000000000ffffff]
>> Dez 28 23:03:30 archlinux kernel:   DMA32    [mem 0x0000000001000000-0x00000000ffffffff]
>> Dez 28 23:03:30 archlinux kernel:   Normal   [mem 0x0000000100000000-0x000000103f2fffff]
>> Dez 28 23:03:30 archlinux kernel:   Device   empty
>> Dez 28 23:03:30 archlinux kernel: Movable zone start for each node
>> Dez 28 23:03:30 archlinux kernel: Early memory node ranges
>> Dez 28 23:03:30 archlinux kernel:   node   0: [mem 0x0000000000001000-0x000000000009ffff]
>> Dez 28 23:03:30 archlinux kernel:   node   0: [mem 0x0000000000100000-0x0000000009c3efff]
>> Dez 28 23:03:30 archlinux kernel:   node   0: [mem 0x000000000a000000-0x000000000a1fffff]
>> Dez 28 23:03:30 archlinux kernel:   node   0: [mem 0x000000000a20e000-0x000000000affffff]
>> Dez 28 23:03:30 archlinux kernel:   node   0: [mem 0x000000000b020000-0x00000000b9d68fff]
>> Dez 28 23:03:30 archlinux kernel:   node   0: [mem 0x00000000bddff000-0x00000000beffffff]
>> Dez 28 23:03:30 archlinux kernel:   node   0: [mem 0x0000000100000000-0x000000103f2fffff]
>> Dez 28 23:03:30 archlinux kernel: Initmem setup node 0 [mem 0x0000000000001000-0x000000103f2fffff]
>> Dez 28 23:03:30 archlinux kernel: On node 0, zone DMA: 1 pages in unavailable ranges
>> Dez 28 23:03:30 archlinux kernel: On node 0, zone DMA: 96 pages in unavailable ranges
>> Dez 28 23:03:30 archlinux kernel: On node 0, zone DMA32: 961 pages in unavailable ranges
>> Dez 28 23:03:30 archlinux kernel: On node 0, zone DMA32: 14 pages in unavailable ranges
>> Dez 28 23:03:30 archlinux kernel: On node 0, zone DMA32: 32 pages in unavailable ranges
>> Dez 28 23:03:30 archlinux kernel: On node 0, zone DMA32: 16534 pages in unavailable ranges
>> Dez 28 23:03:30 archlinux kernel: On node 0, zone Normal: 4096 pages in unavailable ranges
>> Dez 28 23:03:30 archlinux kernel: On node 0, zone Normal: 3328 pages in unavailable ranges
>> Dez 28 23:03:30 archlinux kernel: setup_percpu: NR_CPUS:8192 nr_cpumask_bits:24 nr_cpu_ids:24 nr_node_ids:1
>> Dez 28 23:03:30 archlinux kernel: percpu: Embedded 65 pages/cpu s229376 r8192 d28672 u524288
>> Dez 28 23:03:30 archlinux kernel: pcpu-alloc: s229376 r8192 d28672 u524288 alloc=1*2097152
>> Dez 28 23:03:30 archlinux kernel: pcpu-alloc: [0] 00 01 02 03 [0] 04 05 06 07
>> Dez 28 23:03:30 archlinux kernel: pcpu-alloc: [0] 08 09 10 11 [0] 12 13 14 15
>> Dez 28 23:03:30 archlinux kernel: pcpu-alloc: [0] 16 17 18 19 [0] 20 21 22 23
>> Dez 28 23:03:30 archlinux kernel: Kernel command line: BOOT_IMAGE=/vmlinuz-linux-upstream root=/dev/mapper/nvme0n1p3-encrypted rw rd.luks.name=f57b6e73-6f79-41f3-b733-266aa9695b49=nvme0n1p3-encrypted loglevel=3 zswap.enabled=0 modprobe.blacklist=radeon mitigations=off
>> Dez 28 23:03:30 archlinux kernel: printk: log_buf_len individual max cpu contribution: 4096 bytes
>> Dez 28 23:03:30 archlinux kernel: printk: log_buf_len total cpu_extra contributions: 98304 bytes
>> Dez 28 23:03:30 archlinux kernel: printk: log_buf_len min size: 131072 bytes
>> Dez 28 23:03:30 archlinux kernel: printk: log buffer data + meta data: 262144 + 917504 = 1179648 bytes
>> Dez 28 23:03:30 archlinux kernel: printk: early log buf free: 115320(87%)
>> Dez 28 23:03:30 archlinux kernel: Dentry cache hash table entries: 8388608 (order: 14, 67108864 bytes, linear)
>> Dez 28 23:03:30 archlinux kernel: Inode-cache hash table entries: 4194304 (order: 13, 33554432 bytes, linear)
>> Dez 28 23:03:30 archlinux kernel: software IO TLB: area num 32.
>> Dez 28 23:03:30 archlinux kernel: Fallback order for Node 0: 0
>> Dez 28 23:03:30 archlinux kernel: Built 1 zonelists, mobility grouping on.  Total pages: 16752154
>> Dez 28 23:03:30 archlinux kernel: Policy zone: Normal
>> Dez 28 23:03:30 archlinux kernel: mem auto-init: stack:all(zero), heap alloc:on, heap free:off
>> Dez 28 23:03:30 archlinux kernel: SLUB: HWalign=64, Order=0-3, MinObjects=0, CPUs=24, Nodes=1
>> Dez 28 23:03:30 archlinux kernel: ftrace: allocating 58517 entries in 232 pages
>> Dez 28 23:03:30 archlinux kernel: ftrace: allocated 232 pages with 4 groups
>> Dez 28 23:03:30 archlinux kernel: Dynamic Preempt: full
>> Dez 28 23:03:30 archlinux kernel: rcu: Preemptible hierarchical RCU implementation.
>> Dez 28 23:03:30 archlinux kernel: rcu:         RCU restricting CPUs from NR_CPUS=8192 to nr_cpu_ids=24.
>> Dez 28 23:03:30 archlinux kernel: rcu:         RCU priority boosting: priority 1 delay 500 ms.
>> Dez 28 23:03:30 archlinux kernel:         Trampoline variant of Tasks RCU enabled.
>> Dez 28 23:03:30 archlinux kernel:         Rude variant of Tasks RCU enabled.
>> Dez 28 23:03:30 archlinux kernel:         Tracing variant of Tasks RCU enabled.
>> Dez 28 23:03:30 archlinux kernel: rcu: RCU calculated value of scheduler-enlistment delay is 100 jiffies.
>> Dez 28 23:03:30 archlinux kernel: rcu: Adjusting geometry for rcu_fanout_leaf=16, nr_cpu_ids=24
>> Dez 28 23:03:30 archlinux kernel: RCU Tasks: Setting shift to 5 and lim to 1 rcu_task_cb_adjust=1 rcu_task_cpu_ids=24.
>> Dez 28 23:03:30 archlinux kernel: RCU Tasks Rude: Setting shift to 5 and lim to 1 rcu_task_cb_adjust=1 rcu_task_cpu_ids=24.
>> Dez 28 23:03:30 archlinux kernel: NR_IRQS: 524544, nr_irqs: 1160, preallocated irqs: 16
>> Dez 28 23:03:30 archlinux kernel: rcu: srcu_init: Setting srcu_struct sizes based on contention.
>> Dez 28 23:03:30 archlinux kernel: clocksource: jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 1911260446275000 ns
>> Dez 28 23:03:30 archlinux kernel: kfence: initialized - using 2097152 bytes for 255 objects at 0x(____ptrval____)-0x(____ptrval____)
>> Dez 28 23:03:30 archlinux kernel: Console: colour dummy device 160x50
>> Dez 28 23:03:30 archlinux kernel: printk: legacy console [tty0] enabled
>> Dez 28 23:03:30 archlinux kernel: ACPI: Core revision 20260408
>> Dez 28 23:03:30 archlinux kernel: clocksource: hpet: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 133484873504 ns
>> Dez 28 23:03:30 archlinux kernel: APIC: Switch to symmetric I/O mode setup
>> Dez 28 23:03:30 archlinux kernel: AMD-Vi: Force device table to maximum size
>> Dez 28 23:03:30 archlinux kernel: AMD-Vi: ivrs, add hid:AMDI0020, uid:\_SB.FUR0, rdevid:0xa0
>> Dez 28 23:03:30 archlinux kernel: AMD-Vi: ivrs, add hid:AMDI0020, uid:\_SB.FUR1, rdevid:0xa0
>> Dez 28 23:03:30 archlinux kernel: AMD-Vi: ivrs, add hid:AMDI0020, uid:\_SB.FUR2, rdevid:0xa0
>> Dez 28 23:03:30 archlinux kernel: AMD-Vi: ivrs, add hid:AMDI0020, uid:\_SB.FUR3, rdevid:0xa0
>> Dez 28 23:03:30 archlinux kernel: AMD-Vi: Using global IVHD EFR:0x0, EFR2:0x0
>> Dez 28 23:03:30 archlinux kernel: x2apic: IRQ remapping doesn't support X2APIC mode
>> Dez 28 23:03:30 archlinux kernel: ..TIMER: vector=0x30 apic1=0 pin1=2 apic2=-1 pin2=-1
>> Dez 28 23:03:30 archlinux kernel: clocksource: tsc-early: mask: 0xffffffffffffffff max_cycles: 0x6a76838c49b, max_idle_ns: 881590639967 ns
>> Dez 28 23:03:30 archlinux kernel: Calibrating delay loop (skipped), value calculated using timer frequency.. 7385.86 BogoMIPS (lpj=3692933)
>> Dez 28 23:03:30 archlinux kernel: x86/cpu: User Mode Instruction Prevention (UMIP) activated
>> Dez 28 23:03:30 archlinux kernel: LVT offset 1 assigned for vector 0xf9
>> Dez 28 23:03:30 archlinux kernel: LVT offset 2 assigned for vector 0xf4
>> Dez 28 23:03:30 archlinux kernel: Last level iTLB entries: 4KB 512, 2MB 512, 4MB 256
>> Dez 28 23:03:30 archlinux kernel: Last level dTLB entries: 4KB 2048, 2MB 2048, 4MB 1024, 1GB 0
>> Dez 28 23:03:30 archlinux kernel: process: using mwait in idle threads
>> Dez 28 23:03:30 archlinux kernel: mitigations: Enabled attack vectors: SMT mitigations: off
>> Dez 28 23:03:30 archlinux kernel: Speculative Store Bypass: Vulnerable
>> Dez 28 23:03:30 archlinux kernel: Spectre V2 : Vulnerable
>> Dez 28 23:03:30 archlinux kernel: Spectre V2 : User space: Vulnerable
>> Dez 28 23:03:30 archlinux kernel: Speculative Return Stack Overflow: Vulnerable
>> Dez 28 23:03:30 archlinux kernel: VMSCAPE: Vulnerable
>> Dez 28 23:03:30 archlinux kernel: Spectre V1 : Vulnerable: __user pointer sanitization and usercopy barriers only; no swapgs barriers
>> Dez 28 23:03:30 archlinux kernel: x86/fpu: Supporting XSAVE feature 0x001: 'x87 floating point registers'
>> Dez 28 23:03:30 archlinux kernel: x86/fpu: Supporting XSAVE feature 0x002: 'SSE registers'
>> Dez 28 23:03:30 archlinux kernel: x86/fpu: Supporting XSAVE feature 0x004: 'AVX registers'
>> Dez 28 23:03:30 archlinux kernel: x86/fpu: Supporting XSAVE feature 0x200: 'Protection Keys User registers'
>> Dez 28 23:03:30 archlinux kernel: x86/fpu: Supporting XSAVE feature 0x800: 'Control-flow User registers'
>> Dez 28 23:03:30 archlinux kernel: x86/fpu: Supporting XSAVE feature 0x1000: 'Control-flow Kernel registers (KVM only)'
>> Dez 28 23:03:30 archlinux kernel: x86/fpu: xstate_offset[2]:  576, xstate_sizes[2]:  256
>> Dez 28 23:03:30 archlinux kernel: x86/fpu: xstate_offset[9]:  832, xstate_sizes[9]:    8
>> Dez 28 23:03:30 archlinux kernel: x86/fpu: xstate_offset[11]:  840, xstate_sizes[11]:   16
>> Dez 28 23:03:30 archlinux kernel: x86/fpu: xstate_offset[12]:  856, xstate_sizes[12]:   24
>> Dez 28 23:03:30 archlinux kernel: x86/fpu: Enabled xstate features 0x1a07, context size is 880 bytes, using 'compacted' format.
>> Dez 28 23:03:30 archlinux kernel: pid_max: default: 32768 minimum: 301
>> Dez 28 23:03:30 archlinux kernel: landlock: Up and running.
>> Dez 28 23:03:30 archlinux kernel: Yama: becoming mindful.
>> Dez 28 23:03:30 archlinux kernel: LSM support for eBPF active
>> Dez 28 23:03:30 archlinux kernel: VFS: Disk quotas dquot_6.6.0
>> Dez 28 23:03:30 archlinux kernel: VFS: Dquot-cache hash table entries: 512 (4096 bytes)
>> Dez 28 23:03:30 archlinux kernel: Mount-cache hash table entries: 131072 (order: 8, 1048576 bytes, linear)
>> Dez 28 23:03:30 archlinux kernel: Mountpoint-cache hash table entries: 131072 (order: 8, 1048576 bytes, linear)
>> Dez 28 23:03:30 archlinux kernel: VFS: Finished mounting rootfs on nullfs
>> Dez 28 23:03:30 archlinux kernel: smpboot: CPU0: AMD Ryzen 9 5900X 12-Core Processor (family: 0x19, model: 0x21, stepping: 0x2)
>> Dez 28 23:03:30 archlinux kernel: Performance Events: Fam17h+ core perfctr, AMD PMU driver.
>> Dez 28 23:03:30 archlinux kernel: ... version:                   0
>> Dez 28 23:03:30 archlinux kernel: ... bit width:                 48
>> Dez 28 23:03:30 archlinux kernel: ... generic counters:          6
>> Dez 28 23:03:30 archlinux kernel: ... generic bitmap:            000000000000003f
>> Dez 28 23:03:30 archlinux kernel: ... fixed-purpose counters:    0
>> Dez 28 23:03:30 archlinux kernel: ... fixed-purpose bitmap:      0000000000000000
>> Dez 28 23:03:30 archlinux kernel: ... value mask:                0000ffffffffffff
>> Dez 28 23:03:30 archlinux kernel: ... max period:                00007fffffffffff
>> Dez 28 23:03:30 archlinux kernel: ... global_ctrl mask:          000000000000003f
>> Dez 28 23:03:30 archlinux kernel: signal: max sigframe size: 3376
>> Dez 28 23:03:30 archlinux kernel: rcu: Hierarchical SRCU implementation.
>> Dez 28 23:03:30 archlinux kernel: rcu:         Max phase no-delay instances is 400.
>> Dez 28 23:03:30 archlinux kernel: Timer migration: 2 hierarchy levels; 8 children per group; 2 crossnode level
>> Dez 28 23:03:30 archlinux kernel: MCE: In-kernel MCE decoding enabled.
>> Dez 28 23:03:30 archlinux kernel: NMI watchdog: Enabled. Permanently consumes one hw-PMU counter.
>> Dez 28 23:03:30 archlinux kernel: smp: Bringing up secondary CPUs ...
>> Dez 28 23:03:30 archlinux kernel: smpboot: x86: Booting SMP configuration:
>> Dez 28 23:03:30 archlinux kernel: .... node  #0, CPUs:        #1  #2  #3  #4  #5  #6  #7  #8  #9 #10 #11 #12 #13 #14 #15 #16 #17 #18 #19 #20 #21 #22 #23
>> Dez 28 23:03:30 archlinux kernel: smp: Brought up 1 node, 24 CPUs
>> Dez 28 23:03:30 archlinux kernel: smpboot: Total of 24 processors activated (177260.78 BogoMIPS)
>> Dez 28 23:03:30 archlinux kernel: Memory: 65583552K/67008616K available (21975K kernel code, 2955K rwdata, 16700K rodata, 4944K init, 5296K bss, 1392388K reserved, 0K cma-reserved)
>> Dez 28 23:03:30 archlinux kernel: devtmpfs: initialized
>> Dez 28 23:03:30 archlinux kernel: x86/mm: Memory block size: 2048MB
>> Dez 28 23:03:30 archlinux kernel: ACPI: PM: Registering ACPI NVS region [mem 0x0a200000-0x0a20dfff] (57344 bytes)
>> Dez 28 23:03:30 archlinux kernel: ACPI: PM: Registering ACPI NVS region [mem 0xbc976000-0xbd066fff] (7278592 bytes)
>> Dez 28 23:03:30 archlinux kernel: posixtimers hash table entries: 16384 (order: 6, 262144 bytes, linear)
>> Dez 28 23:03:30 archlinux kernel: futex hash table entries: 8192 (524288 bytes on 1 NUMA nodes, total 512 KiB, linear).
>> Dez 28 23:03:30 archlinux kernel: xor: automatically using best checksumming function   avx
>> Dez 28 23:03:30 archlinux kernel: PM: RTC time: 22:03:27, date: 2026-12-28
>> Dez 28 23:03:30 archlinux kernel: NET: Registered PF_NETLINK/PF_ROUTE protocol family
>> Dez 28 23:03:30 archlinux kernel: DMA: preallocated 4096 KiB GFP_KERNEL pool for atomic allocations
>> Dez 28 23:03:30 archlinux kernel: DMA: preallocated 4096 KiB GFP_KERNEL|GFP_DMA pool for atomic allocations
>> Dez 28 23:03:30 archlinux kernel: DMA: preallocated 4096 KiB GFP_KERNEL|GFP_DMA32 pool for atomic allocations
>> Dez 28 23:03:30 archlinux kernel: audit: initializing netlink subsys (disabled)
>> Dez 28 23:03:30 archlinux kernel: audit: type=2000 audit(1798495407.160:1): state=initialized audit_enabled=0 res=1
>> Dez 28 23:03:30 archlinux kernel: thermal_sys: Registered thermal governor 'fair_share'
>> Dez 28 23:03:30 archlinux kernel: thermal_sys: Registered thermal governor 'bang_bang'
>> Dez 28 23:03:30 archlinux kernel: thermal_sys: Registered thermal governor 'step_wise'
>> Dez 28 23:03:30 archlinux kernel: thermal_sys: Registered thermal governor 'user_space'
>> Dez 28 23:03:30 archlinux kernel: thermal_sys: Registered thermal governor 'power_allocator'
>> Dez 28 23:03:30 archlinux kernel: cpuidle: using governor ladder
>> Dez 28 23:03:30 archlinux kernel: cpuidle: using governor menu
>> Dez 28 23:03:30 archlinux kernel: Detected 1 PCC Subspaces
>> Dez 28 23:03:30 archlinux kernel: Registering PCC driver as Mailbox controller
>> Dez 28 23:03:30 archlinux kernel: efi: Freeing EFI boot services memory: 92084K
>> Dez 28 23:03:30 archlinux kernel: acpiphp: ACPI Hot Plug PCI Controller Driver version: 0.5
>> Dez 28 23:03:30 archlinux kernel: PCI: ECAM [mem 0xf0000000-0xf7ffffff] (base 0xf0000000) for domain 0000 [bus 00-7f]
>> Dez 28 23:03:30 archlinux kernel: PCI: Using configuration type 1 for base access
>> Dez 28 23:03:30 archlinux kernel: virt/tdx: TDX not supported by the host platform
>> Dez 28 23:03:30 archlinux kernel: kprobes: kprobe jump-optimization is enabled. All kprobes are optimized if possible.
>> Dez 28 23:03:30 archlinux kernel: HugeTLB: registered 1.00 GiB page size, pre-allocated 0 pages
>> Dez 28 23:03:30 archlinux kernel: HugeTLB: 16380 KiB vmemmap can be freed for a 1.00 GiB page
>> Dez 28 23:03:30 archlinux kernel: HugeTLB: registered 2.00 MiB page size, pre-allocated 0 pages
>> Dez 28 23:03:30 archlinux kernel: HugeTLB: 28 KiB vmemmap can be freed for a 2.00 MiB page
>> Dez 28 23:03:30 archlinux kernel: raid6: using avx2x2 recovery algorithm
>> Dez 28 23:03:30 archlinux kernel: ACPI: Added _OSI(Module Device)
>> Dez 28 23:03:30 archlinux kernel: ACPI: Added _OSI(Processor Device)
>> Dez 28 23:03:30 archlinux kernel: ACPI: Added _OSI(Processor Aggregator Device)
>> Dez 28 23:03:30 archlinux kernel: ACPI: 12 ACPI AML tables successfully acquired and loaded
>> Dez 28 23:03:30 archlinux kernel: ACPI: [Firmware Bug]: BIOS _OSI(Linux) query ignored
>> Dez 28 23:03:30 archlinux kernel: ACPI: \_SB_: platform _OSC: OS support mask [006a7efe]
>> Dez 28 23:03:30 archlinux kernel: ACPI: Interpreter enabled
>> Dez 28 23:03:30 archlinux kernel: ACPI: PM: (supports S0 S3 S4 S5)
>> Dez 28 23:03:30 archlinux kernel: ACPI: Using IOAPIC for interrupt routing
>> Dez 28 23:03:30 archlinux kernel: PCI: Using host bridge windows from ACPI; if necessary, use "pci=nocrs" and report a bug
>> Dez 28 23:03:30 archlinux kernel: PCI: Ignoring E820 reservations for host bridge windows
>> Dez 28 23:03:30 archlinux kernel: ACPI: Enabled 8 GPEs in block 00 to 1F
>> Dez 28 23:03:30 archlinux kernel: ACPI: PCI Root Bridge [PCI0] (domain 0000 [bus 00-ff])
>> Dez 28 23:03:30 archlinux kernel: acpi PNP0A08:00: _OSC: OS supports [ExtendedConfig ASPM ClockPM Segments MSI EDR HPX-Type3]
>> Dez 28 23:03:30 archlinux kernel: acpi PNP0A08:00: _OSC: OS now controls [PCIeHotplug SHPCHotplug PME AER PCIeCapability LTR DPC]
>> Dez 28 23:03:30 archlinux kernel: acpi PNP0A08:00: [Firmware Info]: ECAM [mem 0xf0000000-0xf7ffffff] for domain 0000 [bus 00-7f] only partially covers this bridge
>> Dez 28 23:03:30 archlinux kernel: PCI host bridge to bus 0000:00
>> Dez 28 23:03:30 archlinux kernel: pci_bus 0000:00: root bus resource [io  0x0000-0x03af window]
>> Dez 28 23:03:30 archlinux kernel: pci_bus 0000:00: root bus resource [io  0x03e0-0x0cf7 window]
>> Dez 28 23:03:30 archlinux kernel: pci_bus 0000:00: root bus resource [io  0x03b0-0x03df window]
>> Dez 28 23:03:30 archlinux kernel: pci_bus 0000:00: root bus resource [io  0x0d00-0xffff window]
>> Dez 28 23:03:30 archlinux kernel: pci_bus 0000:00: root bus resource [mem 0x000a0000-0x000dffff window]
>> Dez 28 23:03:30 archlinux kernel: pci_bus 0000:00: root bus resource [mem 0xc0000000-0xfec2ffff window]
>> Dez 28 23:03:30 archlinux kernel: pci_bus 0000:00: root bus resource [mem 0xfee00000-0xffffffff window]
>> Dez 28 23:03:30 archlinux kernel: pci_bus 0000:00: root bus resource [bus 00-ff]
>> Dez 28 23:03:30 archlinux kernel: acpi PNP0A08:00: OS native features: SHPCHotplug+ PCIeHotplug+ PME+ AER+ DPC+ LTR+
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:00.0: [1022:1480] type 00 class 0x060000 conventional PCI endpoint
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:00.2: [1022:1481] type 00 class 0x080600 conventional PCI endpoint
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:01.0: [1022:1482] type 00 class 0x060000 conventional PCI endpoint
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:01.1: [1022:1483] type 01 class 0x060400 PCIe Root Port
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:01.1: PCI bridge to [bus 01]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:01.1:   bridge window [mem 0xfcf00000-0xfcffffff]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:01.1: PME# supported from D0 D3hot D3cold
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:01.2: [1022:1483] type 01 class 0x060400 PCIe Root Port
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:01.2: PCI bridge to [bus 02-05]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:01.2:   bridge window [io  0xf000-0xffff]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:01.2:   bridge window [mem 0xfcb00000-0xfcdfffff]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:01.2: enabling Extended Tags
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:01.2: PME# supported from D0 D3hot D3cold
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:02.0: [1022:1482] type 00 class 0x060000 conventional PCI endpoint
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:03.0: [1022:1482] type 00 class 0x060000 conventional PCI endpoint
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:03.1: [1022:1483] type 01 class 0x060400 PCIe Root Port
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:03.1: PCI bridge to [bus 06]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:03.1:   bridge window [io  0xe000-0xefff]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:03.1:   bridge window [mem 0xfce00000-0xfcefffff]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:03.1:   bridge window [mem 0xe0000000-0xefffffff 64bit pref]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:03.1: PME# supported from D0 D3hot D3cold
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:04.0: [1022:1482] type 00 class 0x060000 conventional PCI endpoint
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:05.0: [1022:1482] type 00 class 0x060000 conventional PCI endpoint
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:07.0: [1022:1482] type 00 class 0x060000 conventional PCI endpoint
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:07.1: [1022:1484] type 01 class 0x060400 PCIe Root Port
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:07.1: PCI bridge to [bus 07]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:07.1: enabling Extended Tags
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:07.1: PME# supported from D0 D3hot D3cold
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:08.0: [1022:1482] type 00 class 0x060000 conventional PCI endpoint
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:08.1: [1022:1484] type 01 class 0x060400 PCIe Root Port
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:08.1: PCI bridge to [bus 08]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:08.1:   bridge window [mem 0xfc800000-0xfcafffff]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:08.1: enabling Extended Tags
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:08.1: PME# supported from D0 D3hot D3cold
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:14.0: [1022:790b] type 00 class 0x0c0500 conventional PCI endpoint
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:14.3: [1022:790e] type 00 class 0x060100 conventional PCI endpoint
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:18.0: [1022:1440] type 00 class 0x060000 conventional PCI endpoint
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:18.1: [1022:1441] type 00 class 0x060000 conventional PCI endpoint
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:18.2: [1022:1442] type 00 class 0x060000 conventional PCI endpoint
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:18.3: [1022:1443] type 00 class 0x060000 conventional PCI endpoint
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:18.4: [1022:1444] type 00 class 0x060000 conventional PCI endpoint
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:18.5: [1022:1445] type 00 class 0x060000 conventional PCI endpoint
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:18.6: [1022:1446] type 00 class 0x060000 conventional PCI endpoint
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:18.7: [1022:1447] type 00 class 0x060000 conventional PCI endpoint
>> Dez 28 23:03:30 archlinux kernel: pci 0000:01:00.0: [144d:a80a] type 00 class 0x010802 PCIe Endpoint
>> Dez 28 23:03:30 archlinux kernel: pci 0000:01:00.0: BAR 0 [mem 0xfcf00000-0xfcf03fff 64bit]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:01.1: PCI bridge to [bus 01]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:02:00.0: [1022:43ee] type 00 class 0x0c0330 PCIe Legacy Endpoint
>> Dez 28 23:03:30 archlinux kernel: pci 0000:02:00.0: BAR 0 [mem 0xfcda0000-0xfcda7fff 64bit]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:02:00.0: enabling Extended Tags
>> Dez 28 23:03:30 archlinux kernel: pci 0000:02:00.0: PME# supported from D3hot D3cold
>> Dez 28 23:03:30 archlinux kernel: pci 0000:02:00.1: [1022:43eb] type 00 class 0x010601 PCIe Legacy Endpoint
>> Dez 28 23:03:30 archlinux kernel: pci 0000:02:00.1: BAR 5 [mem 0xfcd80000-0xfcd9ffff]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:02:00.1: ROM [mem 0xfcd00000-0xfcd7ffff pref]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:02:00.1: enabling Extended Tags
>> Dez 28 23:03:30 archlinux kernel: pci 0000:02:00.1: PME# supported from D3hot D3cold
>> Dez 28 23:03:30 archlinux kernel: pci 0000:02:00.2: [1022:43e9] type 01 class 0x060400 PCIe Switch Upstream Port
>> Dez 28 23:03:30 archlinux kernel: pci 0000:02:00.2: PCI bridge to [bus 03-05]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:02:00.2:   bridge window [io  0xf000-0xffff]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:02:00.2:   bridge window [mem 0xfcb00000-0xfccfffff]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:02:00.2: enabling Extended Tags
>> Dez 28 23:03:30 archlinux kernel: pci 0000:02:00.2: PME# supported from D3hot D3cold
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:01.2: PCI bridge to [bus 02-05]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:03:08.0: [1022:43ea] type 01 class 0x060400 PCIe Switch Downstream Port
>> Dez 28 23:03:30 archlinux kernel: pci 0000:03:08.0: PCI bridge to [bus 04]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:03:08.0:   bridge window [io  0xf000-0xffff]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:03:08.0:   bridge window [mem 0xfcc00000-0xfccfffff]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:03:08.0: enabling Extended Tags
>> Dez 28 23:03:30 archlinux kernel: pci 0000:03:08.0: PME# supported from D3hot D3cold
>> Dez 28 23:03:30 archlinux kernel: pci 0000:03:09.0: [1022:43ea] type 01 class 0x060400 PCIe Switch Downstream Port
>> Dez 28 23:03:30 archlinux kernel: pci 0000:03:09.0: PCI bridge to [bus 05]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:03:09.0:   bridge window [mem 0xfcb00000-0xfcbfffff]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:03:09.0: enabling Extended Tags
>> Dez 28 23:03:30 archlinux kernel: pci 0000:03:09.0: PME# supported from D3hot D3cold
>> Dez 28 23:03:30 archlinux kernel: pci 0000:02:00.2: PCI bridge to [bus 03-05]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:04:00.0: [10ec:8125] type 00 class 0x020000 PCIe Endpoint
>> Dez 28 23:03:30 archlinux kernel: pci 0000:04:00.0: BAR 0 [io  0xf000-0xf0ff]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:04:00.0: BAR 2 [mem 0xfcc00000-0xfcc0ffff 64bit]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:04:00.0: BAR 4 [mem 0xfcc10000-0xfcc13fff 64bit]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:04:00.0: supports D1 D2
>> Dez 28 23:03:30 archlinux kernel: pci 0000:04:00.0: PME# supported from D0 D1 D2 D3hot D3cold
>> Dez 28 23:03:30 archlinux kernel: pci 0000:03:08.0: PCI bridge to [bus 04]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:05:00.0: [8086:2723] type 00 class 0x028000 PCIe Endpoint
>> Dez 28 23:03:30 archlinux kernel: pci 0000:05:00.0: BAR 0 [mem 0xfcb00000-0xfcb03fff 64bit]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:05:00.0: PME# supported from D0 D3hot D3cold
>> Dez 28 23:03:30 archlinux kernel: pci 0000:03:09.0: PCI bridge to [bus 05]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:06:00.0: [1002:6819] type 00 class 0x030000 PCIe Legacy Endpoint
>> Dez 28 23:03:30 archlinux kernel: pci 0000:06:00.0: BAR 0 [mem 0xe0000000-0xefffffff 64bit pref]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:06:00.0: BAR 2 [mem 0xfce00000-0xfce3ffff 64bit]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:06:00.0: BAR 4 [io  0xe000-0xe0ff]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:06:00.0: ROM [mem 0xfce40000-0xfce5ffff pref]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:06:00.0: Video device with shadowed ROM at [mem 0x000c0000-0x000dffff]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:06:00.0: supports D1 D2
>> Dez 28 23:03:30 archlinux kernel: pci 0000:06:00.0: PME# supported from D1 D2 D3hot
>> Dez 28 23:03:30 archlinux kernel: pci 0000:06:00.1: [1002:aab0] type 00 class 0x040300 PCIe Legacy Endpoint
>> Dez 28 23:03:30 archlinux kernel: pci 0000:06:00.1: BAR 0 [mem 0xfce60000-0xfce63fff 64bit]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:06:00.1: supports D1 D2
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:03.1: PCI bridge to [bus 06]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:07:00.0: [1022:148a] type 00 class 0x130000 PCIe Endpoint
>> Dez 28 23:03:30 archlinux kernel: pci 0000:07:00.0: enabling Extended Tags
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:07.1: PCI bridge to [bus 07]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:08:00.0: [1022:1485] type 00 class 0x130000 PCIe Endpoint
>> Dez 28 23:03:30 archlinux kernel: pci 0000:08:00.0: enabling Extended Tags
>> Dez 28 23:03:30 archlinux kernel: pci 0000:08:00.1: [1022:1486] type 00 class 0x108000 PCIe Endpoint
>> Dez 28 23:03:30 archlinux kernel: pci 0000:08:00.1: BAR 2 [mem 0xfc900000-0xfc9fffff]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:08:00.1: BAR 5 [mem 0xfca08000-0xfca09fff]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:08:00.1: enabling Extended Tags
>> Dez 28 23:03:30 archlinux kernel: pci 0000:08:00.3: [1022:149c] type 00 class 0x0c0330 PCIe Endpoint
>> Dez 28 23:03:30 archlinux kernel: pci 0000:08:00.3: BAR 0 [mem 0xfc800000-0xfc8fffff 64bit]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:08:00.3: enabling Extended Tags
>> Dez 28 23:03:30 archlinux kernel: pci 0000:08:00.3: PME# supported from D0 D3hot D3cold
>> Dez 28 23:03:30 archlinux kernel: pci 0000:08:00.4: [1022:1487] type 00 class 0x040300 PCIe Endpoint
>> Dez 28 23:03:30 archlinux kernel: pci 0000:08:00.4: BAR 0 [mem 0xfca00000-0xfca07fff]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:08:00.4: enabling Extended Tags
>> Dez 28 23:03:30 archlinux kernel: pci 0000:08:00.4: PME# supported from D0 D3hot D3cold
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:08.1: PCI bridge to [bus 08]
>> Dez 28 23:03:30 archlinux kernel: ACPI: PCI: Interrupt link LNKA configured for IRQ 0
>> Dez 28 23:03:30 archlinux kernel: ACPI: PCI: Interrupt link LNKB configured for IRQ 0
>> Dez 28 23:03:30 archlinux kernel: ACPI: PCI: Interrupt link LNKC configured for IRQ 0
>> Dez 28 23:03:30 archlinux kernel: ACPI: PCI: Interrupt link LNKD configured for IRQ 0
>> Dez 28 23:03:30 archlinux kernel: ACPI: PCI: Interrupt link LNKE configured for IRQ 0
>> Dez 28 23:03:30 archlinux kernel: ACPI: PCI: Interrupt link LNKF configured for IRQ 0
>> Dez 28 23:03:30 archlinux kernel: ACPI: PCI: Interrupt link LNKG configured for IRQ 0
>> Dez 28 23:03:30 archlinux kernel: ACPI: PCI: Interrupt link LNKH configured for IRQ 0
>> Dez 28 23:03:30 archlinux kernel: iommu: Default domain type: Translated
>> Dez 28 23:03:30 archlinux kernel: iommu: DMA domain TLB invalidation policy: lazy mode
>> Dez 28 23:03:30 archlinux kernel: SCSI subsystem initialized
>> Dez 28 23:03:30 archlinux kernel: libata version 3.00 loaded.
>> Dez 28 23:03:30 archlinux kernel: ACPI: bus type USB registered
>> Dez 28 23:03:30 archlinux kernel: usbcore: registered new interface driver usbfs
>> Dez 28 23:03:30 archlinux kernel: usbcore: registered new interface driver hub
>> Dez 28 23:03:30 archlinux kernel: usbcore: registered new device driver usb
>> Dez 28 23:03:30 archlinux kernel: EDAC MC: Ver: 3.0.0
>> Dez 28 23:03:30 archlinux kernel: efivars: Registered efivars operations
>> Dez 28 23:03:30 archlinux kernel: NetLabel: Initializing
>> Dez 28 23:03:30 archlinux kernel: NetLabel:  domain hash size = 128
>> Dez 28 23:03:30 archlinux kernel: NetLabel:  protocols = UNLABELED CIPSOv4 CALIPSO
>> Dez 28 23:03:30 archlinux kernel: NetLabel:  unlabeled traffic allowed by default
>> Dez 28 23:03:30 archlinux kernel: mctp: management component transport protocol core
>> Dez 28 23:03:30 archlinux kernel: NET: Registered PF_MCTP protocol family
>> Dez 28 23:03:30 archlinux kernel: PCI: Using ACPI for IRQ routing
>> Dez 28 23:03:30 archlinux kernel: PCI: pci_cache_line_size set to 64 bytes
>> Dez 28 23:03:30 archlinux kernel: e820: register RAM buffer resource [mem 0x09c3f000-0x0bffffff]
>> Dez 28 23:03:30 archlinux kernel: e820: register RAM buffer resource [mem 0x0a200000-0x0bffffff]
>> Dez 28 23:03:30 archlinux kernel: e820: register RAM buffer resource [mem 0x0b000000-0x0bffffff]
>> Dez 28 23:03:30 archlinux kernel: e820: register RAM buffer resource [mem 0xb5b58000-0xb7ffffff]
>> Dez 28 23:03:30 archlinux kernel: e820: register RAM buffer resource [mem 0xb8058000-0xbbffffff]
>> Dez 28 23:03:30 archlinux kernel: e820: register RAM buffer resource [mem 0xb9d69000-0xbbffffff]
>> Dez 28 23:03:30 archlinux kernel: e820: register RAM buffer resource [mem 0xbf000000-0xbfffffff]
>> Dez 28 23:03:30 archlinux kernel: e820: register RAM buffer resource [mem 0x103f300000-0x103fffffff]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:06:00.0: vgaarb: setting as boot VGA device
>> Dez 28 23:03:30 archlinux kernel: pci 0000:06:00.0: vgaarb: bridge control possible
>> Dez 28 23:03:30 archlinux kernel: pci 0000:06:00.0: vgaarb: VGA device added: decodes=io+mem,owns=io+mem,locks=none
>> Dez 28 23:03:30 archlinux kernel: vgaarb: loaded
>> Dez 28 23:03:30 archlinux kernel: hpet0: at MMIO 0xfed00000, IRQs 2, 8, 0
>> Dez 28 23:03:30 archlinux kernel: hpet0: 3 comparators, 32-bit 14.318180 MHz counter
>> Dez 28 23:03:30 archlinux kernel: clocksource: Switched to clocksource tsc-early
>> Dez 28 23:03:30 archlinux kernel: acpi PNP0C01:00: Reserved [mem 0xf0000000-0xf7ffffff]
>> Dez 28 23:03:30 archlinux kernel: acpi PNP0C02:00: Reserved [mem 0xfeb80000-0xfebfffff]
>> Dez 28 23:03:30 archlinux kernel: acpi PNP0C02:01: Reserved [mem 0xfd200000-0xfd2fffff]
>> Dez 28 23:03:30 archlinux kernel: acpi PNP0C02:02: Reserved [io  0x0a00-0x0a2f]
>> Dez 28 23:03:30 archlinux kernel: acpi PNP0C02:02: Reserved [io  0x0a30-0x0a3f]
>> Dez 28 23:03:30 archlinux kernel: acpi PNP0C02:02: Reserved [io  0x0a40-0x0a4f]
>> Dez 28 23:03:30 archlinux kernel: acpi PNP0C02:02: Reserved [mem 0xfe000000-0xfe00ffff]
>> Dez 28 23:03:30 archlinux kernel: acpi PNP0C02:03: Skipped [io  0x0010-0x001f]
>> Dez 28 23:03:30 archlinux kernel: acpi PNP0C02:03: Skipped [io  0x0022-0x003f]
>> Dez 28 23:03:30 archlinux kernel: acpi PNP0C02:03: Skipped [io  0x0063]
>> Dez 28 23:03:30 archlinux kernel: acpi PNP0C02:03: Skipped [io  0x0065]
>> Dez 28 23:03:30 archlinux kernel: acpi PNP0C02:03: Skipped [io  0x0067-0x006f]
>> Dez 28 23:03:30 archlinux kernel: acpi PNP0C02:03: Skipped [io  0x0072-0x007f]
>> Dez 28 23:03:30 archlinux kernel: acpi PNP0C02:03: Skipped [io  0x0080]
>> Dez 28 23:03:30 archlinux kernel: acpi PNP0C02:03: Skipped [io  0x0084-0x0086]
>> Dez 28 23:03:30 archlinux kernel: acpi PNP0C02:03: Skipped [io  0x0088]
>> Dez 28 23:03:30 archlinux kernel: acpi PNP0C02:03: Skipped [io  0x008c-0x008e]
>> Dez 28 23:03:30 archlinux kernel: acpi PNP0C02:03: Skipped [io  0x0090-0x009f]
>> Dez 28 23:03:30 archlinux kernel: acpi PNP0C02:03: Skipped [io  0x00a2-0x00bf]
>> Dez 28 23:03:30 archlinux kernel: acpi PNP0C02:03: Skipped [io  0x00b1]
>> Dez 28 23:03:30 archlinux kernel: acpi PNP0C02:03: Skipped [io  0x00e0-0x00ef]
>> Dez 28 23:03:30 archlinux kernel: acpi PNP0C02:03: Reserved [io  0x04d0-0x04d1]
>> Dez 28 23:03:30 archlinux kernel: acpi PNP0C02:03: Reserved [io  0x040b]
>> Dez 28 23:03:30 archlinux kernel: acpi PNP0C02:03: Reserved [io  0x04d6]
>> Dez 28 23:03:30 archlinux kernel: acpi PNP0C02:03: Reserved [io  0x0c00-0x0c01]
>> Dez 28 23:03:30 archlinux kernel: acpi PNP0C02:03: Reserved [io  0x0c14]
>> Dez 28 23:03:30 archlinux kernel: acpi PNP0C02:03: Reserved [io  0x0c50-0x0c51]
>> Dez 28 23:03:30 archlinux kernel: acpi PNP0C02:03: Reserved [io  0x0c52]
>> Dez 28 23:03:30 archlinux kernel: acpi PNP0C02:03: Reserved [io  0x0c6c]
>> Dez 28 23:03:30 archlinux kernel: acpi PNP0C02:03: Reserved [io  0x0c6f]
>> Dez 28 23:03:30 archlinux kernel: acpi PNP0C02:03: Reserved [io  0x0cd8-0x0cdf]
>> Dez 28 23:03:30 archlinux kernel: acpi PNP0C02:03: Reserved [io  0x0800-0x089f]
>> Dez 28 23:03:30 archlinux kernel: acpi PNP0C02:03: Reserved [io  0x0b00-0x0b0f]
>> Dez 28 23:03:30 archlinux kernel: acpi PNP0C02:03: Reserved [io  0x0b20-0x0b3f]
>> Dez 28 23:03:30 archlinux kernel: acpi PNP0C02:03: Reserved [io  0x0900-0x090f]
>> Dez 28 23:03:30 archlinux kernel: acpi PNP0C02:03: Reserved [io  0x0910-0x091f]
>> Dez 28 23:03:30 archlinux kernel: acpi PNP0C02:03: Could not reserve [mem 0xfec00000-0xfec00fff]
>> Dez 28 23:03:30 archlinux kernel: acpi PNP0C02:03: Could not reserve [mem 0xfec01000-0xfec01fff]
>> Dez 28 23:03:30 archlinux kernel: acpi PNP0C02:03: Reserved [mem 0xfedc0000-0xfedc0fff]
>> Dez 28 23:03:30 archlinux kernel: acpi PNP0C02:03: Reserved [mem 0xfee00000-0xfee00fff]
>> Dez 28 23:03:30 archlinux kernel: acpi PNP0C02:03: Could not reserve [mem 0xfed80000-0xfed8ffff]
>> Dez 28 23:03:30 archlinux kernel: acpi PNP0C02:03: Reserved [mem 0xfec10000-0xfec10fff]
>> Dez 28 23:03:30 archlinux kernel: acpi PNP0C02:03: Reserved [mem 0xff000000-0xffffffff]
>> Dez 28 23:03:30 archlinux kernel: pnp: PnP ACPI init
>> Dez 28 23:03:30 archlinux kernel: pnp: PnP ACPI: found 0 devices
>> Dez 28 23:03:30 archlinux kernel: clocksource: acpi_pm: mask: 0xffffff max_cycles: 0xffffff, max_idle_ns: 2085701024 ns
>> Dez 28 23:03:30 archlinux kernel: NET: Registered PF_INET protocol family
>> Dez 28 23:03:30 archlinux kernel: IP idents hash table entries: 262144 (order: 9, 2097152 bytes, linear)
>> Dez 28 23:03:30 archlinux kernel: tcp_listen_portaddr_hash hash table entries: 32768 (order: 7, 524288 bytes, linear)
>> Dez 28 23:03:30 archlinux kernel: Table-perturb hash table entries: 65536 (order: 6, 262144 bytes, linear)
>> Dez 28 23:03:30 archlinux kernel: TCP established hash table entries: 524288 (order: 10, 4194304 bytes, linear)
>> Dez 28 23:03:30 archlinux kernel: TCP bind hash table entries: 65536 (order: 9, 2097152 bytes, linear)
>> Dez 28 23:03:30 archlinux kernel: TCP: Hash tables configured (established 524288 bind 65536)
>> Dez 28 23:03:30 archlinux kernel: MPTCP token hash table entries: 65536 (order: 9, 1572864 bytes, linear)
>> Dez 28 23:03:30 archlinux kernel: UDP hash table entries: 32768 (order: 9, 2097152 bytes, linear)
>> Dez 28 23:03:30 archlinux kernel: NET: Registered PF_UNIX/PF_LOCAL protocol family
>> Dez 28 23:03:30 archlinux kernel: NET: Registered PF_XDP protocol family
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:01.1: PCI bridge to [bus 01]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:01.1:   bridge window [mem 0xfcf00000-0xfcffffff]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:03:08.0: PCI bridge to [bus 04]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:03:08.0:   bridge window [io  0xf000-0xffff]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:03:08.0:   bridge window [mem 0xfcc00000-0xfccfffff]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:03:09.0: PCI bridge to [bus 05]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:03:09.0:   bridge window [mem 0xfcb00000-0xfcbfffff]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:02:00.2: PCI bridge to [bus 03-05]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:02:00.2:   bridge window [io  0xf000-0xffff]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:02:00.2:   bridge window [mem 0xfcb00000-0xfccfffff]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:01.2: PCI bridge to [bus 02-05]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:01.2:   bridge window [io  0xf000-0xffff]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:01.2:   bridge window [mem 0xfcb00000-0xfcdfffff]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:03.1: PCI bridge to [bus 06]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:03.1:   bridge window [io  0xe000-0xefff]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:03.1:   bridge window [mem 0xfce00000-0xfcefffff]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:03.1:   bridge window [mem 0xe0000000-0xefffffff 64bit pref]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:07.1: PCI bridge to [bus 07]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:08.1: PCI bridge to [bus 08]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:08.1:   bridge window [mem 0xfc800000-0xfcafffff]
>> Dez 28 23:03:30 archlinux kernel: pci_bus 0000:00: resource 4 [io  0x0000-0x03af window]
>> Dez 28 23:03:30 archlinux kernel: pci_bus 0000:00: resource 5 [io  0x03e0-0x0cf7 window]
>> Dez 28 23:03:30 archlinux kernel: pci_bus 0000:00: resource 6 [io  0x03b0-0x03df window]
>> Dez 28 23:03:30 archlinux kernel: pci_bus 0000:00: resource 7 [io  0x0d00-0xffff window]
>> Dez 28 23:03:30 archlinux kernel: pci_bus 0000:00: resource 8 [mem 0x000a0000-0x000dffff window]
>> Dez 28 23:03:30 archlinux kernel: pci_bus 0000:00: resource 9 [mem 0xc0000000-0xfec2ffff window]
>> Dez 28 23:03:30 archlinux kernel: pci_bus 0000:00: resource 10 [mem 0xfee00000-0xffffffff window]
>> Dez 28 23:03:30 archlinux kernel: pci_bus 0000:01: resource 1 [mem 0xfcf00000-0xfcffffff]
>> Dez 28 23:03:30 archlinux kernel: pci_bus 0000:02: resource 0 [io  0xf000-0xffff]
>> Dez 28 23:03:30 archlinux kernel: pci_bus 0000:02: resource 1 [mem 0xfcb00000-0xfcdfffff]
>> Dez 28 23:03:30 archlinux kernel: pci_bus 0000:03: resource 0 [io  0xf000-0xffff]
>> Dez 28 23:03:30 archlinux kernel: pci_bus 0000:03: resource 1 [mem 0xfcb00000-0xfccfffff]
>> Dez 28 23:03:30 archlinux kernel: pci_bus 0000:04: resource 0 [io  0xf000-0xffff]
>> Dez 28 23:03:30 archlinux kernel: pci_bus 0000:04: resource 1 [mem 0xfcc00000-0xfccfffff]
>> Dez 28 23:03:30 archlinux kernel: pci_bus 0000:05: resource 1 [mem 0xfcb00000-0xfcbfffff]
>> Dez 28 23:03:30 archlinux kernel: pci_bus 0000:06: resource 0 [io  0xe000-0xefff]
>> Dez 28 23:03:30 archlinux kernel: pci_bus 0000:06: resource 1 [mem 0xfce00000-0xfcefffff]
>> Dez 28 23:03:30 archlinux kernel: pci_bus 0000:06: resource 2 [mem 0xe0000000-0xefffffff 64bit pref]
>> Dez 28 23:03:30 archlinux kernel: pci_bus 0000:08: resource 1 [mem 0xfc800000-0xfcafffff]
>> Dez 28 23:03:30 archlinux kernel: pci 0000:06:00.1: D0 power state depends on 0000:06:00.0
>> Dez 28 23:03:30 archlinux kernel: PCI: CLS 64 bytes, default 64
>> Dez 28 23:03:30 archlinux kernel: NET: Registered PF_INET6 protocol family
>> Dez 28 23:03:30 archlinux kernel: Segment Routing with IPv6
>> Dez 28 23:03:30 archlinux kernel: RPL Segment Routing with IPv6
>> Dez 28 23:03:30 archlinux kernel: In-situ OAM (IOAM) with IPv6
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:00.2: AMD-Vi: IOMMU performance counters supported
>> Dez 28 23:03:30 archlinux kernel: Unpacking initramfs...
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:01.0: Adding to iommu group 0
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:01.1: Adding to iommu group 1
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:01.2: Adding to iommu group 2
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:02.0: Adding to iommu group 3
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:03.0: Adding to iommu group 4
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:03.1: Adding to iommu group 5
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:04.0: Adding to iommu group 6
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:05.0: Adding to iommu group 7
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:07.0: Adding to iommu group 8
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:07.1: Adding to iommu group 9
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:08.0: Adding to iommu group 10
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:08.1: Adding to iommu group 11
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:14.0: Adding to iommu group 12
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:14.3: Adding to iommu group 12
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:18.0: Adding to iommu group 13
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:18.1: Adding to iommu group 13
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:18.2: Adding to iommu group 13
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:18.3: Adding to iommu group 13
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:18.4: Adding to iommu group 13
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:18.5: Adding to iommu group 13
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:18.6: Adding to iommu group 13
>> Dez 28 23:03:30 archlinux kernel: pci 0000:00:18.7: Adding to iommu group 13
>> Dez 28 23:03:30 archlinux kernel: pci 0000:01:00.0: Adding to iommu group 14
>> Dez 28 23:03:30 archlinux kernel: pci 0000:02:00.0: Adding to iommu group 15
>> Dez 28 23:03:30 archlinux kernel: pci 0000:02:00.1: Adding to iommu group 15
>> Dez 28 23:03:30 archlinux kernel: pci 0000:02:00.2: Adding to iommu group 15
>> Dez 28 23:03:30 archlinux kernel: pci 0000:03:08.0: Adding to iommu group 15
>> Dez 28 23:03:30 archlinux kernel: pci 0000:03:09.0: Adding to iommu group 15
>> Dez 28 23:03:30 archlinux kernel: pci 0000:04:00.0: Adding to iommu group 15
>> Dez 28 23:03:30 archlinux kernel: pci 0000:05:00.0: Adding to iommu group 15
>> Dez 28 23:03:30 archlinux kernel: pci 0000:06:00.0: Adding to iommu group 16
>> Dez 28 23:03:30 archlinux kernel: pci 0000:06:00.1: Adding to iommu group 16
>> Dez 28 23:03:30 archlinux kernel: pci 0000:07:00.0: Adding to iommu group 17
>> Dez 28 23:03:30 archlinux kernel: pci 0000:08:00.0: Adding to iommu group 18
>> Dez 28 23:03:30 archlinux kernel: pci 0000:08:00.1: Adding to iommu group 19
>> Dez 28 23:03:30 archlinux kernel: pci 0000:08:00.3: Adding to iommu group 20
>> Dez 28 23:03:30 archlinux kernel: pci 0000:08:00.4: Adding to iommu group 21
>> Dez 28 23:03:30 archlinux kernel: AMD-Vi: Extended features (0x58f77ef22294a5a, 0x0): PPR NX GT IA PC GA_vAPIC PerfOpt
>> Dez 28 23:03:30 archlinux kernel: AMD-Vi: Interrupt remapping enabled
>> Dez 28 23:03:30 archlinux kernel: PCI-DMA: Using software bounce buffering for IO (SWIOTLB)
>> Dez 28 23:03:30 archlinux kernel: software IO TLB: mapped [mem 0x00000000b1390000-0x00000000b5390000] (64MB)
>> Dez 28 23:03:30 archlinux kernel: LVT offset 0 assigned for vector 0x400
>> Dez 28 23:03:30 archlinux kernel: perf: AMD IBS detected (0x000003ff)
>> Dez 28 23:03:30 archlinux kernel: perf/amd_iommu: Detected AMD IOMMU #0 (2 banks, 4 counters/bank).
>> Dez 28 23:03:30 archlinux kernel: Initialise system trusted keyrings
>> Dez 28 23:03:30 archlinux kernel: Key type blacklist registered
>> Dez 28 23:03:30 archlinux kernel: workingset: timestamp_bits=36 (anon: 31) max_order=24 bucket_order=0 (anon: 0)
>> Dez 28 23:03:30 archlinux kernel: fuse: init (API version 7.47)
>> Dez 28 23:03:30 archlinux kernel: integrity: Platform Keyring initialized
>> Dez 28 23:03:30 archlinux kernel: integrity: Machine keyring initialized
>> Dez 28 23:03:30 archlinux kernel: Key type asymmetric registered
>> Dez 28 23:03:30 archlinux kernel: Asymmetric key parser 'x509' registered
>> Dez 28 23:03:30 archlinux kernel: Block layer SCSI generic (bsg) driver version 0.4 loaded (major 245)
>> Dez 28 23:03:30 archlinux kernel: io scheduler mq-deadline registered
>> Dez 28 23:03:30 archlinux kernel: io scheduler kyber registered
>> Dez 28 23:03:30 archlinux kernel: io scheduler bfq registered
>> Dez 28 23:03:30 archlinux kernel: raid6: skipped pq benchmark and selected avx2x4
>> Dez 28 23:03:30 archlinux kernel: ledtrig-cpu: registered to indicate activity on CPUs
>> Dez 28 23:03:30 archlinux kernel: pcieport 0000:00:01.1: PME: Signaling with IRQ 27
>> Dez 28 23:03:30 archlinux kernel: pcieport 0000:00:01.2: PME: Signaling with IRQ 28
>> Dez 28 23:03:30 archlinux kernel: pcieport 0000:00:03.1: PME: Signaling with IRQ 29
>> Dez 28 23:03:30 archlinux kernel: pcieport 0000:00:07.1: PME: Signaling with IRQ 31
>> Dez 28 23:03:30 archlinux kernel: pcieport 0000:00:07.1: AER: enabled with IRQ 31
>> Dez 28 23:03:30 archlinux kernel: pcieport 0000:00:08.1: PME: Signaling with IRQ 32
>> Dez 28 23:03:30 archlinux kernel: pcieport 0000:00:08.1: AER: enabled with IRQ 32
>> Dez 28 23:03:30 archlinux kernel: input: Power Button as /devices/platform/PNP0C0C:00/input/input0
>> Dez 28 23:03:30 archlinux kernel: ACPI: button: Power Button [PWRB]
>> Dez 28 23:03:30 archlinux kernel: input: Power Button as /devices/platform/LNXPWRBN:00/input/input1
>> Dez 28 23:03:30 archlinux kernel: ACPI: button: Power Button [PWRF]
>> Dez 28 23:03:30 archlinux kernel: Monitor-Mwait will be used to enter C-1 state
>> Dez 28 23:03:30 archlinux kernel: Estimated ratio of average max frequency by base frequency (times 1024): 1197
>> Dez 28 23:03:30 archlinux kernel: ACPI: \_TZ_.UAD0: _PSL evaluation failure
>> Dez 28 23:03:30 archlinux kernel: acpi LNXTHERM:00: registered as thermal_zone0
>> Dez 28 23:03:30 archlinux kernel: ACPI: thermal: Thermal Zone [UAD0] (17 C)
>> Dez 28 23:03:30 archlinux kernel: Serial: 8250/16550 driver, 32 ports, IRQ sharing enabled
>> Dez 28 23:03:30 archlinux kernel: Non-volatile memory driver v1.3
>> Dez 28 23:03:30 archlinux kernel: Freeing initrd memory: 16312K
>> Dez 28 23:03:30 archlinux kernel: tpm_crb_acpi MSFT0101:00: Disabling hwrng
>> Dez 28 23:03:30 archlinux kernel: ACPI: bus type drm_connector registered
>> Dez 28 23:03:30 archlinux kernel: Unsupported value for CONFIG_DRM_PANIC_SCREEN ('qr_code'), falling back to 'user'...
>> Dez 28 23:03:30 archlinux kernel: ahci 0000:02:00.1: enabling device (0000 -> 0002)
>> Dez 28 23:03:30 archlinux kernel: ahci 0000:02:00.1: SSS flag set, parallel bus scan disabled
>> Dez 28 23:03:30 archlinux kernel: ahci 0000:02:00.1: AHCI vers 0001.0301, 32 command slots, 6 Gbps, SATA mode
>> Dez 28 23:03:30 archlinux kernel: ahci 0000:02:00.1: 6/6 ports implemented (port mask 0x3f)
>> Dez 28 23:03:30 archlinux kernel: ahci 0000:02:00.1: flags: 64bit ncq sntf stag pm led clo only pmp pio slum part sxs deso sadm sds apst
>> Dez 28 23:03:30 archlinux kernel: scsi host0: ahci
>> Dez 28 23:03:30 archlinux kernel: scsi host1: ahci
>> Dez 28 23:03:30 archlinux kernel: scsi host2: ahci
>> Dez 28 23:03:30 archlinux kernel: scsi host3: ahci
>> Dez 28 23:03:30 archlinux kernel: scsi host4: ahci
>> Dez 28 23:03:30 archlinux kernel: scsi host5: ahci
>> Dez 28 23:03:30 archlinux kernel: ata1: SATA max UDMA/133 abar m131072@0xfcd80000 port 0xfcd80100 irq 38 lpm-pol 1 ext
>> Dez 28 23:03:30 archlinux kernel: ata2: SATA max UDMA/133 abar m131072@0xfcd80000 port 0xfcd80180 irq 38 lpm-pol 1 ext
>> Dez 28 23:03:30 archlinux kernel: ata3: SATA max UDMA/133 abar m131072@0xfcd80000 port 0xfcd80200 irq 38 lpm-pol 1 ext
>> Dez 28 23:03:30 archlinux kernel: ata4: SATA max UDMA/133 abar m131072@0xfcd80000 port 0xfcd80280 irq 38 lpm-pol 1 ext
>> Dez 28 23:03:30 archlinux kernel: ata5: SATA max UDMA/133 abar m131072@0xfcd80000 port 0xfcd80300 irq 38 lpm-pol 1 ext
>> Dez 28 23:03:30 archlinux kernel: ata6: SATA max UDMA/133 abar m131072@0xfcd80000 port 0xfcd80380 irq 38 lpm-pol 1 ext
>> Dez 28 23:03:30 archlinux kernel: xhci_hcd 0000:02:00.0: xHCI Host Controller
>> Dez 28 23:03:30 archlinux kernel: xhci_hcd 0000:02:00.0: new USB bus registered, assigned bus number 1
>> Dez 28 23:03:30 archlinux kernel: xhci_hcd 0000:02:00.0: hcc params 0x0200ef81 hci version 0x110 quirks 0x0000000000000010
>> Dez 28 23:03:30 archlinux kernel: xhci_hcd 0000:02:00.0: xHCI Host Controller
>> Dez 28 23:03:30 archlinux kernel: xhci_hcd 0000:02:00.0: new USB bus registered, assigned bus number 2
>> Dez 28 23:03:30 archlinux kernel: xhci_hcd 0000:02:00.0: Host supports USB 3.1 Enhanced SuperSpeed
>> Dez 28 23:03:30 archlinux kernel: usb usb1: New USB device found: idVendor=1d6b, idProduct=0002, bcdDevice=7.04
>> Dez 28 23:03:30 archlinux kernel: usb usb1: New USB device strings: Mfr=3, Product=2, SerialNumber=1
>> Dez 28 23:03:30 archlinux kernel: usb usb1: Product: xHCI Host Controller
>> Dez 28 23:03:30 archlinux kernel: usb usb1: Manufacturer: Linux 7.4.0-rc4-00042-g18886e37a23d xhci-hcd
>> Dez 28 23:03:30 archlinux kernel: usb usb1: SerialNumber: 0000:02:00.0
>> Dez 28 23:03:30 archlinux kernel: hub 1-0:1.0: USB hub found
>> Dez 28 23:03:30 archlinux kernel: hub 1-0:1.0: 10 ports detected
>> Dez 28 23:03:30 archlinux kernel: usb usb2: We don't know the algorithms for LPM for this host, disabling LPM.
>> Dez 28 23:03:30 archlinux kernel: usb usb2: New USB device found: idVendor=1d6b, idProduct=0003, bcdDevice=7.04
>> Dez 28 23:03:30 archlinux kernel: usb usb2: New USB device strings: Mfr=3, Product=2, SerialNumber=1
>> Dez 28 23:03:30 archlinux kernel: usb usb2: Product: xHCI Host Controller
>> Dez 28 23:03:30 archlinux kernel: usb usb2: Manufacturer: Linux 7.4.0-rc4-00042-g18886e37a23d xhci-hcd
>> Dez 28 23:03:30 archlinux kernel: usb usb2: SerialNumber: 0000:02:00.0
>> Dez 28 23:03:30 archlinux kernel: hub 2-0:1.0: USB hub found
>> Dez 28 23:03:30 archlinux kernel: hub 2-0:1.0: 4 ports detected
>> Dez 28 23:03:30 archlinux kernel: xhci_hcd 0000:08:00.3: xHCI Host Controller
>> Dez 28 23:03:30 archlinux kernel: xhci_hcd 0000:08:00.3: new USB bus registered, assigned bus number 3
>> Dez 28 23:03:30 archlinux kernel: xhci_hcd 0000:08:00.3: hcc params 0x0278ffe5 hci version 0x110 quirks 0x0000000000000010
>> Dez 28 23:03:30 archlinux kernel: xhci_hcd 0000:08:00.3: xHCI Host Controller
>> Dez 28 23:03:30 archlinux kernel: xhci_hcd 0000:08:00.3: new USB bus registered, assigned bus number 4
>> Dez 28 23:03:30 archlinux kernel: xhci_hcd 0000:08:00.3: Host supports USB 3.1 Enhanced SuperSpeed
>> Dez 28 23:03:30 archlinux kernel: usb usb3: New USB device found: idVendor=1d6b, idProduct=0002, bcdDevice=7.04
>> Dez 28 23:03:30 archlinux kernel: usb usb3: New USB device strings: Mfr=3, Product=2, SerialNumber=1
>> Dez 28 23:03:30 archlinux kernel: usb usb3: Product: xHCI Host Controller
>> Dez 28 23:03:30 archlinux kernel: usb usb3: Manufacturer: Linux 7.4.0-rc4-00042-g18886e37a23d xhci-hcd
>> Dez 28 23:03:30 archlinux kernel: usb usb3: SerialNumber: 0000:08:00.3
>> Dez 28 23:03:30 archlinux kernel: hub 3-0:1.0: USB hub found
>> Dez 28 23:03:30 archlinux kernel: hub 3-0:1.0: 4 ports detected
>> Dez 28 23:03:30 archlinux kernel: usb usb4: We don't know the algorithms for LPM for this host, disabling LPM.
>> Dez 28 23:03:30 archlinux kernel: usb usb4: New USB device found: idVendor=1d6b, idProduct=0003, bcdDevice=7.04
>> Dez 28 23:03:30 archlinux kernel: usb usb4: New USB device strings: Mfr=3, Product=2, SerialNumber=1
>> Dez 28 23:03:30 archlinux kernel: usb usb4: Product: xHCI Host Controller
>> Dez 28 23:03:30 archlinux kernel: usb usb4: Manufacturer: Linux 7.4.0-rc4-00042-g18886e37a23d xhci-hcd
>> Dez 28 23:03:30 archlinux kernel: usb usb4: SerialNumber: 0000:08:00.3
>> Dez 28 23:03:30 archlinux kernel: hub 4-0:1.0: USB hub found
>> Dez 28 23:03:30 archlinux kernel: hub 4-0:1.0: 4 ports detected
>> Dez 28 23:03:30 archlinux kernel: usbcore: registered new interface driver usbserial_generic
>> Dez 28 23:03:30 archlinux kernel: usbserial: USB Serial support registered for generic
>> Dez 28 23:03:30 archlinux kernel: i8042: PNP: No PS/2 controller found.
>> Dez 28 23:03:30 archlinux kernel: rtc_cmos PNP0B00:00: RTC can wake from S4
>> Dez 28 23:03:30 archlinux kernel: rtc_cmos PNP0B00:00: registered as rtc0
>> Dez 28 23:03:30 archlinux kernel: rtc_cmos PNP0B00:00: setting system clock to 2026-12-28T22:03:27 UTC (1798495407)
>> Dez 28 23:03:30 archlinux kernel: rtc_cmos PNP0B00:00: alarms up to one month, y3k, 114 bytes nvram
>> Dez 28 23:03:30 archlinux kernel: simple-framebuffer simple-framebuffer.0: [drm] Registered 1 planes with drm panic
>> Dez 28 23:03:30 archlinux kernel: [drm] Initialized simpledrm 1.0.0 for simple-framebuffer.0 on minor 0
>> Dez 28 23:03:30 archlinux kernel: fbcon: Deferring console take-over
>> Dez 28 23:03:30 archlinux kernel: simple-framebuffer simple-framebuffer.0: [drm] fb0: simpledrmdrmfb frame buffer device
>> Dez 28 23:03:30 archlinux kernel: hid: raw HID events driver (C) Jiri Kosina
>> Dez 28 23:03:30 archlinux kernel: usbcore: registered new interface driver usbhid
>> Dez 28 23:03:30 archlinux kernel: usbhid: USB HID core driver
>> Dez 28 23:03:30 archlinux kernel: drop_monitor: Initializing network drop monitor service
>> Dez 28 23:03:30 archlinux kernel: NET: Registered PF_PACKET protocol family
>> Dez 28 23:03:30 archlinux kernel: x86/amd: Previous system reset reason [0x00080800]: software wrote 0x6 to reset control register 0xCF9
>> Dez 28 23:03:30 archlinux kernel: microcode: Current revision: 0x0a201213
>> Dez 28 23:03:30 archlinux kernel: resctrl: L3 allocation detected
>> Dez 28 23:03:30 archlinux kernel: resctrl: MB allocation detected
>> Dez 28 23:03:30 archlinux kernel: resctrl: L3 monitoring detected
>> Dez 28 23:03:30 archlinux kernel: IPI shorthand broadcast: enabled
>> Dez 28 23:03:30 archlinux kernel: sched_clock: Marking stable (713623705, 316297668)->(1055376579, -25455206)
>> Dez 28 23:03:30 archlinux kernel: registered taskstats version 1
>> Dez 28 23:03:30 archlinux kernel: Loading compiled-in X.509 certificates
>> Dez 28 23:03:30 archlinux kernel: Loaded X.509 cert 'Build time autogenerated kernel key: faf38ae2249b344125c95f21765337fedc84786a'
>> Dez 28 23:03:30 archlinux kernel: Demotion targets for Node 0: null
>> Dez 28 23:03:30 archlinux kernel: Key type .fscrypt registered
>> Dez 28 23:03:30 archlinux kernel: Key type fscrypt-provisioning registered
>> Dez 28 23:03:30 archlinux kernel: Btrfs loaded, zoned=yes, fsverity=yes
>> Dez 28 23:03:30 archlinux kernel: Key type big_key registered
>> Dez 28 23:03:30 archlinux kernel: PM:   Magic number: 6:989:98
>> Dez 28 23:03:30 archlinux kernel: RAS: Correctable Errors collector initialized.
>> Dez 28 23:03:30 archlinux kernel: clk: Disabling unused clocks
>> Dez 28 23:03:30 archlinux kernel: PM: genpd: Disabling unused power domains
>> Dez 28 23:03:30 archlinux kernel: usb 1-5: new full-speed USB device number 2 using xhci_hcd
>> Dez 28 23:03:30 archlinux kernel: ata1: SATA link up 3.0 Gbps (SStatus 123 SControl 300)
>> Dez 28 23:03:30 archlinux kernel: ata1.00: HPA detected: current 976771055, native 976773168
>> Dez 28 23:03:30 archlinux kernel: ata1.00: ATA-8: ST3500320AS, SD81, max UDMA/133
>> Dez 28 23:03:30 archlinux kernel: ata1.00: 976771055 sectors, multi 16: LBA48 NCQ (depth 32)
>> Dez 28 23:03:30 archlinux kernel: ata1.00: configured for UDMA/133
>> Dez 28 23:03:30 archlinux kernel: scsi 0:0:0:0: Direct-Access     ATA      ST3500320AS      SD81 PQ: 0 ANSI: 5
>> Dez 28 23:03:30 archlinux kernel: sd 0:0:0:0: [sda] 976771055 512-byte logical blocks: (500 GB/466 GiB)
>> Dez 28 23:03:30 archlinux kernel: sd 0:0:0:0: [sda] Write Protect is off
>> Dez 28 23:03:30 archlinux kernel: sd 0:0:0:0: [sda] Mode Sense: 00 3a 00 00
>> Dez 28 23:03:30 archlinux kernel: sd 0:0:0:0: [sda] Write cache: enabled, read cache: enabled, doesn't support DPO or FUA
>> Dez 28 23:03:30 archlinux kernel: sd 0:0:0:0: [sda] Preferred minimum I/O size 512 bytes
>> Dez 28 23:03:30 archlinux kernel:  sda: sda1 sda2 < sda5 sda6 sda7 > sda3
>> Dez 28 23:03:30 archlinux kernel: sd 0:0:0:0: [sda] Attached SCSI disk
>> Dez 28 23:03:30 archlinux kernel: usb 1-5: New USB device found: idVendor=8087, idProduct=0029, bcdDevice=0.01
>> Dez 28 23:03:30 archlinux kernel: usb 1-5: New USB device strings: Mfr=0, Product=0, SerialNumber=0
>> Dez 28 23:03:30 archlinux kernel: ata2: SATA link down (SStatus 0 SControl 300)
>> Dez 28 23:03:30 archlinux kernel: usb 1-6: new high-speed USB device number 3 using xhci_hcd
>> Dez 28 23:03:30 archlinux kernel: tsc: Refined TSC clocksource calibration: 3693.062 MHz
>> Dez 28 23:03:30 archlinux kernel: clocksource: tsc: mask: 0xffffffffffffffff max_cycles: 0x6a7777116fa, max_idle_ns: 881590883556 ns
>> Dez 28 23:03:30 archlinux kernel: clocksource: Switched to clocksource tsc
>> Dez 28 23:03:30 archlinux kernel: usb 1-6: New USB device found: idVendor=05e3, idProduct=0608, bcdDevice=85.36
>> Dez 28 23:03:30 archlinux kernel: ata3: SATA link down (SStatus 0 SControl 300)
>> Dez 28 23:03:30 archlinux kernel: usb 1-6: New USB device strings: Mfr=0, Product=1, SerialNumber=0
>> Dez 28 23:03:30 archlinux kernel: usb 1-6: Product: USB2.0 Hub
>> Dez 28 23:03:30 archlinux kernel: hub 1-6:1.0: USB hub found
>> Dez 28 23:03:30 archlinux kernel: hub 1-6:1.0: 4 ports detected
>> Dez 28 23:03:30 archlinux kernel: usb 1-7: new full-speed USB device number 4 using xhci_hcd
>> Dez 28 23:03:30 archlinux kernel: ata4: SATA link down (SStatus 0 SControl 300)
>> Dez 28 23:03:30 archlinux kernel: usb 1-7: New USB device found: idVendor=048d, idProduct=5702, bcdDevice=0.01
>> Dez 28 23:03:30 archlinux kernel: usb 1-6.1: new high-speed USB device number 5 using xhci_hcd
>> Dez 28 23:03:30 archlinux kernel: usb 1-7: New USB device strings: Mfr=1, Product=2, SerialNumber=0
>> Dez 28 23:03:30 archlinux kernel: usb 1-7: Product: ITE Device
>> Dez 28 23:03:30 archlinux kernel: usb 1-7: Manufacturer: ITE Tech. Inc.
>> Dez 28 23:03:30 archlinux kernel: hid-generic 0003:048D:5702.0001: hiddev96,hidraw0: USB HID v1.12 Device [ITE Tech. Inc. ITE Device] on usb-0000:02:00.0-7/input0
>> Dez 28 23:03:30 archlinux kernel: ata5: SATA link down (SStatus 0 SControl 300)
>> Dez 28 23:03:30 archlinux kernel: usb 1-6.1: New USB device found: idVendor=046d, idProduct=0825, bcdDevice=0.10
>> Dez 28 23:03:30 archlinux kernel: usb 1-10: new high-speed USB device number 6 using xhci_hcd
>> Dez 28 23:03:30 archlinux kernel: usb 1-6.1: New USB device strings: Mfr=0, Product=0, SerialNumber=2
>> Dez 28 23:03:30 archlinux kernel: usb 1-6.1: SerialNumber: 2EE9AB20
>> Dez 28 23:03:30 archlinux kernel: usb 1-10: New USB device found: idVendor=05e3, idProduct=0608, bcdDevice=85.36
>> Dez 28 23:03:30 archlinux kernel: usb 1-10: New USB device strings: Mfr=0, Product=1, SerialNumber=0
>> Dez 28 23:03:30 archlinux kernel: usb 1-10: Product: USB2.0 Hub
>> Dez 28 23:03:30 archlinux kernel: hub 1-10:1.0: USB hub found
>> Dez 28 23:03:30 archlinux kernel: hub 1-10:1.0: 4 ports detected
>> Dez 28 23:03:30 archlinux kernel: usb 1-6.2: new low-speed USB device number 7 using xhci_hcd
>> Dez 28 23:03:30 archlinux kernel: usb 1-6.2: New USB device found: idVendor=046d, idProduct=c31c, bcdDevice=64.00
>> Dez 28 23:03:30 archlinux kernel: usb 1-6.2: New USB device strings: Mfr=1, Product=2, SerialNumber=0
>> Dez 28 23:03:30 archlinux kernel: usb 1-6.2: Product: USB Keyboard
>> Dez 28 23:03:30 archlinux kernel: usb 1-6.2: Manufacturer: Logitech
>> Dez 28 23:03:30 archlinux kernel: input: Logitech USB Keyboard as /devices/pci0000:00/0000:00:01.2/0000:02:00.0/usb1/1-6/1-6.2/1-6.2:1.0/0003:046D:C31C.0002/input/input2
>> Dez 28 23:03:30 archlinux kernel: hid-generic 0003:046D:C31C.0002: input,hidraw1: USB HID v1.10 Keyboard [Logitech USB Keyboard] on usb-0000:02:00.0-6.2/input0
>> Dez 28 23:03:30 archlinux kernel: input: Logitech USB Keyboard Consumer Control as /devices/pci0000:00/0000:00:01.2/0000:02:00.0/usb1/1-6/1-6.2/1-6.2:1.1/0003:046D:C31C.0003/input/input3
>> Dez 28 23:03:30 archlinux kernel: input: Logitech USB Keyboard System Control as /devices/pci0000:00/0000:00:01.2/0000:02:00.0/usb1/1-6/1-6.2/1-6.2:1.1/0003:046D:C31C.0003/input/input4
>> Dez 28 23:03:30 archlinux kernel: hid-generic 0003:046D:C31C.0003: input,hidraw2: USB HID v1.10 Device [Logitech USB Keyboard] on usb-0000:02:00.0-6.2/input1
>> Dez 28 23:03:30 archlinux kernel: usb 1-6.3: new low-speed USB device number 8 using xhci_hcd
>> Dez 28 23:03:30 archlinux kernel: ata6: failed to resume link (SControl 0)
>> Dez 28 23:03:30 archlinux kernel: ata6: SATA link down (SStatus 0 SControl 0)
>> Dez 28 23:03:30 archlinux kernel: Freeing unused decrypted memory: 2028K
>> Dez 28 23:03:30 archlinux kernel: Freeing unused kernel image (initmem) memory: 4944K
>> Dez 28 23:03:30 archlinux kernel: Write protecting the kernel read-only data: 40960k
>> Dez 28 23:03:30 archlinux kernel: Freeing unused kernel image (text/rodata gap) memory: 552K
>> Dez 28 23:03:30 archlinux kernel: Freeing unused kernel image (rodata/data gap) memory: 1732K
>> Dez 28 23:03:30 archlinux kernel: x86/mm: Checked W+X mappings: passed, no W+X pages found.
>> Dez 28 23:03:30 archlinux kernel: rodata_test: all tests were successful
>> Dez 28 23:03:30 archlinux kernel: Run /init as init process
>> Dez 28 23:03:30 archlinux kernel:   with arguments:
>> Dez 28 23:03:30 archlinux kernel:     /init
>> Dez 28 23:03:30 archlinux kernel:   with environment:
>> Dez 28 23:03:30 archlinux kernel:     HOME=/
>> Dez 28 23:03:30 archlinux kernel:     TERM=linux
>> Dez 28 23:03:30 archlinux systemd[1]: Successfully made /usr/ read-only.
>> Dez 28 23:03:30 archlinux systemd[1]: systemd 263-1-arch running in system mode (+PAM +AUDIT -SELINUX +APPARMOR -IMA +IPE +SMACK +SECCOMP +GNUTLS +OPENSSL +ACL +BLKID +CURL +ELFUTILS +FIDO2 +IDN2 +KMOD +LIBCRYPTSETUP +LIBCRYPTSETUP_PLUGINS +LIBFDISK +PCRE2 +PWQUALITY +P11KIT +QRENCODE +TPM2 +BZIP2 +LZ4 +XZ +ZLIB +ZSTD +BPF_FRAMEWORK +BTF +XKBCOMMON +UTMP +LIBARCHIVE +EXPERIMENTAL-ENVVAR)
>> Dez 28 23:03:30 archlinux systemd[1]: Detected architecture x86-64.
>> Dez 28 23:03:30 archlinux systemd[1]: Running in initrd.
>> Dez 28 23:03:30 archlinux kernel: fbcon: Taking over console
>> Dez 28 23:03:30 archlinux kernel: Console: switching to colour frame buffer device 240x67
>> Dez 28 23:03:30 archlinux systemd[1]: Initializing machine ID from random generator.
>> Dez 28 23:03:30 archlinux systemd[1]: Queued start job for default target Initrd Default Target.
>> Dez 28 23:03:30 archlinux systemd[1]: Created slice Slice /system/systemd-cryptsetup.
>> Dez 28 23:03:30 archlinux systemd[1]: Started Dispatch Password Requests to Console Directory Watch.
>> Dez 28 23:03:30 archlinux systemd[1]: Expecting device /dev/disk/by-uuid/f57b6e73-6f79-41f3-b733-266aa9695b49...
>> Dez 28 23:03:30 archlinux systemd[1]: Expecting device /dev/mapper/nvme0n1p3-encrypted...
>> Dez 28 23:03:30 archlinux systemd[1]: Reached target Path Units.
>> Dez 28 23:03:30 archlinux systemd[1]: Reached target Slice Units.
>> Dez 28 23:03:30 archlinux systemd[1]: Reached target Swaps.
>> Dez 28 23:03:30 archlinux systemd[1]: Reached target Timer Units.
>> Dez 28 23:03:30 archlinux systemd[1]: Listening on Journal Socket (/dev/log).
>> Dez 28 23:03:30 archlinux systemd[1]: Listening on Journal Sockets.
>> Dez 28 23:03:30 archlinux systemd[1]: TPM PCR Measurements skipped, unmet condition check ConditionSecurity=measured-os
>> Dez 28 23:03:30 archlinux systemd[1]: Listening on udev Kernel Socket.
>> Dez 28 23:03:30 archlinux systemd[1]: Listening on udev Varlink Socket.
>> Dez 28 23:03:30 archlinux systemd[1]: Reached target Socket Units.
>> Dez 28 23:03:30 archlinux systemd[1]: Starting Create List of Static Device Nodes...
>> Dez 28 23:03:30 archlinux systemd[1]: Early Battery Level Check skipped, unmet condition check ConditionDirectoryNotEmpty=/sys/class/power_supply
>> Dez 28 23:03:30 archlinux systemd[1]: Started Display Boot-Time Emergency Messages In Full Screen.
>> Dez 28 23:03:30 archlinux systemd[1]: Starting Journal Service...
>> Dez 28 23:03:30 archlinux systemd[1]: Starting Load Kernel Modules...
>> Dez 28 23:03:30 archlinux systemd[1]: TPM PCR OS Separator skipped, unmet condition check ConditionSecurity=measured-os
>> Dez 28 23:03:30 archlinux systemd[1]: TPM PCR Barrier (initrd) skipped, unmet condition check ConditionSecurity=measured-os
>> Dez 28 23:03:30 archlinux systemd[1]: Starting Create Static Device Nodes in /dev...
>> Dez 28 23:03:30 archlinux systemd[1]: Early TPM SRK Setup skipped, unmet condition check ConditionSecurity=measured-os
>> Dez 28 23:03:30 archlinux systemd[1]: TPM PCR NvPCR Initialization Separator skipped, unmet condition check ConditionSecurity=measured-os
>> Dez 28 23:03:30 archlinux systemd[1]: Starting Coldplug All udev Devices...
>> Dez 28 23:03:30 archlinux systemd[1]: Finished Create List of Static Device Nodes.
>> Dez 28 23:03:30 archlinux systemd[1]: Finished Load Kernel Modules.
>> Dez 28 23:03:30 archlinux systemd[1]: Finished Create Static Device Nodes in /dev.
>> Dez 28 23:03:30 archlinux systemd[1]: Reached target Preparation for Local File Systems.
>> Dez 28 23:03:30 archlinux systemd[1]: Reached target Local File Systems.
>> Dez 28 23:03:30 archlinux systemd[1]: Starting Rule-based Manager for Device Events and Files...
>> Dez 28 23:03:30 archlinux systemd-journald[266]: Collecting audit messages is disabled.
>> Dez 28 23:03:30 archlinux systemd[1]: Started Rule-based Manager for Device Events and Files.
>> Dez 28 23:03:30 archlinux systemd[1]: Started Journal Service.
>> Dez 28 23:03:30 archlinux kernel: Key type psk registered
>> Dez 28 23:03:30 archlinux kernel: ccp 0000:08:00.1: enabling device (0000 -> 0002)
>> Dez 28 23:03:30 archlinux kernel: ccp 0000:08:00.1: ccp: unable to access the device: you might be running a broken BIOS.
>> Dez 28 23:03:30 archlinux kernel: ccp 0000:08:00.1: psp enabled
>> Dez 28 23:03:30 archlinux kernel: nvme nvme0: pci function 0000:01:00.0
>> Dez 28 23:03:30 archlinux kernel: usb 1-6.3: New USB device found: idVendor=046d, idProduct=c05a, bcdDevice=54.00
>> Dez 28 23:03:30 archlinux kernel: nvme nvme0: D3 entry latency set to 10 seconds
>> Dez 28 23:03:30 archlinux kernel: nvme nvme0: passthrough uses implicit buffer lengths
>> Dez 28 23:03:30 archlinux kernel: nvme nvme0: 24/0/0 default/read/poll queues
>> Dez 28 23:03:30 archlinux kernel:  nvme0n1: p1 p2 p3
>> Dez 28 23:03:30 archlinux kernel: usb 1-6.3: New USB device strings: Mfr=1, Product=2, SerialNumber=0
>> Dez 28 23:03:30 archlinux kernel: usb 1-6.3: Product: USB Optical Mouse
>> Dez 28 23:03:30 archlinux kernel: usb 1-6.3: Manufacturer: Logitech
>> Dez 28 23:03:30 archlinux kernel: device-mapper: uevent: version 1.0.3
>> Dez 28 23:03:30 archlinux kernel: device-mapper: ioctl: 4.50.0-ioctl (2025-04-28) initialised: dm-devel@lists.linux.dev
>> Dez 28 23:03:30 archlinux kernel: input: Logitech USB Optical Mouse as /devices/pci0000:00/0000:00:01.2/0000:02:00.0/usb1/1-6/1-6.3/1-6.3:1.0/0003:046D:C05A.0004/input/input5
>> Dez 28 23:03:30 archlinux kernel: hid-generic 0003:046D:C05A.0004: input,hidraw3: USB HID v1.11 Mouse [Logitech USB Optical Mouse] on usb-0000:02:00.0-6.3/input0
>> Dez 28 23:03:39 archlinux kernel: NET: Registered PF_ALG protocol family
>> Dez 28 23:03:39 archlinux kernel: Key type trusted registered
>> Dez 28 23:03:39 archlinux kernel: Key type encrypted registered
>> Dez 28 23:03:39 archlinux kernel: BTRFS: device fsid dc764ad3-c581-4485-bbb3-09f2be518905 devid 1 transid 351568 /dev/mapper/nvme0n1p3-encrypted (253:0) scanned by mount (603)
>> Dez 28 23:03:39 archlinux kernel: BTRFS info (device dm-0): first mount of filesystem dc764ad3-c581-4485-bbb3-09f2be518905
>> Dez 28 23:03:39 archlinux kernel: BTRFS info (device dm-0): using xxhash64 checksum algorithm
>> Dez 28 23:03:39 archlinux kernel: BTRFS info (device dm-0): bdev /dev/mapper/nvme0n1p3-encrypted errs: wr 8, rd 0, flush 0, corrupt 5188, gen 0
>> Dez 28 23:03:39 archlinux kernel: BTRFS info (device dm-0): enabling ssd optimizations
>> Dez 28 23:03:39 archlinux kernel: BTRFS info (device dm-0): enabling free space tree
>> Dez 28 23:03:39 einstein systemd-journald[266]: Received SIGTERM from PID 1 (systemd).
>> Dez 28 23:03:39 einstein systemd[1]: systemd 263-1-arch running in system mode (+PAM +AUDIT -SELINUX +APPARMOR -IMA +IPE +SMACK +SECCOMP +GNUTLS +OPENSSL +ACL +BLKID +CURL +ELFUTILS +FIDO2 +IDN2 +KMOD +LIBCRYPTSETUP +LIBCRYPTSETUP_PLUGINS +LIBFDISK +PCRE2 +PWQUALITY +P11KIT +QRENCODE +TPM2 +BZIP2 +LZ4 +XZ +ZLIB +ZSTD +BPF_FRAMEWORK +BTF +XKBCOMMON +UTMP +LIBARCHIVE +EXPERIMENTAL-ENVVAR)
>> Dez 28 23:03:39 einstein systemd[1]: Detected architecture x86-64.
>> Dez 28 23:03:39 einstein systemd[1]: Hostname set to <einstein>.
>> Dez 28 23:03:39 einstein systemd[1]: bpf-restrict-fs: LSM BPF program attached
>> Dez 28 23:03:39 einstein systemd[1]: initrd-switch-root.service: Deactivated successfully.
>> Dez 28 23:03:39 einstein systemd[1]: Stopped Switch Root.
>> Dez 28 23:03:39 einstein systemd[1]: systemd-journald.service: Scheduled restart job, restart counter is at 1.
>> Dez 28 23:03:39 einstein systemd[1]: Created slice Slice /system/dirmngr.
>> Dez 28 23:03:39 einstein systemd[1]: Created slice Slice /system/getty.
>> Dez 28 23:03:39 einstein systemd[1]: Created slice Slice /system/gpg-agent.
>> Dez 28 23:03:39 einstein systemd[1]: Created slice Slice /system/gpg-agent-browser.
>> Dez 28 23:03:39 einstein systemd[1]: Created slice Slice /system/gpg-agent-extra.
>> Dez 28 23:03:39 einstein systemd[1]: Created slice Slice /system/gpg-agent-ssh.
>> Dez 28 23:03:39 einstein systemd[1]: Created slice Slice /system/keyboxd.
>> Dez 28 23:03:39 einstein systemd[1]: Created slice Slice /system/modprobe.
>> Dez 28 23:03:39 einstein systemd[1]: Created slice User and Session Slice.
>> Dez 28 23:03:39 einstein systemd[1]: Started Dispatch Password Requests to Console Directory Watch.
>> Dez 28 23:03:39 einstein systemd[1]: Started Forward Password Requests to Wall Directory Watch.
>> Dez 28 23:03:39 einstein systemd[1]: Set up automount Arbitrary Executable File Formats File System Automount Point.
>> Dez 28 23:03:39 einstein systemd[1]: Expecting device /dev/disk/by-uuid/F664-DB79...
>> Dez 28 23:03:39 einstein systemd[1]: Expecting device /dev/disk/by-uuid/cbf8e37b-2095-4f42-a709-5a9f72a34610...
>> Dez 28 23:03:39 einstein systemd[1]: Expecting device /dev/tpm0...
>> Dez 28 23:03:39 einstein systemd[1]: Expecting device /dev/tpmrm0...
>> Dez 28 23:03:39 einstein systemd[1]: Reached target Local dm-clone Devices.
>> Dez 28 23:03:39 einstein systemd[1]: Reached target Image Downloads.
>> Dez 28 23:03:39 einstein systemd[1]: Stopped target Switch Root.
>> Dez 28 23:03:39 einstein systemd[1]: Stopped target Initrd File Systems.
>> Dez 28 23:03:39 einstein systemd[1]: Stopped target Initrd Root File System.
>> Dez 28 23:03:39 einstein systemd[1]: Reached target Local Integrity Protected Volumes.
>> Dez 28 23:03:39 einstein systemd[1]: Reached target Path Units.
>> Dez 28 23:03:39 einstein systemd[1]: Reached target Remote File Systems.
>> Dez 28 23:03:39 einstein systemd[1]: Reached target Slice Units.
>> Dez 28 23:03:39 einstein systemd[1]: Reached target Swaps.
>> Dez 28 23:03:39 einstein systemd[1]: Reached target Local Verity Protected Volumes.
>> Dez 28 23:03:39 einstein systemd[1]: Listening on Device-mapper event daemon FIFOs.
>> Dez 28 23:03:39 einstein systemd[1]: Listening on LVM2 poll daemon socket.
>> Dez 28 23:03:39 einstein systemd[1]: Listening on Query the User Interactively for a Password.
>> Dez 28 23:03:39 einstein systemd[1]: Listening on Process Core Dump Socket.
>> Dez 28 23:03:39 einstein systemd[1]: Listening on Credential Encryption/Decryption.
>> Dez 28 23:03:39 einstein systemd[1]: Listening on Disk Encryption Enrollment Service Socket.
>> Dez 28 23:03:39 einstein systemd[1]: Listening on Factory Reset Management.
>> Dez 28 23:03:39 einstein systemd[1]: Listening on First Boot Settings Service Socket.
>> Dez 28 23:03:39 einstein systemd[1]: Listening on Hostname Service Socket.
>> Dez 28 23:03:39 einstein systemd[1]: Listening on Console Output Muting Service Socket.
>> Dez 28 23:03:39 einstein systemd[1]: Listening on Disk Repartitioning Service Socket.
>> Dez 28 23:03:39 einstein systemd[1]: Listening on Simple Block Device Backed Storage Provider.
>> Dez 28 23:03:39 einstein systemd[1]: Listening on Simple File System Backed Storage Provider.
>> Dez 28 23:03:39 einstein systemd[1]: Listening on System Install Tool.
>> Dez 28 23:03:39 einstein systemd[1]: Listening on System Updates.
>> Dez 28 23:03:39 einstein systemd[1]: Listening on Time & Date Service Socket.
>> Dez 28 23:03:39 einstein systemd[1]: Listening on udev Varlink Socket.
>> Dez 28 23:03:39 einstein systemd[1]: Listening on User Database Manager Socket.
>> Dez 28 23:03:39 einstein systemd[1]: Mounting Huge Pages File System...
>> Dez 28 23:03:39 einstein systemd[1]: Mounting POSIX Message Queue File System...
>> Dez 28 23:03:39 einstein systemd[1]: Mounting Kernel Debug File System...
>> Dez 28 23:03:39 einstein systemd[1]: Mounting Kernel Trace File System...
>> Dez 28 23:03:39 einstein systemd[1]: Mounting Temporary Directory /tmp...
>> Dez 28 23:03:39 einstein systemd[1]: Starting Create List of Static Device Nodes...
>> Dez 28 23:03:39 einstein systemd[1]: Starting Monitoring of LVM2 mirrors, snapshots etc. using dmeventd or progress polling...
>> Dez 28 23:03:39 einstein systemd[1]: Load Kernel Module configfs skipped, unmet condition check ConditionKernelModuleLoaded=!configfs
>> Dez 28 23:03:39 einstein systemd[1]: Mounting Kernel Configuration File System...
>> Dez 28 23:03:39 einstein systemd[1]: Load Kernel Module drm skipped, unmet condition check ConditionKernelModuleLoaded=!drm
>> Dez 28 23:03:39 einstein systemd[1]: Load Kernel Module fuse skipped, unmet condition check ConditionKernelModuleLoaded=!fuse
>> Dez 28 23:03:39 einstein systemd[1]: Mounting FUSE Control File System...
>> Dez 28 23:03:39 einstein systemd[1]: systemd-cryptsetup@nvme0n1p3\x2dencrypted.service: Deactivated successfully.
>> Dez 28 23:03:39 einstein systemd[1]: Stopped systemd-cryptsetup@nvme0n1p3\x2dencrypted.service.
>> Dez 28 23:03:39 einstein systemd[1]: systemd-cryptsetup@nvme0n1p3\x2dencrypted.service: Consumed 7.167s CPU time over 9.358s wall clock time, 1G memory peak.
>> Dez 28 23:03:39 einstein systemd[1]: systemd-fsck-root.service: Deactivated successfully.
>> Dez 28 23:03:39 einstein systemd[1]: Stopped File System Check on Root Device.
>> Dez 28 23:03:39 einstein systemd[1]: Clear Stale Hibernate Storage Info skipped, unmet condition check ConditionPathExists=/sys/firmware/efi/efivars/HibernateLocation-8cf2644b-4b0b-428f-9387-6d876050dc67
>> Dez 28 23:03:39 einstein systemd[1]: Starting Journal Service...
>> Dez 28 23:03:39 einstein systemd[1]: Starting Load Kernel Modules...
>> Dez 28 23:03:39 einstein systemd[1]: Starting Remount Root and Kernel File Systems...
>> Dez 28 23:03:39 einstein systemd[1]: Starting Load udev Rules from Credentials...
>> Dez 28 23:03:39 einstein systemd[1]: Starting Coldplug All udev Devices...
>> Dez 28 23:03:39 einstein systemd[1]: Mounted Huge Pages File System.
>> Dez 28 23:03:39 einstein systemd[1]: Mounted POSIX Message Queue File System.
>> Dez 28 23:03:39 einstein systemd[1]: Mounted Kernel Debug File System.
>> Dez 28 23:03:39 einstein systemd[1]: Mounted Kernel Trace File System.
>> Dez 28 23:03:39 einstein systemd[1]: Mounted Temporary Directory /tmp.
>> Dez 28 23:03:39 einstein systemd[1]: Finished Create List of Static Device Nodes.
>> Dez 28 23:03:39 einstein systemd[1]: Mounted Kernel Configuration File System.
>> Dez 28 23:03:39 einstein systemd[1]: Mounted FUSE Control File System.
>> Dez 28 23:03:39 einstein systemd[1]: Starting Create Static Device Nodes in /dev gracefully...
>> Dez 28 23:03:39 einstein systemd[1]: Finished Load udev Rules from Credentials.
>> Dez 28 23:03:39 einstein systemd-journald[681]: Collecting audit messages is disabled.
>> Dez 28 23:03:39 einstein kernel: i2c_dev: i2c /dev entries driver
>> Dez 28 23:03:39 einstein systemd[1]: Finished Load Kernel Modules.
>> Dez 28 23:03:39 einstein systemd[1]: Starting Apply Kernel Variables...
>> Dez 28 23:03:39 einstein systemd[1]: Started Journal Service.
>> Dez 28 23:03:39 einstein systemd-journald[681]: Received client request to flush runtime journal.
>> Dez 28 23:03:40 einstein kernel: input: PC Speaker as /devices/platform/pcspkr/input/input6
>> Dez 28 23:03:40 einstein kernel: RAPL PMU: API unit is 2^-32 Joules, 2 fixed counters, 163840 ms ovfl timer
>> Dez 28 23:03:40 einstein kernel: RAPL PMU: hw unit of domain package 2^-16 Joules
>> Dez 28 23:03:40 einstein kernel: RAPL PMU: hw unit of domain core 2^-16 Joules
>> Dez 28 23:03:40 einstein kernel: ACPI Warning: SystemIO range 0x0000000000000B00-0x0000000000000B08 conflicts with OpRegion 0x0000000000000B00-0x0000000000000B0F (\GSA1.SMBI) (20260408/utaddress-204)
>> Dez 28 23:03:40 einstein kernel: ACPI: OSL: Resource conflict; ACPI support missing from driver?
>> Dez 28 23:03:40 einstein kernel: gigabyte-wmi DEADBEEF-2001-0000-00A0-C90629100000-2: No temperature sensors usable
>> Dez 28 23:03:40 einstein kernel: sp5100_tco: SP5100/SB800 TCO WatchDog Timer Driver
>> Dez 28 23:03:40 einstein kernel: sp5100-tco sp5100-tco: Using 0xfeb00000 for watchdog MMIO address
>> Dez 28 23:03:40 einstein kernel: sp5100-tco sp5100-tco: initialized. heartbeat=60 sec (nowayout=0)
>> Dez 28 23:03:40 einstein kernel: mc: Linux media interface: v0.10
>> Dez 28 23:03:40 einstein kernel: mousedev: PS/2 mouse device common for all mice
>> Dez 28 23:03:40 einstein kernel: Bluetooth: Core ver 2.22
>> Dez 28 23:03:40 einstein kernel: NET: Registered PF_BLUETOOTH protocol family
>> Dez 28 23:03:40 einstein kernel: Bluetooth: HCI device and connection manager initialized
>> Dez 28 23:03:40 einstein kernel: Bluetooth: HCI socket layer initialized
>> Dez 28 23:03:40 einstein kernel: Bluetooth: L2CAP socket layer initialized
>> Dez 28 23:03:40 einstein kernel: Bluetooth: SCO socket layer initialized
>> Dez 28 23:03:40 einstein kernel: cfg80211: Loading compiled-in X.509 certificates for regulatory database
>> Dez 28 23:03:40 einstein kernel: Loaded X.509 cert 'sforshee: 00b28ddf47aef9cea7'
>> Dez 28 23:03:40 einstein kernel: Loaded X.509 cert 'wens: 61c038651aabdcf94bd0ac7ff06c7248db18c600'
>> Dez 28 23:03:40 einstein kernel: videodev: Linux video capture interface: v2.00
>> Dez 28 23:03:40 einstein kernel: iwlwifi 0000:05:00.0: enabling device (0000 -> 0002)
>> Dez 28 23:03:40 einstein kernel: kvm_amd: TSC scaling supported
>> Dez 28 23:03:40 einstein kernel: kvm_amd: Nested Virtualization enabled
>> Dez 28 23:03:40 einstein kernel: kvm_amd: Nested Paging enabled
>> Dez 28 23:03:40 einstein kernel: kvm_amd: LBR virtualization supported
>> Dez 28 23:03:40 einstein kernel: kvm_amd: Virtual VMLOAD VMSAVE supported
>> Dez 28 23:03:40 einstein kernel: kvm_amd: Virtual GIF supported
>> Dez 28 23:03:40 einstein kernel: iwlwifi 0000:05:00.0: Detected crf-id 0x3617, cnv-id 0x100530 wfpm id 0x80000000
>> Dez 28 23:03:40 einstein kernel: iwlwifi 0000:05:00.0: PCI dev 2723/0084, rev=0x340, rfid=0x10a100
>> Dez 28 23:03:40 einstein kernel: iwlwifi 0000:05:00.0: Detected Intel(R) Wi-Fi 6 AX200 160MHz
>> Dez 28 23:03:40 einstein kernel: usbcore: registered new interface driver btusb
>> Dez 28 23:03:40 einstein kernel: r8169 0000:04:00.0 eth0: RTL8125B, 18:c0:4d:d9:84:b5, XID 641, IRQ 101 (1 total)
>> Dez 28 23:03:40 einstein kernel: r8169 0000:04:00.0 eth0: jumbo features [frames: 16362 bytes, tx checksumming: ko]
>> Dez 28 23:03:40 einstein kernel: iwlwifi 0000:05:00.0: loaded firmware version 77.3cda2a2c.0 cc-a0-77.ucode op_mode iwlmvm
>> Dez 28 23:03:40 einstein kernel: snd_hda_intel 0000:06:00.1: Handle vga_switcheroo audio client
>> Dez 28 23:03:40 einstein kernel: snd_hda_intel 0000:06:00.1: Force to non-snoop mode
>> Dez 28 23:03:40 einstein kernel: snd_hda_intel 0000:08:00.4: enabling device (0000 -> 0002)
>> Dez 28 23:03:40 einstein kernel: r8169 0000:04:00.0 eno1: renamed from eth0
>> Dez 28 23:03:40 einstein kernel: EDAC MC0: Giving out device to module amd64_edac controller F19h_M21h: DEV 0000:00:18.3 (INTERRUPT)
>> Dez 28 23:03:40 einstein kernel: EDAC amd64: F19h_M21h detected (node 0).
>> Dez 28 23:03:40 einstein kernel: EDAC MC: UMC0 chip selects:
>> Dez 28 23:03:40 einstein kernel: EDAC amd64: MC: 0:     0MB 1:     0MB
>> Dez 28 23:03:40 einstein kernel: EDAC amd64: MC: 2: 16384MB 3: 16384MB
>> Dez 28 23:03:40 einstein kernel: EDAC MC: UMC1 chip selects:
>> Dez 28 23:03:40 einstein kernel: EDAC amd64: MC: 0:     0MB 1:     0MB
>> Dez 28 23:03:40 einstein kernel: EDAC amd64: MC: 2: 16384MB 3: 16384MB
>> Dez 28 23:03:40 einstein kernel: amd_atl: AMD Address Translation Library initialized
>> Dez 28 23:03:40 einstein kernel: input: HDA ATI HDMI HDMI/DP,pcm=3 as /devices/pci0000:00/0000:00:03.1/0000:06:00.1/sound/card1/input7
>> Dez 28 23:03:40 einstein kernel: input: HDA ATI HDMI HDMI/DP,pcm=7 as /devices/pci0000:00/0000:00:03.1/0000:06:00.1/sound/card1/input8
>> Dez 28 23:03:40 einstein kernel: input: HDA ATI HDMI HDMI/DP,pcm=8 as /devices/pci0000:00/0000:00:03.1/0000:06:00.1/sound/card1/input9
>> Dez 28 23:03:40 einstein kernel: input: HDA ATI HDMI HDMI/DP,pcm=9 as /devices/pci0000:00/0000:00:03.1/0000:06:00.1/sound/card1/input10
>> Dez 28 23:03:40 einstein kernel: input: HDA ATI HDMI HDMI/DP,pcm=10 as /devices/pci0000:00/0000:00:03.1/0000:06:00.1/sound/card1/input11
>> Dez 28 23:03:40 einstein kernel: input: HDA ATI HDMI HDMI/DP,pcm=11 as /devices/pci0000:00/0000:00:03.1/0000:06:00.1/sound/card1/input12
>> Dez 28 23:03:40 einstein kernel: intel_rapl_common: Found RAPL domain package
>> Dez 28 23:03:40 einstein kernel: intel_rapl_common: Found RAPL domain core
>> Dez 28 23:03:40 einstein kernel: Bluetooth: hci0: Found device firmware: intel/ibt-20-1-3.sfi
>> Dez 28 23:03:40 einstein kernel: Bluetooth: hci0: Boot Address: 0x24800
>> Dez 28 23:03:40 einstein kernel: Bluetooth: hci0: Firmware Version: 193-33.24
>> Dez 28 23:03:40 einstein kernel: Bluetooth: hci0: Firmware already loaded
>> Dez 28 23:03:40 einstein kernel: Bluetooth: hci0: HCI LE Coded PHY feature bit is set, but its usage is not supported.
>> Dez 28 23:03:40 einstein kernel: snd_hda_codec_alc882 hdaudioC2D0: autoconfig for ALC1220: line_outs=3 (0x14/0x15/0x16/0x0/0x0) type:line
>> Dez 28 23:03:40 einstein kernel: snd_hda_codec_alc882 hdaudioC2D0:    speaker_outs=0 (0x0/0x0/0x0/0x0/0x0)
>> Dez 28 23:03:40 einstein kernel: snd_hda_codec_alc882 hdaudioC2D0:    hp_outs=1 (0x1b/0x0/0x0/0x0/0x0)
>> Dez 28 23:03:40 einstein kernel: snd_hda_codec_alc882 hdaudioC2D0:    mono: mono_out=0x0
>> Dez 28 23:03:40 einstein kernel: snd_hda_codec_alc882 hdaudioC2D0:    dig-out=0x1e/0x0
>> Dez 28 23:03:40 einstein kernel: snd_hda_codec_alc882 hdaudioC2D0:    inputs:
>> Dez 28 23:03:40 einstein kernel: snd_hda_codec_alc882 hdaudioC2D0:      Rear Mic=0x18
>> Dez 28 23:03:40 einstein kernel: snd_hda_codec_alc882 hdaudioC2D0:      Front Mic=0x19
>> Dez 28 23:03:40 einstein kernel: snd_hda_codec_alc882 hdaudioC2D0:      Line=0x1a
>> Dez 28 23:03:40 einstein kernel: pps_core: LinuxPPS API ver. 1 registered
>> Dez 28 23:03:40 einstein kernel: pps_core: Software ver. 5.3.6 - Copyright 2005-2007 Rodolfo Giometti <giometti@linux.it>
>> Dez 28 23:03:40 einstein kernel: PTP clock support registered
>> Dez 28 23:03:40 einstein kernel: input: HD-Audio Generic Rear Mic as /devices/pci0000:00/0000:00:08.1/0000:08:00.4/sound/card2/input13
>> Dez 28 23:03:40 einstein kernel: input: HD-Audio Generic Front Mic as /devices/pci0000:00/0000:00:08.1/0000:08:00.4/sound/card2/input14
>> Dez 28 23:03:40 einstein kernel: input: HD-Audio Generic Line as /devices/pci0000:00/0000:00:08.1/0000:08:00.4/sound/card2/input15
>> Dez 28 23:03:40 einstein kernel: input: HD-Audio Generic Line Out Front as /devices/pci0000:00/0000:00:08.1/0000:08:00.4/sound/card2/input16
>> Dez 28 23:03:40 einstein kernel: input: HD-Audio Generic Line Out Surround as /devices/pci0000:00/0000:00:08.1/0000:08:00.4/sound/card2/input17
>> Dez 28 23:03:40 einstein kernel: input: HD-Audio Generic Line Out CLFE as /devices/pci0000:00/0000:00:08.1/0000:08:00.4/sound/card2/input18
>> Dez 28 23:03:40 einstein kernel: input: HD-Audio Generic Front Headphone as /devices/pci0000:00/0000:00:08.1/0000:08:00.4/sound/card2/input19
>> Dez 28 23:03:40 einstein kernel: iwlwifi 0000:05:00.0: Detected RF HR B3, rfid=0x10a100
>> Dez 28 23:03:40 einstein kernel: iwlwifi 0000:05:00.0: base HW address: 08:5b:d6:d0:3a:8b
>> Dez 28 23:03:40 einstein kernel: iwlwifi 0000:05:00.0 wlp5s0: renamed from wlan0
>> Dez 28 23:03:40 einstein kernel: BTRFS: device fsid cbf8e37b-2095-4f42-a709-5a9f72a34610 devid 1 transid 914 /dev/nvme0n1p2 (259:2) scanned by mount (921)
>> Dez 28 23:03:40 einstein kernel: BTRFS info (device nvme0n1p2): first mount of filesystem cbf8e37b-2095-4f42-a709-5a9f72a34610
>> Dez 28 23:03:40 einstein kernel: BTRFS info (device nvme0n1p2): using xxhash64 checksum algorithm
>> Dez 28 23:03:40 einstein kernel: BTRFS info (device nvme0n1p2): enabling ssd optimizations
>> Dez 28 23:03:40 einstein kernel: BTRFS info (device nvme0n1p2): turning on async discard
>> Dez 28 23:03:40 einstein kernel: BTRFS info (device nvme0n1p2): enabling free space tree
>> Dez 28 23:03:41 einstein kernel: usb 1-6.1: set resolution quirk: cval->res = 384
>> Dez 28 23:03:41 einstein kernel: usbcore: registered new interface driver snd-usb-audio
>> Dez 28 23:03:41 einstein kernel: uvcvideo 1-6.1:1.0: Found UVC 1.00 device <unnamed> (046d:0825)
>> Dez 28 23:03:41 einstein kernel: usbcore: registered new interface driver uvcvideo
>> Dez 28 23:03:42 einstein kernel: amdgpu: Virtual CRAT table created for CPU
>> Dez 28 23:03:42 einstein kernel: amdgpu: Topology: Add CPU node
>> Dez 28 23:03:42 einstein kernel: amdgpu 0000:06:00.0: initializing kernel modesetting (PITCAIRN 0x1002:0x6819 0x174B:0xE221 0x00).
>> Dez 28 23:03:42 einstein kernel: amdgpu 0000:06:00.0: register mmio base: 0xFCE00000
>> Dez 28 23:03:42 einstein kernel: amdgpu 0000:06:00.0: register mmio size: 262144
>> Dez 28 23:03:42 einstein kernel: amdgpu 0000:06:00.0: detected ip block number 0 <common_v1_0_0> (si_common)
>> Dez 28 23:03:42 einstein kernel: amdgpu 0000:06:00.0: detected ip block number 1 <gmc_v6_0_0> (gmc_v6_0)
>> Dez 28 23:03:42 einstein kernel: amdgpu 0000:06:00.0: detected ip block number 2 <ih_v1_0_0> (si_ih)
>> Dez 28 23:03:42 einstein kernel: amdgpu 0000:06:00.0: detected ip block number 3 <gfx_v6_0_0> (gfx_v6_0)
>> Dez 28 23:03:42 einstein kernel: amdgpu 0000:06:00.0: detected ip block number 4 <sdma_v1_0_0> (si_dma)
>> Dez 28 23:03:42 einstein kernel: amdgpu 0000:06:00.0: detected ip block number 5 <smu_v6_0_0> (si_dpm)
>> Dez 28 23:03:42 einstein kernel: amdgpu 0000:06:00.0: detected ip block number 6 <dce_v1_0_0> (dm)
>> Dez 28 23:03:42 einstein kernel: amdgpu 0000:06:00.0: detected ip block number 7 <uvd_v3_1_0> (uvd_v3_1)
>> Dez 28 23:03:42 einstein kernel: amdgpu 0000:06:00.0: detected ip block number 8 <vce_v1_0_0> (vce_v1_0)
>> Dez 28 23:03:42 einstein kernel: FAT-fs (nvme0n1p1): Volume was not properly unmounted. Some data may be corrupt. Please run fsck.
>> Dez 28 23:03:42 einstein kernel: amdgpu 0000:06:00.0: Fetched VBIOS from ROM BAR
>> Dez 28 23:03:42 einstein kernel: amdgpu 0000:06:00.0: [drm] ATOM BIOS: 113-221PROHE-X02, build: 234026  , ver: 015.022.000.001.000000, 2012/07/18
>> Dez 28 23:03:42 einstein kernel: amdgpu 0000:06:00.0: Found VCE firmware Version: 50.0 Binary ID: 1
>> Dez 28 23:03:42 einstein kernel: kfd kfd: PITCAIRN  not supported in kfd
>> Dez 28 23:03:42 einstein kernel: Console: switching to colour dummy device 160x50
>> Dez 28 23:03:42 einstein kernel: amdgpu 0000:06:00.0: vgaarb: deactivate vga console
>> Dez 28 23:03:42 einstein kernel: amdgpu 0000:06:00.0: Trusted Memory Zone (TMZ) feature not supported
>> Dez 28 23:03:42 einstein kernel: amdgpu 0000:06:00.0: [drm] PCIE gen 3 link speeds already enabled
>> Dez 28 23:03:42 einstein kernel: amdgpu 0000:06:00.0: vm size is 256 GB, 2 levels, block size is 10-bit, fragment size is 9-bit
>> Dez 28 23:03:42 einstein kernel: amdgpu 0000:06:00.0: VRAM: 2048M 0x000000F400000000 - 0x000000F47FFFFFFF (2048M used)
>> Dez 28 23:03:42 einstein kernel: amdgpu 0000:06:00.0: GART: 1024M 0x0000000000000000 - 0x000000003FFFFFFF
>> Dez 28 23:03:42 einstein kernel: amdgpu 0000:06:00.0: [drm] Detected VRAM RAM=2048M, BAR=256M
>> Dez 28 23:03:42 einstein kernel: amdgpu 0000:06:00.0: [drm] RAM width 256bits GDDR5
>> Dez 28 23:03:42 einstein kernel: amdgpu 0000:06:00.0:  2048M of VRAM memory ready
>> Dez 28 23:03:42 einstein kernel: amdgpu 0000:06:00.0:  32096M of GTT memory ready.
>> Dez 28 23:03:42 einstein kernel: amdgpu 0000:06:00.0: [drm] GART: num cpu pages 262144, num gpu pages 262144
>> Dez 28 23:03:42 einstein kernel: amdgpu 0000:06:00.0: [drm] PCIE GART of 1024M enabled (table at 0x000000F40FE00000).
>> Dez 28 23:03:42 einstein kernel: amdgpu 0000:06:00.0: [drm] Internal thermal controller with fan control
>> Dez 28 23:03:42 einstein kernel: amdgpu 0000:06:00.0: [drm] si dpm initialized
>> Dez 28 23:03:42 einstein kernel: amdgpu 0000:06:00.0: [drm] Found UVD firmware Version: 64.0 Family ID: 13
>> Dez 28 23:03:42 einstein kernel: AMD-Vi: IOMMU 0000:00:00.2: Completion-Wait loop timed out
>> Dez 28 23:03:42 einstein kernel: AMD-Vi: IOMMU 0000:00:00.2: Completion-Wait loop timed out
>> Dez 28 23:03:43 einstein kernel: AMD-Vi: IOMMU 0000:00:00.2: Completion-Wait loop timed out
>> Dez 28 23:03:43 einstein kernel: clocksource: Watchdog remote CPU 5 read timed out
>> Dez 28 23:03:43 einstein kernel: AMD-Vi: IOMMU 0000:00:00.2: Completion-Wait loop timed out
>> Dez 28 23:03:43 einstein kernel: AMD-Vi: IOMMU 0000:00:00.2: Completion-Wait loop timed out
>> Dez 28 23:03:43 einstein kernel: amdgpu 0000:06:00.0: [drm] Display Core v3.2.401 initialized on DCE 6.0
>> Dez 28 23:03:43 einstein kernel: AMD-Vi: IOMMU 0000:00:00.2: Completion-Wait loop timed out
>> Dez 28 23:03:43 einstein kernel: snd_hda_intel 0000:06:00.1: bound 0000:06:00.0 (ops amdgpu_dm_audio_component_bind_ops [amdgpu])
>> Dez 28 23:03:43 einstein kernel: BTRFS error (device dm-0): block group 4325376000 has unexpected free space key type 186, expected 199
>> Dez 28 23:03:43 einstein kernel: AMD-Vi: IOMMU 0000:00:00.2: Completion-Wait loop timed out
>> Dez 28 23:03:43 einstein kernel: AMD-Vi: IOMMU 0000:00:00.2: Completion-Wait loop timed out
>> Dez 28 23:03:43 einstein kernel: AMD-Vi: IOMMU 0000:00:00.2: Completion-Wait loop timed out
>> Dez 28 23:03:43 einstein kernel: BTRFS error (device dm-0): bad tree block start, mirror 1 want 448118784 have 2900814623989084047
>> Dez 28 23:03:43 einstein kernel: iommu ivhd0: AMD-Vi: Raw event: evt[0]=0x00000600, evt[1]=0x70000000, evt[2]=0x00364a60, evt[3]=0x00000001
>> Dez 28 23:03:43 einstein kernel: iommu ivhd0: AMD-Vi: Event logged [IOTLB_INV_TIMEOUT device=0000:06:00.0 address=0x100364a60]
>> Dez 28 23:03:43 einstein kernel: BTRFS error (device dm-0): bad tree block start, mirror 1 want 146247254016 have 14495735558984859364
>> Dez 28 23:03:43 einstein kernel: BTRFS info (device dm-0): read error corrected: root 1 ino 1 off 146247254016 (dev /dev/mapper/nvme0n1p3-encrypted sector 285655552)
>> Dez 28 23:03:43 einstein kernel: BTRFS error (device dm-0): parent transid verify failed on logical 539219181568 mirror 1 wanted 351566 found 7950327668746428880
>> Dez 28 23:03:45 einstein kernel: 8021q: 802.1Q VLAN Support v1.8
>> Dez 28 23:03:45 einstein kernel: r8169 0000:04:00.0 eno1: PHY [r8169-0-400:00] driver [Realtek Internal NBASE-T PHY] (irq=MAC)
>> Dez 28 23:03:45 einstein kernel: r8169 0000:04:00.0 eno1: configuring for phy/internal link mode
>> Dez 28 23:03:45 einstein kernel: [drm:dm_helpers_read_local_edid [amdgpu]] *ERROR* EDID err: 2, on connector: HDMI-A-1
>> Dez 28 23:03:45 einstein kernel: amdgpu 0000:06:00.0: [drm] *ERROR* No EDID read.
>> Dez 28 23:03:45 einstein kernel: amdgpu 0000:06:00.0: [drm] UVD initialized successfully.
>> Dez 28 23:03:45 einstein kernel: amdgpu 0000:06:00.0: VCE initialized successfully.
>> Dez 28 23:03:45 einstein kernel: amdgpu 0000:06:00.0: SE 2, SH per SE 2, CU per SH 5, active_cu_number 16
>> Dez 28 23:03:46 einstein kernel: amdgpu 0000:06:00.0: Runtime PM not available
>> Dez 28 23:03:46 einstein kernel: amdgpu 0000:06:00.0: [drm] Registered 6 planes with drm panic
>> Dez 28 23:03:46 einstein kernel: [drm] Initialized amdgpu 3.65.0 for 0000:06:00.0 on minor 1
>> Dez 28 23:03:46 einstein kernel: fbcon: amdgpudrmfb (fb0) is primary device
>> Dez 28 23:03:46 einstein kernel: Console: switching to colour frame buffer device 240x67
>> Dez 28 23:03:46 einstein kernel: amdgpu 0000:06:00.0: [drm] fb0: amdgpudrmfb frame buffer device
>> Dez 28 23:03:47 einstein kernel: r8169 0000:04:00.0 eno1: Link is Up - 1Gbps/Full - flow control rx/tx
>> Dez 28 23:04:18 einstein kernel: BTRFS info (device nvme0n1p2): last unmount of filesystem cbf8e37b-2095-4f42-a709-5a9f72a34610
>> Dez 28 23:04:19 einstein kernel: watchdog: watchdog0: watchdog did not stop!
>> Dez 28 23:04:19 einstein systemd-shutdown[1]: Using hardware watchdog /dev/watchdog0: 'SP5100 TCO timer', version 0.
>> Dez 28 23:04:19 einstein systemd-shutdown[1]: Watchdog running with a hardware timeout of 10min.
>> Dez 28 23:04:19 einstein systemd-shutdown[1]: Syncing filesystems and block devices.
>> Dez 28 23:04:19 einstein systemd-shutdown[1]: Sending SIGTERM to remaining processes...
>> Dez 28 23:04:19 einstein systemd-journald[681]: Received SIGTERM from PID 1 (systemd-shutdow).
