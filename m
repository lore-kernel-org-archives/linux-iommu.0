Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796750460;
	b=gNzKTrmRqx+GzTTwBU52/bVSVwCaEz8SD1heiYFI+Uyntu/APRJcEfzBcyN43zHxx6sA
	 QuDarnxP+5XovOaYVtSJv765rsc5pn/3/2cHa/Defvq+B2BnBuAL+GsY3rK08oC/D3QD8
	 W82Yy0I+xkxOzgjIQKen+EjpHtSTH/nwAId2M6/T2EKcCanIL1BsqxiX5VmGuhx86MRuP
	 IsYKg8WDFtxDIQw4Q55XA/mgomAgdsgGm0rD0aKSI0r3HW73n+sVLejHROrGL0iLRiJbW
	 9h0EtXxdV7IoLOLxYCWwhzstqgKiVRSoFO9I5qcW5z5Gxjkgba52Is741fNJty+rc0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750460;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=QWrXuckzWC2IHcRApZYxokYzZ8PTJlaC3BeC5V6y+LA=;
	b=dvjMZ/ds6QS9FtpJtBLlLqAM6NY3u4JQMyCco4pMXJaFGmryIPUWoG6jJrgvCF2sYSTL
	 cN/XCb4cMbiLRmGABdI8obuRE+qsvz3RSBY3jqt8/P9ZxX1sOPGsqWWV/8D3CwXw6joTl
	 LMbA6V8B01wQv/KVJSu8TZIdHCjd6whbFiPctwl8dQvb5cqFYoEmD2xkxCvaYKi/7PI1J
	 1eqDvxBWVmPJmXF+V1AwkB6TA+KvFTZTDwe9zth+qep9NAVauYqKN0of1QwFikEtZv68y
	 Z6iqE1KyPavefrJONvLEsXI5sA6+ey7aU6sEfsK3byr6MnNr0ZqLianfDl1Jl8bHkOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="cNaBP/VY";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B455606A32D
	for <iommu@lists.linux.dev>; Tue,  8 Dec 2026 17:21:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B455606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cNaBP/VY
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38431138772so6788040eec.1
        for <iommu@lists.linux.dev>; Tue, 08 Dec 2026 09:21:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796750459; cv=none;
        d=google.com; s=arc-20260327;
        b=Dauu2bWBms+WDmeHcQUIr2CvR8qUK3r5VzKufdGRtgphAKqGlqMP6aDPWYlT1cyYqY
         3f5XTnFnbSgSjq+0+5QUc8ZGZDQ7SvbwH2aYfUr0El0JkcXtq2WTTQQteN1mzQtOHP0p
         ocRUgRmG4yIOwIhKAj7ylKeqyu9hE/TD+pK+eqcjGOplWFp+8dXoevo68zCbCY9+qNnP
         gpCGZtiye7YE+38ml3O0yARZV9So7W3qMSpEbdDos00rQUGPW2ibiN3dHHgvyiCZaNNV
         hHYtE/9zvTtcz2EzcC7m0YMYj2otareaudLy3m8cBfGwyZJjh2XUiXW/uHldRTMLWLD5
         xPXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QWrXuckzWC2IHcRApZYxokYzZ8PTJlaC3BeC5V6y+LA=;
        fh=bTmifGI/spiHg3ZhAhL4ja3WLaC7VQLRMC97cQInkuE=;
        b=L2fo+5d3IsmNYtnIckCtUGnkVduyu0AMx4GU/hUYpPkgFgzlTpXwSktADKtYahIMtF
         Ofgqb1N5wrHBYHuE/xSWypq/FZLNQuM3wuhv9RWi/sJ9PZKseAHCRBEzPWkA3a16fxER
         iG4Xr8NBeMtI17EWgjllhlX1vQIngpWDCms60f+hUgJp6cMFLYPHZ6zdlwORgDqqPMRA
         orGGPXzpaa7o+1wG/QzoL4FVAcv22uC5EnB+m7076DgwHevMpQrhadBBRafNR86WtRsx
         6n4tEEELofQ9L4WN4Qdhqk+a/BcnepRh6holeInq+dN0QgrhY7Z20K8LXdGFSas9Gfx7
         kOvg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796750459; x=1797355259; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QWrXuckzWC2IHcRApZYxokYzZ8PTJlaC3BeC5V6y+LA=;
        b=cNaBP/VYfWduCYIh/jJaDsQ+mqM0zgqBRq9QTJjtm09qa8elSYfl3t85CNu8oLdjWk
         GrQo0+wN2fZfkF2Bo5r99SFYFXqtWai8UsnahQO6VYmHroYfT3BVchEbxuXHmX9Uregw
         JIWj/oYXaLB9jPx36jKNJ82D2VlwjoJ3vOge3MiWbyOJklTmfWiy8lu7PX3qSEzOv1kg
         8gjEo+pM0YEteehr4Bf3gRpLY32ti1hpYVHlyz1CKF++oQOjjt6n4N1ZiyXKklYgw+mS
         chKItxP5xvavWl1L/MDwP8X2XaPZ+6Mv3dw4anBIacHjM2NJ4Ons2rH5igXkcuznE6rs
         h0lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796750459; x=1797355259;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QWrXuckzWC2IHcRApZYxokYzZ8PTJlaC3BeC5V6y+LA=;
        b=uqMaJGx2FfC8phdr2C22ily9ivfefFaHZ1z2PqE8T0bNwVyMu11M7T1V/QuGtRuzHM
         AtCC6MWeEkuKQRKUyIiv0N6jjzcTtqzsArQ/+jV94G4WdgXbDqhR6ZpQKOmjS5S3J/2w
         ZlJRd+NuQNfMQUEUcnxru4lwkRaXkRP/01KCfV0H46OthAEJTJNAQefRIMMDVCqVpC34
         fFeW/VNuJ8nqzwjvdWUnNvWFCsw4rOJLbh6PrGLitcKv3OPMu4Pi1begAuxE8nUZ39Xl
         lpYU3CipyVcEFMA2rMw1iFbfqucy42tGaETVuCUN5sMtFG9bfXc3s12uKE+ExJNc9q1L
         2irA==
X-Gm-Message-State: APuU4Z/rYVAJ5L0ibPPVoyaukOidXCouzLRqsfCnwRpCS7I/pvAlC+al
	H374N2dQ+LAt7ZRge7FO4Uvp6q0KX98LkWgHcl89VdUg67QV2DLdpYB9XcTjfvTwELLQFMWP/9N
	QhQ+2vIKE82Aqc6TBRbYeAX1HhNJL4AI=
X-Gm-Gg: AZFdTZfndpYUGusEUiSHMKB4ujN62wdnlRKIUh0nLwQQAdbSyxik9nYiaPpb982XVlo
	bxjsevIeBHbTo9H1SqVPsQQ6+KIyma7iWTu1OEyGusKCsKfWSICednnXKpRG8x3dbgrLNgjdhFK
	Jm+el9f9aOtdqOktiQBJy+BWdYGe5UU5vSIESwGW1BQYo9VccyPUnvztWKJ7IzzHn8jLaYKHee4
	Th7++Sft5d93GJvbHYVXLfmM4kBYvu2oTw3TyFKUt0XwNZIjbAhiYHNC12psQE63aPdzC6IS6nt
	zuMz+ivrP4p+/ucZGEbcUA8mA1kFUIigc0yIKURpHfX2mdmouBGTXN5mVGZkXYvm68cuVawqCbs
	ht6AHQTmM5HjOi6vt2DF6pMK8JGUzyy/c36DK
X-Received: by 2002:a05:693c:839b:20b0:387:312c:1d5f with SMTP id
 5a478bee46e88-389bc5fbfbemr126436eec.21.1796750459178; Tue, 08 Dec 2026
 09:20:59 -0800 (PST)
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CAGvcwsDdKSZe0reeuT0eQabaSbM6+KAfwFimxiqhvKrjD2nQeg@mail.gmail.com>
 <3304e166-c2e6-4bda-bc75-46ca73f836e1@linux.intel.com> <CAGvcwsDMECLevqiy5iY2LOpPAoFknYVp+bJ+HDX8YemdzeUJCA@mail.gmail.com>
In-Reply-To: <CAGvcwsDMECLevqiy5iY2LOpPAoFknYVp+bJ+HDX8YemdzeUJCA@mail.gmail.com>
From: Pe3k <pe3cek@gmail.com>
Date: Tue, 8 Dec 2026 18:20:46 +0100
X-Gm-Features: Aa3M54ptjjUeegvpzLFgFQiIdbJZupKYCTAmKpCBCRICLb39tsAfg0kiEcBMYX4
Message-ID: <CAGvcwsBkQbYmHpMGHT3oRYKZDs+5VBJRFK9YJOGDJxh9WCtmZw@mail.gmail.com>
Subject: Re: iommu/vt-d: data corruption, AHCI gets IOVAs inside its RMRR (HP Gen8)
To: Baolu Lu <baolu.lu@linux.intel.com>
Cc: iommu@lists.linux.dev, David Woodhouse <dwmw2@infradead.org>, 
	Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	Damien Le Moal <dlemoal@kernel.org>, Niklas Cassel <cassel@kernel.org>, regressions@lists.linux.dev, 
	Jerry Snitselaar <jsnitsel@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Baolu, Robin,

A gentle ping on this one. The one-line change in iommu_dma_init_domain()
(Jerry's 2024 patch, Cc'd now) fixed the silent data corruption on my
Gen8, as reported on 27 Nov; I have not seen a patch posted since.

Is there a direction you would accept? If Robin's late-joiner concern is
the blocker, would it be enough to reserve the regions only while the
domain has no mappings yet, and to warn (or refuse the attach) when a
device with reserved regions joins a domain that is already in use?

The spare machine is still set up, so I can test any patch within a day
or two.

Thanks,
Peter

On Fri, Nov 27, 2026 at 11:13=E2=80=AFAM Pe3k <pe3cek@gmail.com> wrote:
>
> added regressions@lists.linux.dev
> removed linux-ide@vger.kernel.org
>
> Hi Baolu,
>
> Thanks, that is the same bug, and Renato's analysis matches what I see.
> In case you missed it in the other branch of this thread: I bisected it
> to c588072bba6b ("iommu/vt-d: Convert intel iommu driver to the iommu
> ops"). Its parent c062db039f40 is clean, and so is 5.10. Before that
> commit, VT-d reserved the RMRRs in the IOVA space itself.
>
> I tested the one-line change on the spare Gen8: v7.4-rc4 plus
>
> - return 0;
> + return iova_reserve_iommu_regions(dev, domain);
>
> in the already-initialised branch of iommu_dma_init_domain(). Same
> setup as before: intel_iommu=3Don, translated default domain (group 10 is
> DMA-FQ with 00:1f.0 and 00:1f.2), 6 parallel copies of a 10 GiB file,
> and an iommu:map trace filtered to 0xf1f7e000-0xf1f94fff.
>
>   v7.4-rc4 + patch, two boots: clean both times. 0 of 6 copies bad,
>       no DMAR errors, no failed ATA commands, no WARN, and the trace
>       shows no mapping inside the RMRR.
>   v7.4-rc4 unpatched, same machine and load: 1 of 6 copies bad (8 MiB
>       of zeros), 64 failed commands with "Emask 0x40 (internal error)"
>       (40 READ, 24 WRITE FPDMA QUEUED), and the trace shows
>       iova=3D0xf1f7e000 size=3D0 from iommu_dma_map_sg <=3D ata_qc_issue.
>
> So the change fixes this machine. I know Robin's concern from the 2024
> thread (Jerry Snitselaar's patch, same change), that a device may join
> after the domain is already in use, when reserve_iova() is no longer
> safe. This test does not cover that case. On this machine both
> functions are added to the group in bus_iommu_probe(), before any of
> them has DMA ops or a driver.
>
> I can test further patches on this machine.
>
> Thanks,
> Peter
>
> On Fri, Nov 27, 2026 at 6:38=E2=80=AFAM Baolu Lu <baolu.lu@linux.intel.co=
m> wrote:
> >
> > On 11/25/26 02:08, Pe3k wrote:
> > > Hi,
> > >
> > > On the HP ProLiant MicroServer Gen8 (Xeon E3-1265L V2, C204, BIOS J06
> > > 04/04/2019) the AHCI controller is handed IOVAs inside an RMRR that t=
he
> > > firmware declares for it. With the default translated DMA domain this
> > > corrupts disk data on every boot under write load. iommu=3Dpt avoids =
it.
> > > Seen on two machines of this model, on 6.12.118, 7.3.4 and 7.4-rc4.
> > >
> > > Topology
> > > --------
> > > 00:1f.0 ISA bridge [8086:1c54] and 00:1f.2 AHCI [8086:1c02] share IOM=
MU
> > > group 10 (DMA-FQ), probed in that order. The group's reserved_regions
> > > include "0xf1f7e000 0xf1f94fff direct". The DMAR RMRRs covering that
> > > range list 00:1f.2 in their device scope, but not 00:1f.0.
> > >
> > > 6.12.118 (default cmdline)
> > > --------------------------
> > > Once per boot, ~20 min into sustained writes, 23 errors (21 + 2):
> > >
> > >    DMAR: ERROR: DMA PTE for vPFN 0xf1f80 already set (to f1f80003 not=
 167119001)
> > >
> > > from AHCI writeback (ata_qc_issue -> iommu_dma_map_sg). Each one is a
> > > 4 KiB page that reaches the disk with wrong content: mostly zeros, so=
me
> > > with firmware data from the RMRR. No I/O error is reported.
> > >
> > > 7.3.4 and 7.4-rc4 (default cmdline)
> > > -----------------------------------
> > > No DMAR errors. Instead 64-84 writes per boot fail before reaching th=
e
> > > device:
> > >
> > >    ata2.00: failed command: WRITE FPDMA QUEUED
> > >    ... res 40/00:00:00:00:00/00:00:00:00:00/00 Emask 0x40 (internal e=
rror)
> > >
> > > followed by I/O errors and 4-8 MiB of zeros in written files. In one
> > > 7.3.4 run the machine also took an NMI (iLO: "Unrecoverable System
> > > Error (NMI)"). An iommu:map trace filtered to the RMRR shows the caus=
e:
> > >
> > >    map: IOMMU: iova=3D0x00000000f1f7e000 - 0x00000000f1f7e000
> > > paddr=3D0x00000001c94d6000 size=3D0
> > >     =3D> iommu_map_nosync <=3D iommu_map_sg <=3D iommu_dma_map_sg
> > >     <=3D dma_map_sg_attrs <=3D ata_qc_issue
> > >
> > > With iommu=3Dpt both 6.12 and 7.3.4 run clean.
> > >
> > > Suspected cause (not verified in the source)
> > > --------------------------------------------
> > > The domain's IOVA reservations seem to come from the device that
> > > initialises it (00:1f.0, no RMRR). When 00:1f.2 joins the domain, its
> > > RMRRs are identity-mapped but never reserved in the IOVA allocator.
> > >
> > > Reproducer
> > > ----------
> > > Fresh boot, ext4 on an AHCI disk, 6 parallel cp of a 10 GiB random
> > > file, sync, drop_caches, compare hashes. Fails within ~25 minutes.
> > >
> > > I can test patches on a spare machine of this model. Full logs, the
> > > DMAR table and traces are available on request.
> > >
> > > I used Claude Code to run the tests, analyse the
> > > logs and draft this report. The results and logs are from my own
> > > machines, and I have reviewed the report.
> >
> > This seems to have been root-caused in this thread:
> >
> > https://lore.kernel.org/linux-iommu/02b201dd5ea3$02b88430$08298c90$@mac=
helett.com/
> >
> > A fix patch has also been posted:
> >
> > https://lkml.iu.edu/2411.1/00575.html
> >
> > Perhaps you could give that patch a try?
> >
> > Thanks,
> > baolu
>
>
>
> --



--
