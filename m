Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796759197;
	b=bqV+J+KTgriWB7soOnV0SPyc0LaGhu7PopOPDx4yF8mn+0oOf5F72xf3XddBEil75SVe
	 8NHsNyFD8UcnHsrQjN0Ijen4+VSryvHvmnuSKMq/4eJNTbk011HjLIVgNuQ6cuS9uo1EV
	 +6Lk3WfDjZ62BRNdKKjnE6AiqNajaUzaRfwt5/tua0sqqFXpIu+qTon7cw7hrFXGy93DZ
	 1fHmwzm+yMB/J4tu6ZHecH9CaZo+2LURvNw0pOl1cox+qv1QZSReSwnS43D4c8uY6iOT1
	 7SAc0Ak8P/tbhzv7coGu2I79ml3upRK3DGfASkmvVje0H/xw5Ey6HwOe2Rr8/V+1c+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759197;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=11Y59W8MNmOZT8T+u6JIFE0jFTn6Ejd4brRGtWP1Jj8=;
	b=BJ2MgFKcsemH1tCRLBgq1pUlQ/zN5c1QRVhqK/W/HYzjt+/4GB8W3ghq5JkEjG750zHU
	 tPQP15YV23LzbriDR45j19aV1iDVab1TkVokqW71oyrI5SOsvy4IKs6LYaC1+yhqznOvF
	 Q/NfGUOPG5NZgBcQ8/HmG2BXgBnYgYtAC9whvk1xNxoZJzssrnSk97kM2+fn9SqhqSCmx
	 ZUeDw8xsPDrhlQunOJqQrYvG/W6u0iEzPmJuDyXJgAWdC+So+Foi1KMea01cLhcvTo8qK
	 Q0s3jOmVcss4DA17Iw4quoycLjPGCxAF+Bx9KSw5Hkqklpfr7YZmurIy63DwTCPxlaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="X9C2Zva/";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B6C0B606A31D;
	Tue,  8 Dec 2026 19:46:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6C0B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=X9C2Zva/
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 338EB1476;
	Tue,  8 Dec 2026 11:46:33 -0800 (PST)
Received: from [10.57.91.164] (unknown [10.57.91.164])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 5EC0A3F632;
	Tue,  8 Dec 2026 11:46:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796759195; bh=2xgPllevxds09BxF1zjJhDbBMpMvwnjX/VvAJetbjRk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=X9C2Zva/y+fflloGOhTsMAbu0MApd/jjO4KrUEUYNWSM0r5GO9InxmB0ahgc5ttVZ
	 PlsqS6DfypawnmJlwD4AQCMDvxVlCmmYvzmr8pnjxf2nhY+2uE6hB94ZLdAZ4ta7Yq
	 7m77QqCKdLM76FfvLcvp/wVqcWMheHVmIKv/7Clc=
Message-ID: <84d6edb4-b85c-405d-b22c-693d4ea5451a@arm.com>
Date: Tue, 8 Dec 2026 19:46:31 +0000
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
Subject: Re: iommu/vt-d: data corruption, AHCI gets IOVAs inside its RMRR (HP
 Gen8)
To: Pe3k <pe3cek@gmail.com>, Baolu Lu <baolu.lu@linux.intel.com>
Cc: iommu@lists.linux.dev, David Woodhouse <dwmw2@infradead.org>,
 Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Damien Le Moal <dlemoal@kernel.org>, Niklas Cassel <cassel@kernel.org>,
 regressions@lists.linux.dev, Jerry Snitselaar <jsnitsel@redhat.com>
References: <CAGvcwsDdKSZe0reeuT0eQabaSbM6+KAfwFimxiqhvKrjD2nQeg@mail.gmail.com>
 <3304e166-c2e6-4bda-bc75-46ca73f836e1@linux.intel.com>
 <CAGvcwsDMECLevqiy5iY2LOpPAoFknYVp+bJ+HDX8YemdzeUJCA@mail.gmail.com>
 <CAGvcwsBkQbYmHpMGHT3oRYKZDs+5VBJRFK9YJOGDJxh9WCtmZw@mail.gmail.com>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <CAGvcwsBkQbYmHpMGHT3oRYKZDs+5VBJRFK9YJOGDJxh9WCtmZw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 2026-12-08 5:20 pm, Pe3k wrote:
> Hi Baolu, Robin,
> 
> A gentle ping on this one. The one-line change in iommu_dma_init_domain()
> (Jerry's 2024 patch, Cc'd now) fixed the silent data corruption on my
> Gen8, as reported on 27 Nov; I have not seen a patch posted since.
> 
> Is there a direction you would accept? If Robin's late-joiner concern is
> the blocker, would it be enough to reserve the regions only while the
> domain has no mappings yet, and to warn (or refuse the attach) when a
> device with reserved regions joins a domain that is already in use?

Yeah, the trouble is that "already in use" turns out to be quite hard to 
reliably determine at the domain level without some kind of flag or 
refcount that then keeps undesirably serialising users long after it's 
stopped being meaningful.

As I think I've said at least once before on one of these threads, the 
real problem is that iommu_dma_init_domain() is still a relic of when 
iommu-dma was a helper library for arch code... There's an awkward mix 
of per-domain and per-client-device stuff in there that wants to be 
carefully untangled (e.g. I think iommu_dma_init_options() might really 
be domain scope even though it's looking up in a device?) so that it can 
now be tied in to the appropriate points of the current 
iommu_setup_default_domain() flow. At that point we should finally be in 
a position to know whether we are in the deferred setup path via 
bus_set_iommu(), or the hotplug/notifier path, although looking at the 
latter, I thought we warned when hotplugging a device with RESV_DIRECT 
into an existing domain where they may conflict, but apparently not :/

Thanks,
Robin.

> 
> The spare machine is still set up, so I can test any patch within a day
> or two.
> 
> Thanks,
> Peter
> 
> On Fri, Nov 27, 2026 at 11:13 AM Pe3k <pe3cek@gmail.com> wrote:
>>
>> added regressions@lists.linux.dev
>> removed linux-ide@vger.kernel.org
>>
>> Hi Baolu,
>>
>> Thanks, that is the same bug, and Renato's analysis matches what I see.
>> In case you missed it in the other branch of this thread: I bisected it
>> to c588072bba6b ("iommu/vt-d: Convert intel iommu driver to the iommu
>> ops"). Its parent c062db039f40 is clean, and so is 5.10. Before that
>> commit, VT-d reserved the RMRRs in the IOVA space itself.
>>
>> I tested the one-line change on the spare Gen8: v7.4-rc4 plus
>>
>> - return 0;
>> + return iova_reserve_iommu_regions(dev, domain);
>>
>> in the already-initialised branch of iommu_dma_init_domain(). Same
>> setup as before: intel_iommu=on, translated default domain (group 10 is
>> DMA-FQ with 00:1f.0 and 00:1f.2), 6 parallel copies of a 10 GiB file,
>> and an iommu:map trace filtered to 0xf1f7e000-0xf1f94fff.
>>
>>    v7.4-rc4 + patch, two boots: clean both times. 0 of 6 copies bad,
>>        no DMAR errors, no failed ATA commands, no WARN, and the trace
>>        shows no mapping inside the RMRR.
>>    v7.4-rc4 unpatched, same machine and load: 1 of 6 copies bad (8 MiB
>>        of zeros), 64 failed commands with "Emask 0x40 (internal error)"
>>        (40 READ, 24 WRITE FPDMA QUEUED), and the trace shows
>>        iova=0xf1f7e000 size=0 from iommu_dma_map_sg <= ata_qc_issue.
>>
>> So the change fixes this machine. I know Robin's concern from the 2024
>> thread (Jerry Snitselaar's patch, same change), that a device may join
>> after the domain is already in use, when reserve_iova() is no longer
>> safe. This test does not cover that case. On this machine both
>> functions are added to the group in bus_iommu_probe(), before any of
>> them has DMA ops or a driver.
>>
>> I can test further patches on this machine.
>>
>> Thanks,
>> Peter
>>
>> On Fri, Nov 27, 2026 at 6:38 AM Baolu Lu <baolu.lu@linux.intel.com> wrote:
>>>
>>> On 11/25/26 02:08, Pe3k wrote:
>>>> Hi,
>>>>
>>>> On the HP ProLiant MicroServer Gen8 (Xeon E3-1265L V2, C204, BIOS J06
>>>> 04/04/2019) the AHCI controller is handed IOVAs inside an RMRR that the
>>>> firmware declares for it. With the default translated DMA domain this
>>>> corrupts disk data on every boot under write load. iommu=pt avoids it.
>>>> Seen on two machines of this model, on 6.12.118, 7.3.4 and 7.4-rc4.
>>>>
>>>> Topology
>>>> --------
>>>> 00:1f.0 ISA bridge [8086:1c54] and 00:1f.2 AHCI [8086:1c02] share IOMMU
>>>> group 10 (DMA-FQ), probed in that order. The group's reserved_regions
>>>> include "0xf1f7e000 0xf1f94fff direct". The DMAR RMRRs covering that
>>>> range list 00:1f.2 in their device scope, but not 00:1f.0.
>>>>
>>>> 6.12.118 (default cmdline)
>>>> --------------------------
>>>> Once per boot, ~20 min into sustained writes, 23 errors (21 + 2):
>>>>
>>>>     DMAR: ERROR: DMA PTE for vPFN 0xf1f80 already set (to f1f80003 not 167119001)
>>>>
>>>> from AHCI writeback (ata_qc_issue -> iommu_dma_map_sg). Each one is a
>>>> 4 KiB page that reaches the disk with wrong content: mostly zeros, some
>>>> with firmware data from the RMRR. No I/O error is reported.
>>>>
>>>> 7.3.4 and 7.4-rc4 (default cmdline)
>>>> -----------------------------------
>>>> No DMAR errors. Instead 64-84 writes per boot fail before reaching the
>>>> device:
>>>>
>>>>     ata2.00: failed command: WRITE FPDMA QUEUED
>>>>     ... res 40/00:00:00:00:00/00:00:00:00:00/00 Emask 0x40 (internal error)
>>>>
>>>> followed by I/O errors and 4-8 MiB of zeros in written files. In one
>>>> 7.3.4 run the machine also took an NMI (iLO: "Unrecoverable System
>>>> Error (NMI)"). An iommu:map trace filtered to the RMRR shows the cause:
>>>>
>>>>     map: IOMMU: iova=0x00000000f1f7e000 - 0x00000000f1f7e000
>>>> paddr=0x00000001c94d6000 size=0
>>>>      => iommu_map_nosync <= iommu_map_sg <= iommu_dma_map_sg
>>>>      <= dma_map_sg_attrs <= ata_qc_issue
>>>>
>>>> With iommu=pt both 6.12 and 7.3.4 run clean.
>>>>
>>>> Suspected cause (not verified in the source)
>>>> --------------------------------------------
>>>> The domain's IOVA reservations seem to come from the device that
>>>> initialises it (00:1f.0, no RMRR). When 00:1f.2 joins the domain, its
>>>> RMRRs are identity-mapped but never reserved in the IOVA allocator.
>>>>
>>>> Reproducer
>>>> ----------
>>>> Fresh boot, ext4 on an AHCI disk, 6 parallel cp of a 10 GiB random
>>>> file, sync, drop_caches, compare hashes. Fails within ~25 minutes.
>>>>
>>>> I can test patches on a spare machine of this model. Full logs, the
>>>> DMAR table and traces are available on request.
>>>>
>>>> I used Claude Code to run the tests, analyse the
>>>> logs and draft this report. The results and logs are from my own
>>>> machines, and I have reviewed the report.
>>>
>>> This seems to have been root-caused in this thread:
>>>
>>> https://lore.kernel.org/linux-iommu/02b201dd5ea3$02b88430$08298c90$@machelett.com/
>>>
>>> A fix patch has also been posted:
>>>
>>> https://lkml.iu.edu/2411.1/00575.html
>>>
>>> Perhaps you could give that patch a try?
>>>
>>> Thanks,
>>> baolu
>>
>>
>>
>> --
> 
> 
> 
> --

