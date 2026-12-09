Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796796583;
	b=I+8cCXZajZ5+u2Nf9Gga9zy10S4ygzFvtDesM+74eUtCthlHAmPH1hP+QJflUU9nQjPm
	 NcHd2SpNlshHvBgVLYM8vp10jKkm4AJ2N7ZSpKpK9kBk1sFCA5oXm26rZgWa6We07/p6y
	 QvJOntF1SISNEXH6nWk7rq/mVDEdB/9hFf4Bw+UEWEj2mZ3Cs0XProSQdoRquI7AK5Swg
	 NqqQvnLR1lymXx2dvWEMH6F/6PfKnLcCKmo6bHSfKB/nY0/wH21+5xgbKrlyU89bbDKBw
	 VumIZL6cbQgF67340v3AkEtXfmdb5X9nXdy+Ic1PdHYXRClxRXkIBs5OtknERfMSQIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796796583;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+mlEs3ELCGp5MMqPPLvoZkzSsQFOb4Xi1sHNsDoGlBs=;
	b=hYw1sghqrazDhl9DHCvuQ6N/52360kR7bE9k6eXAl8Xbmh95xZiX+DpS/eWSMOBA4XeS
	 we2LqKrm7NDJDctCf0moQGmgxa4XZjypdpBmLHrogDtasQJB49mJxRCWE3T9XYe91mPVV
	 RoldwIuyjdQCJlWtkIyN+IB68ZArUcxJkEfk+h/lWBJh2HP01F/POxb9EGsLurwZRdAno
	 Fexv68lnTj3TdhZrqU33LbJN14bCDdc/Yue1QpURcHv5T9Fe+sP97PzKZI17p5W/S37jL
	 o0BSK/rjPgW1J9enpcU6s8HCm9wnWe/L3SFPR17r1nFdOYIj6b7Le+/YV8mbG8gltEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H0y6Atpi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EE1D606A32D
	for <iommu@lists.linux.dev>; Wed,  9 Dec 2026 06:09:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EE1D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H0y6Atpi
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38692f62b22so1190591eec.0
        for <iommu@lists.linux.dev>; Tue, 08 Dec 2026 22:09:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796796582; cv=none;
        d=google.com; s=arc-20260327;
        b=l9iJWqzHEAnAwJzLu8lUo0jNPLuph59wHEpwqYQdNY4BB7d1ECNRlCKXbD4CJ+lFUQ
         Dj1F3Dx1Z8ZrUYV8jgEOC6bS0Y1Bs2DY0chOosVMLZngymod7G8OrQsPWgdWXevVkI/A
         TkQ48yJyfw7xH+/02BQxIa9FlOt1qwAIJCiOxJjmNylY9IBoiCtDVJJyE26JvN+CuK95
         FERzGtP01UD2JcnwVsCOH66O2ezNbjqtI4qQMlgBickpvYDtg79K8xWCuVyfkUrphcPE
         hqz3H25B/66/PuwfE3C8rbRKEU7p/LbZjdtiOu/Y+Nuzc2J4rvBZhphtyg6T6xqTeRjT
         KsuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+mlEs3ELCGp5MMqPPLvoZkzSsQFOb4Xi1sHNsDoGlBs=;
        fh=0JN4FLo0ySvQ9OCJsHSSu06HcWuImE0MkMPpqxJvw54=;
        b=AqmMY7jOgOzqy7TLZFShJiiwovXYWuoaQ3jxAn91hFsATSISFVw8tV7kiPoqqz0Hql
         v80lwCEVrhggVQYygSiU1E7p/U9X0zRJPEkC9WcMYkIeaAdX/eH1mwYGZc6CHFvEIByq
         k+A5Y67hpaHjQCW0PHlYFgQSZqM6V6qc+5lJhnZ0FfGjpyOFLZXGkIiu6Akl+JlOMSyw
         3IbqM85gzMa2m9ZZuuPM2iwIAWjxEjHp5RCdkTtCAO3DZVJ9dOH2FOXlks/g/4gb0iyw
         C6YzfJ02lpEKsGBjCkEODMRFoWHznTjFgQsK8rTV3oQeaFJ16oqKtrit3MW6qlowLVN5
         Lp9A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796796582; x=1797401382; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+mlEs3ELCGp5MMqPPLvoZkzSsQFOb4Xi1sHNsDoGlBs=;
        b=H0y6AtpirvAjZcoWEod/9G0b1vyhMTwTae3rORj0obiDslPvCOI46kJ7yr8/cLWFHo
         UBN55npWjN+lg0OyyvR5AUPsLwUO4kaxvGT5bNY84jBDdTGY500nf4aJkdYEvYstbHfR
         /VcPedOlkyru/XvN78MQ//xDBtn1BWR4FCmJqUNxD4+FeuP3z6cxFwlG2hkhT+tMrKDK
         Zg2qnpokUzFkF8BoUBNQjGpWsQVoqDcEo/PyqQapHBqzQBJhxyN4LWkJWb3uheX/tQVt
         XQgzeNg+MdDN6D3joVp6uNT7j7IStGU4Ae+eYSbMuL250Lx4FBtX0xLIQcyX9zGOUILB
         kX5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796796582; x=1797401382;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+mlEs3ELCGp5MMqPPLvoZkzSsQFOb4Xi1sHNsDoGlBs=;
        b=whZyq7Na1JqdQDHVK4e0labT7lFgjqdGzw7R1zd2neJoGfQiBY/W0amfYwFkKzOhHK
         hB4ibvLmGSYHI0Voj//iq8pgO//iy5bOJTLGrMFr3ca3yqSiE5seCyxYOxLOiJy3Wlju
         6jugAPSRXoeajUasyuVYUejGcSBOFUfVIL4ddv7ST7oDfANGx8dTbqlU6USHtGjwrXTE
         1srqIol01uTIr6BBcS4xfo7ELbu97V9WjEq2MkIk+oracIFoIhaltiHv6TO7W7tK96pr
         q19M06I5oqk4ya71YvXlXOgontn6rS/tNj6ZKV0kkQQt83Sa4TZ3XRLnTIfkS86vv5hd
         eCWw==
X-Forwarded-Encrypted: i=1; AL+hErED2ggEGlg1HPUGxp13FV9h5XorVYVJMgTWTGjc0eNZR0B/Ah1IzNInMEJhEoU/nv79OiKWUg==@lists.linux.dev
X-Gm-Message-State: AB4q+uEX+9RrlDXS/1SlL6mBr1esDhdBsGxLduTqjqDj7IB3HAaUgpxX
	cAeze8ruyj1PNSYjG0XnXkuuD5/5R/TWW7wihEEsNCmtkZU2cdSUW64OfF9I05PIfYzBphxFdXO
	GFEpahiKKupxjWylJv9pL3o74HZk8Hv0=
X-Gm-Gg: AZFdTZftvrHqWciDU7yOUcmFoWChPplvvGMW4h2aAXl8KX/8LZf0oukp4xG2hFSIkMS
	h5kOVM9gUVc4YDMna1KVmqZ5/aGsYJJXymbhvrM+dZZUiAA24CcUZchD8rdHkHzy0nJTs2DObxi
	TfFv0gUXKZJ6KxaWMFGWmp/yh2JBQgHnFWyK0aADyTuKvhSlHxiF5IhI0MpqiSV6VrHQUMhOstc
	H9Hag5OsF9Mu3AE5f9K7pSi5L1Ee7E8CEfClx0rMfUJrmOjvdtsvFJNkd/SGwtN1ikf+/ugUYOt
	LgjxGpSetT6M2n+1mAwC1NY8yZlrPasm06QSCDQjCxvmVcZd8L5TFxdbNxeR8ifNqg5U8Xcf56a
	d45tSziRisvYQaFa7g5VIssSxtWtEGI1HXF6Evj0OsqCjcV2ye8Ha+g93Iw==
X-Received: by 2002:a05:7300:c8c2:b0:380:c3d7:c263 with SMTP id
 5a478bee46e88-389bc408bb6mr1669649eec.5.1796796582025; Tue, 08 Dec 2026
 22:09:42 -0800 (PST)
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
 <CAGvcwsBkQbYmHpMGHT3oRYKZDs+5VBJRFK9YJOGDJxh9WCtmZw@mail.gmail.com> <84d6edb4-b85c-405d-b22c-693d4ea5451a@arm.com>
In-Reply-To: <84d6edb4-b85c-405d-b22c-693d4ea5451a@arm.com>
From: Pe3k <pe3cek@gmail.com>
Date: Wed, 9 Dec 2026 07:09:28 +0100
X-Gm-Features: Aa3M54p7e9uqgSGG_cqLDwFaVs-eqM6Cl0FE1He1V-2xs7YjnBcHx_jk1iOOGqk
Message-ID: <CAGvcwsDGF5ZO+NFigkYcMemr5OmfeSkgvFFMdnSiX_R1sb19TA@mail.gmail.com>
Subject: Re: iommu/vt-d: data corruption, AHCI gets IOVAs inside its RMRR (HP Gen8)
To: Robin Murphy <robin.murphy@arm.com>
Cc: Baolu Lu <baolu.lu@linux.intel.com>, iommu@lists.linux.dev, 
	David Woodhouse <dwmw2@infradead.org>, Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
	Damien Le Moal <dlemoal@kernel.org>, Niklas Cassel <cassel@kernel.org>, regressions@lists.linux.dev, 
	Jerry Snitselaar <jsnitsel@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Robin,

Thanks for the explanation. Understood that the real fix is untangling
iommu_dma_init_domain() into its domain and device parts and hooking it
into iommu_setup_default_domain(), and that this is not a quick change.

Since the current behaviour silently corrupts disk data on these
machines (since 5.11), would a minimal interim fix be acceptable for
mainline and stable until then? For example the one-line change, or a
variant limited to the boot-time probe path. Or is it better to wait
for the rework?

Either way, I will keep the spare machine set up and can test the
rework, or any interim patch, on it.

Thanks,
Peter

On Tue, Dec 8, 2026 at 8:46=E2=80=AFPM Robin Murphy <robin.murphy@arm.com> =
wrote:
>
> On 2026-12-08 5:20 pm, Pe3k wrote:
> > Hi Baolu, Robin,
> >
> > A gentle ping on this one. The one-line change in iommu_dma_init_domain=
()
> > (Jerry's 2024 patch, Cc'd now) fixed the silent data corruption on my
> > Gen8, as reported on 27 Nov; I have not seen a patch posted since.
> >
> > Is there a direction you would accept? If Robin's late-joiner concern i=
s
> > the blocker, would it be enough to reserve the regions only while the
> > domain has no mappings yet, and to warn (or refuse the attach) when a
> > device with reserved regions joins a domain that is already in use?
>
> Yeah, the trouble is that "already in use" turns out to be quite hard to
> reliably determine at the domain level without some kind of flag or
> refcount that then keeps undesirably serialising users long after it's
> stopped being meaningful.
>
> As I think I've said at least once before on one of these threads, the
> real problem is that iommu_dma_init_domain() is still a relic of when
> iommu-dma was a helper library for arch code... There's an awkward mix
> of per-domain and per-client-device stuff in there that wants to be
> carefully untangled (e.g. I think iommu_dma_init_options() might really
> be domain scope even though it's looking up in a device?) so that it can
> now be tied in to the appropriate points of the current
> iommu_setup_default_domain() flow. At that point we should finally be in
> a position to know whether we are in the deferred setup path via
> bus_set_iommu(), or the hotplug/notifier path, although looking at the
> latter, I thought we warned when hotplugging a device with RESV_DIRECT
> into an existing domain where they may conflict, but apparently not :/
>
> Thanks,
> Robin.
>
> >
> > The spare machine is still set up, so I can test any patch within a day
> > or two.
> >
> > Thanks,
> > Peter
> >
> > On Fri, Nov 27, 2026 at 11:13=E2=80=AFAM Pe3k <pe3cek@gmail.com> wrote:
> >>
> >> added regressions@lists.linux.dev
> >> removed linux-ide@vger.kernel.org
> >>
> >> Hi Baolu,
> >>
> >> Thanks, that is the same bug, and Renato's analysis matches what I see=
.
> >> In case you missed it in the other branch of this thread: I bisected i=
t
> >> to c588072bba6b ("iommu/vt-d: Convert intel iommu driver to the iommu
> >> ops"). Its parent c062db039f40 is clean, and so is 5.10. Before that
> >> commit, VT-d reserved the RMRRs in the IOVA space itself.
> >>
> >> I tested the one-line change on the spare Gen8: v7.4-rc4 plus
> >>
> >> - return 0;
> >> + return iova_reserve_iommu_regions(dev, domain);
> >>
> >> in the already-initialised branch of iommu_dma_init_domain(). Same
> >> setup as before: intel_iommu=3Don, translated default domain (group 10=
 is
> >> DMA-FQ with 00:1f.0 and 00:1f.2), 6 parallel copies of a 10 GiB file,
> >> and an iommu:map trace filtered to 0xf1f7e000-0xf1f94fff.
> >>
> >>    v7.4-rc4 + patch, two boots: clean both times. 0 of 6 copies bad,
> >>        no DMAR errors, no failed ATA commands, no WARN, and the trace
> >>        shows no mapping inside the RMRR.
> >>    v7.4-rc4 unpatched, same machine and load: 1 of 6 copies bad (8 MiB
> >>        of zeros), 64 failed commands with "Emask 0x40 (internal error)=
"
> >>        (40 READ, 24 WRITE FPDMA QUEUED), and the trace shows
> >>        iova=3D0xf1f7e000 size=3D0 from iommu_dma_map_sg <=3D ata_qc_is=
sue.
> >>
> >> So the change fixes this machine. I know Robin's concern from the 2024
> >> thread (Jerry Snitselaar's patch, same change), that a device may join
> >> after the domain is already in use, when reserve_iova() is no longer
> >> safe. This test does not cover that case. On this machine both
> >> functions are added to the group in bus_iommu_probe(), before any of
> >> them has DMA ops or a driver.
> >>
> >> I can test further patches on this machine.
> >>
> >> Thanks,
> >> Peter
> >>
> >> On Fri, Nov 27, 2026 at 6:38=E2=80=AFAM Baolu Lu <baolu.lu@linux.intel=
.com> wrote:
> >>>
> >>> On 11/25/26 02:08, Pe3k wrote:
> >>>> Hi,
> >>>>
> >>>> On the HP ProLiant MicroServer Gen8 (Xeon E3-1265L V2, C204, BIOS J0=
6
> >>>> 04/04/2019) the AHCI controller is handed IOVAs inside an RMRR that =
the
> >>>> firmware declares for it. With the default translated DMA domain thi=
s
> >>>> corrupts disk data on every boot under write load. iommu=3Dpt avoids=
 it.
> >>>> Seen on two machines of this model, on 6.12.118, 7.3.4 and 7.4-rc4.
> >>>>
> >>>> Topology
> >>>> --------
> >>>> 00:1f.0 ISA bridge [8086:1c54] and 00:1f.2 AHCI [8086:1c02] share IO=
MMU
> >>>> group 10 (DMA-FQ), probed in that order. The group's reserved_region=
s
> >>>> include "0xf1f7e000 0xf1f94fff direct". The DMAR RMRRs covering that
> >>>> range list 00:1f.2 in their device scope, but not 00:1f.0.
> >>>>
> >>>> 6.12.118 (default cmdline)
> >>>> --------------------------
> >>>> Once per boot, ~20 min into sustained writes, 23 errors (21 + 2):
> >>>>
> >>>>     DMAR: ERROR: DMA PTE for vPFN 0xf1f80 already set (to f1f80003 n=
ot 167119001)
> >>>>
> >>>> from AHCI writeback (ata_qc_issue -> iommu_dma_map_sg). Each one is =
a
> >>>> 4 KiB page that reaches the disk with wrong content: mostly zeros, s=
ome
> >>>> with firmware data from the RMRR. No I/O error is reported.
> >>>>
> >>>> 7.3.4 and 7.4-rc4 (default cmdline)
> >>>> -----------------------------------
> >>>> No DMAR errors. Instead 64-84 writes per boot fail before reaching t=
he
> >>>> device:
> >>>>
> >>>>     ata2.00: failed command: WRITE FPDMA QUEUED
> >>>>     ... res 40/00:00:00:00:00/00:00:00:00:00/00 Emask 0x40 (internal=
 error)
> >>>>
> >>>> followed by I/O errors and 4-8 MiB of zeros in written files. In one
> >>>> 7.3.4 run the machine also took an NMI (iLO: "Unrecoverable System
> >>>> Error (NMI)"). An iommu:map trace filtered to the RMRR shows the cau=
se:
> >>>>
> >>>>     map: IOMMU: iova=3D0x00000000f1f7e000 - 0x00000000f1f7e000
> >>>> paddr=3D0x00000001c94d6000 size=3D0
> >>>>      =3D> iommu_map_nosync <=3D iommu_map_sg <=3D iommu_dma_map_sg
> >>>>      <=3D dma_map_sg_attrs <=3D ata_qc_issue
> >>>>
> >>>> With iommu=3Dpt both 6.12 and 7.3.4 run clean.
> >>>>
> >>>> Suspected cause (not verified in the source)
> >>>> --------------------------------------------
> >>>> The domain's IOVA reservations seem to come from the device that
> >>>> initialises it (00:1f.0, no RMRR). When 00:1f.2 joins the domain, it=
s
> >>>> RMRRs are identity-mapped but never reserved in the IOVA allocator.
> >>>>
> >>>> Reproducer
> >>>> ----------
> >>>> Fresh boot, ext4 on an AHCI disk, 6 parallel cp of a 10 GiB random
> >>>> file, sync, drop_caches, compare hashes. Fails within ~25 minutes.
> >>>>
> >>>> I can test patches on a spare machine of this model. Full logs, the
> >>>> DMAR table and traces are available on request.
> >>>>
> >>>> I used Claude Code to run the tests, analyse the
> >>>> logs and draft this report. The results and logs are from my own
> >>>> machines, and I have reviewed the report.
> >>>
> >>> This seems to have been root-caused in this thread:
> >>>
> >>> https://lore.kernel.org/linux-iommu/02b201dd5ea3$02b88430$08298c90$@m=
achelett.com/
> >>>
> >>> A fix patch has also been posted:
> >>>
> >>> https://lkml.iu.edu/2411.1/00575.html
> >>>
> >>> Perhaps you could give that patch a try?
> >>>
> >>> Thanks,
> >>> baolu
> >>
> >>
> >>
> >> --
> >
> >
> >
> > --
>


--
