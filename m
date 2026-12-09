Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833180;
	b=1p5fYm7fandFRRrdtkKumDDkbl7Ht9Y2grjIa9KAte6skTyC87z0kPCgCP6z6h5N0sro
	 TTsQ5QGa0BtHjE4ndGfftAuCHnYF4QaaOL8SySA3uKzcWwmuh6s65R4AAu4EKaDBjvyHe
	 JVtTpLTTSGAvB8Bh+5vogfX5AFttJi6tMFHQzumEKtKhzYSuLegclDUzS0KwA5A7V+sIg
	 p0m0bqTlalCnCPkm4MnQHvb0dXIDHaCnIGdg6zRjQqLvT2Cm/2nBfuJt/xzOKCZ7ikNO+
	 52thYBjKng53aFaaogEBAyT4xs9AW4sMznwbp4YuQBbWUTliHa+EHCzOPU7WbadETTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833180;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=OPb2lvV4HFDZ2ZyhNq8/jwB5MnkPkp+griZJGjJXW9Y=;
	b=KvRvnSMI+yjye1q56vdv2B1FpT119iA6EgftMqnLc/pkMReRUoc60j2j+Z+DV3BzSPA2
	 5EFzh5a/HFz39P/p4Z8c+qq8zGQ1hH1e/8HT6Svd8M4cBX9keSdO6FZ6Yn/m9WDadBGfd
	 S2MK67FYZp4qDG74XhZXKYmXnbOvZHF/c4jpWHL6jwP8Gxxm8GhN/VFtcB5D9kc5X9rPD
	 KhzGzf0vY5qQcgJzgiwJUymt+jra0bOmQ5wbPa1Og3f+apQyy9HAZLm5K8wyz4/zzQZyd
	 keaOu99Sp+0F6I7qpiFrz5NHorXp9ydMgLD9hJpCVDnoBNiiINPtUf1Orox6Iu262vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Q1odLnAU;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1AE95606A31D;
	Wed,  9 Dec 2026 16:19:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AE95606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Q1odLnAU
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 980F4143D;
	Wed,  9 Dec 2026 08:19:36 -0800 (PST)
Received: from [10.2.212.23] (e121345-lin.cambridge.arm.com [10.2.212.23])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id DE7223F7B4;
	Wed,  9 Dec 2026 08:19:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796833179; bh=abEtnfRB1818MCaHdr8rfsaw2e1NIFEJuttD84sl9pM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Q1odLnAUIWU+AGFQ3+7A8g7JvVmLafNzSP/WzR/KQxKtGIAOqyX1gvkG31oDECFFQ
	 12VqM2ZfruflyWn4tE5+fpN+wH9wniL6fQNrxRxSX6JJLFqXZSqJj0NvwOiCc3KSGn
	 K7HMZ8qW/hZInkopBpG26EWpV/JyzejfXEpSQbPY=
Message-ID: <4cf3ea0f-2aea-4d55-a460-2b16d9f20464@arm.com>
Date: Wed, 9 Dec 2026 16:19:29 +0000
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
 <84d6edb4-b85c-405d-b22c-693d4ea5451a@arm.com>
 <CAGvcwsDGF5ZO+NFigkYcMemr5OmfeSkgvFFMdnSiX_R1sb19TA@mail.gmail.com>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <CAGvcwsDGF5ZO+NFigkYcMemr5OmfeSkgvFFMdnSiX_R1sb19TA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 09/12/2026 6:09 am, Pe3k wrote:
> Hi Robin,
> 
> Thanks for the explanation. Understood that the real fix is untangling
> iommu_dma_init_domain() into its domain and device parts and hooking it
> into iommu_setup_default_domain(), and that this is not a quick change.
> 
> Since the current behaviour silently corrupts disk data on these
> machines (since 5.11), would a minimal interim fix be acceptable for
> mainline and stable until then? For example the one-line change, or a
> variant limited to the boot-time probe path. Or is it better to wait
> for the rework?

Yeah, we really should do something for stable, but having had a quick 
play with trying to pass extra flags through the existing flow, it seems 
hard to do something sufficiently simple from the iommu-dma end that 
isn't also horribly sketchy and liable to attract dozens more patches 
attempting to "fix" it further...

While it's still a pretty yucky option, given that it does seem to be 
isolated to these particular HP systems, I wonder if a quirk in 
intel_iommu might be the least-troublesome workaround for right now? It 
seems that intel_iommu_get_resv_regions() already makes RMRRs common 
among devices downstream of a conventional PCI bridge, so doing the same 
thing for functions of a conventional PCI device on the root bus - which 
according to the logs on the bugzilla appears to be what we have here - 
seems like it could be simple and justifiable enough? Baolu, how much 
would you hate that idea?

Cheers,
Robin.

> Either way, I will keep the spare machine set up and can test the
> rework, or any interim patch, on it.
> 
> Thanks,
> Peter
> 
> On Tue, Dec 8, 2026 at 8:46 PM Robin Murphy <robin.murphy@arm.com> wrote:
>>
>> On 2026-12-08 5:20 pm, Pe3k wrote:
>>> Hi Baolu, Robin,
>>>
>>> A gentle ping on this one. The one-line change in iommu_dma_init_domain()
>>> (Jerry's 2024 patch, Cc'd now) fixed the silent data corruption on my
>>> Gen8, as reported on 27 Nov; I have not seen a patch posted since.
>>>
>>> Is there a direction you would accept? If Robin's late-joiner concern is
>>> the blocker, would it be enough to reserve the regions only while the
>>> domain has no mappings yet, and to warn (or refuse the attach) when a
>>> device with reserved regions joins a domain that is already in use?
>>
>> Yeah, the trouble is that "already in use" turns out to be quite hard to
>> reliably determine at the domain level without some kind of flag or
>> refcount that then keeps undesirably serialising users long after it's
>> stopped being meaningful.
>>
>> As I think I've said at least once before on one of these threads, the
>> real problem is that iommu_dma_init_domain() is still a relic of when
>> iommu-dma was a helper library for arch code... There's an awkward mix
>> of per-domain and per-client-device stuff in there that wants to be
>> carefully untangled (e.g. I think iommu_dma_init_options() might really
>> be domain scope even though it's looking up in a device?) so that it can
>> now be tied in to the appropriate points of the current
>> iommu_setup_default_domain() flow. At that point we should finally be in
>> a position to know whether we are in the deferred setup path via
>> bus_set_iommu(), or the hotplug/notifier path, although looking at the
>> latter, I thought we warned when hotplugging a device with RESV_DIRECT
>> into an existing domain where they may conflict, but apparently not :/
>>
>> Thanks,
>> Robin.
>>
>>>
>>> The spare machine is still set up, so I can test any patch within a day
>>> or two.
>>>
>>> Thanks,
>>> Peter
>>>
>>> On Fri, Nov 27, 2026 at 11:13 AM Pe3k <pe3cek@gmail.com> wrote:
>>>>
>>>> added regressions@lists.linux.dev
>>>> removed linux-ide@vger.kernel.org
>>>>
>>>> Hi Baolu,
>>>>
>>>> Thanks, that is the same bug, and Renato's analysis matches what I see.
>>>> In case you missed it in the other branch of this thread: I bisected it
>>>> to c588072bba6b ("iommu/vt-d: Convert intel iommu driver to the iommu
>>>> ops"). Its parent c062db039f40 is clean, and so is 5.10. Before that
>>>> commit, VT-d reserved the RMRRs in the IOVA space itself.
>>>>
>>>> I tested the one-line change on the spare Gen8: v7.4-rc4 plus
>>>>
>>>> - return 0;
>>>> + return iova_reserve_iommu_regions(dev, domain);
>>>>
>>>> in the already-initialised branch of iommu_dma_init_domain(). Same
>>>> setup as before: intel_iommu=on, translated default domain (group 10 is
>>>> DMA-FQ with 00:1f.0 and 00:1f.2), 6 parallel copies of a 10 GiB file,
>>>> and an iommu:map trace filtered to 0xf1f7e000-0xf1f94fff.
>>>>
>>>>     v7.4-rc4 + patch, two boots: clean both times. 0 of 6 copies bad,
>>>>         no DMAR errors, no failed ATA commands, no WARN, and the trace
>>>>         shows no mapping inside the RMRR.
>>>>     v7.4-rc4 unpatched, same machine and load: 1 of 6 copies bad (8 MiB
>>>>         of zeros), 64 failed commands with "Emask 0x40 (internal error)"
>>>>         (40 READ, 24 WRITE FPDMA QUEUED), and the trace shows
>>>>         iova=0xf1f7e000 size=0 from iommu_dma_map_sg <= ata_qc_issue.
>>>>
>>>> So the change fixes this machine. I know Robin's concern from the 2024
>>>> thread (Jerry Snitselaar's patch, same change), that a device may join
>>>> after the domain is already in use, when reserve_iova() is no longer
>>>> safe. This test does not cover that case. On this machine both
>>>> functions are added to the group in bus_iommu_probe(), before any of
>>>> them has DMA ops or a driver.
>>>>
>>>> I can test further patches on this machine.
>>>>
>>>> Thanks,
>>>> Peter
>>>>
>>>> On Fri, Nov 27, 2026 at 6:38 AM Baolu Lu <baolu.lu@linux.intel.com> wrote:
>>>>>
>>>>> On 11/25/26 02:08, Pe3k wrote:
>>>>>> Hi,
>>>>>>
>>>>>> On the HP ProLiant MicroServer Gen8 (Xeon E3-1265L V2, C204, BIOS J06
>>>>>> 04/04/2019) the AHCI controller is handed IOVAs inside an RMRR that the
>>>>>> firmware declares for it. With the default translated DMA domain this
>>>>>> corrupts disk data on every boot under write load. iommu=pt avoids it.
>>>>>> Seen on two machines of this model, on 6.12.118, 7.3.4 and 7.4-rc4.
>>>>>>
>>>>>> Topology
>>>>>> --------
>>>>>> 00:1f.0 ISA bridge [8086:1c54] and 00:1f.2 AHCI [8086:1c02] share IOMMU
>>>>>> group 10 (DMA-FQ), probed in that order. The group's reserved_regions
>>>>>> include "0xf1f7e000 0xf1f94fff direct". The DMAR RMRRs covering that
>>>>>> range list 00:1f.2 in their device scope, but not 00:1f.0.
>>>>>>
>>>>>> 6.12.118 (default cmdline)
>>>>>> --------------------------
>>>>>> Once per boot, ~20 min into sustained writes, 23 errors (21 + 2):
>>>>>>
>>>>>>      DMAR: ERROR: DMA PTE for vPFN 0xf1f80 already set (to f1f80003 not 167119001)
>>>>>>
>>>>>> from AHCI writeback (ata_qc_issue -> iommu_dma_map_sg). Each one is a
>>>>>> 4 KiB page that reaches the disk with wrong content: mostly zeros, some
>>>>>> with firmware data from the RMRR. No I/O error is reported.
>>>>>>
>>>>>> 7.3.4 and 7.4-rc4 (default cmdline)
>>>>>> -----------------------------------
>>>>>> No DMAR errors. Instead 64-84 writes per boot fail before reaching the
>>>>>> device:
>>>>>>
>>>>>>      ata2.00: failed command: WRITE FPDMA QUEUED
>>>>>>      ... res 40/00:00:00:00:00/00:00:00:00:00/00 Emask 0x40 (internal error)
>>>>>>
>>>>>> followed by I/O errors and 4-8 MiB of zeros in written files. In one
>>>>>> 7.3.4 run the machine also took an NMI (iLO: "Unrecoverable System
>>>>>> Error (NMI)"). An iommu:map trace filtered to the RMRR shows the cause:
>>>>>>
>>>>>>      map: IOMMU: iova=0x00000000f1f7e000 - 0x00000000f1f7e000
>>>>>> paddr=0x00000001c94d6000 size=0
>>>>>>       => iommu_map_nosync <= iommu_map_sg <= iommu_dma_map_sg
>>>>>>       <= dma_map_sg_attrs <= ata_qc_issue
>>>>>>
>>>>>> With iommu=pt both 6.12 and 7.3.4 run clean.
>>>>>>
>>>>>> Suspected cause (not verified in the source)
>>>>>> --------------------------------------------
>>>>>> The domain's IOVA reservations seem to come from the device that
>>>>>> initialises it (00:1f.0, no RMRR). When 00:1f.2 joins the domain, its
>>>>>> RMRRs are identity-mapped but never reserved in the IOVA allocator.
>>>>>>
>>>>>> Reproducer
>>>>>> ----------
>>>>>> Fresh boot, ext4 on an AHCI disk, 6 parallel cp of a 10 GiB random
>>>>>> file, sync, drop_caches, compare hashes. Fails within ~25 minutes.
>>>>>>
>>>>>> I can test patches on a spare machine of this model. Full logs, the
>>>>>> DMAR table and traces are available on request.
>>>>>>
>>>>>> I used Claude Code to run the tests, analyse the
>>>>>> logs and draft this report. The results and logs are from my own
>>>>>> machines, and I have reviewed the report.
>>>>>
>>>>> This seems to have been root-caused in this thread:
>>>>>
>>>>> https://lore.kernel.org/linux-iommu/02b201dd5ea3$02b88430$08298c90$@machelett.com/
>>>>>
>>>>> A fix patch has also been posted:
>>>>>
>>>>> https://lkml.iu.edu/2411.1/00575.html
>>>>>
>>>>> Perhaps you could give that patch a try?
>>>>>
>>>>> Thanks,
>>>>> baolu
>>>>
>>>>
>>>>
>>>> --
>>>
>>>
>>>
>>> --
>>
> 
> 
> --

