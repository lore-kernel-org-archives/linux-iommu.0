Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796752151;
	b=HtDWa/k+wPfWgr4/7V55JXhWahLv7FXTEG2iCGxqVYdSyqXdEopTen76owkSZgWKLtKq
	 qc43qpZTNpsc3AOlzlJl5jX/c/HyzOK2HZJObs/B8Dle8U9031Co00TVC1clZMAOPiTJP
	 V6k9TUM1k82T20mUTYk3jOedMnMxAVJayY0GMi39EZBDIwlYVhHZGsRV5wBEXMswXqq4N
	 xLIEm8Hiy7q6a6awnEcIcSNObuFvwI4yfeCEzcLhxXJojB274Er14N4FAf2DTqRDwqTpP
	 4wSmuHxxW0rdh/7/4AnURXsDRypwuNXj5Vo/AjIymqIKqJv+HoipCXmGqaIUw6ORplA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=OoZ79TQt4l+5f0v7sPxTxwYDJ/bLYFuURcX9iYSwwmk=;
	b=3Ml2EC1CiFtUY1Y1k7vIfJP55Fx1CoLj2Jkyu6muYdaLZai4/fXqu+nXotsGVRiqkWCK
	 aViLpo6yIqsxmQwT+LoAdya8uj5da/xK5I/qiXE4QOgQO+DeG795U12YNzXy593KTZHs2
	 8eck6XrQI+7ppsvhrDOgEvpngRQYZLjw5amBvuJxK/LdXDvCCuBR0lBvwJqWOsPDcsy2q
	 vjMjDG46GwpGkGVYmZ3BpFh1xQ9QrK5YG+2UbPeLT2eZ5jIvLEFAKG8Qoti4aLZW8M71d
	 d+RMEoTrTwDXSXprzpoBl+4NhluJPCOfQKkUua+aoJIsrPClpP/pDM5luAPKLlJx1kQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aZVSYc0T;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93AAD606A31D
	for <iommu@lists.linux.dev>; Tue,  8 Dec 2026 17:49:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93AAD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aZVSYc0T
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-703be215729so2067303eaf.1
        for <iommu@lists.linux.dev>; Tue, 08 Dec 2026 09:49:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796752149; cv=none;
        d=google.com; s=arc-20260327;
        b=SXSTiu8mwtxO8K3s9Da+nZsm3PD3hrx1VgE1TOh2QKD7BHUmtNV/wSKW3WDM6Wxla8
         BKOWTzaDnhh5yqABcsl8TTwvhw2jMtPFMPoPlbW7ML63p9V08bwGDcr/cv5sgnLNVIRp
         E1V2SYLOpajhM9ja5AzJ64JJx+1QkTFwweKzJLDO1n3uIz2M8e3BFVTS3lTXcDaYujw9
         P2MfZ4JUkLCbNKAqdxP4xqsrtiMlU9nCruijkF0KURVhwGrZ+qKI/u9ztXh+Vte3OPyQ
         8xBNk1NPGU4qA/vYkk5yMQjnzKHmwz0M2xcVFXREWJ0uVMOwhM3Dh4BpMEC2SxC6wWKd
         g9fw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=OoZ79TQt4l+5f0v7sPxTxwYDJ/bLYFuURcX9iYSwwmk=;
        fh=nNIPpv+l4+8879vvLWSCTOAqNx0HzyvIZ4tu9W8mrR4=;
        b=KN7db3lfV0c8dDxl/cw06POTyPYfhE1UvE09OsuvWpaQ8ePLhQFn0RHC6AgkeSj0M8
         UwrZdU0wlXJV+SWxuFiOm/a8QKhh3al9A2jRtFPr/bR6p0EKfeogEPWTa0NfghUD06WO
         jxPpUcECv49qW6LBvIk66OXfm8ilayk+F6SV480u5BUdfVij3tpjDFcxK2G4bkMtCZLz
         sJcqwJDxbiln5CJcgO3WLz6DhFJcvtcrWaUjoPHLDnGL2aM70hY3QLpp9u24QqqO83Ix
         3Vafv6hktHen5GuWEvTSwVg4ZV5NjARn9KZSYFRC/02gAgFD+RUxRAMpBRCDI31dWp92
         XCQA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796752149; x=1797356949; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OoZ79TQt4l+5f0v7sPxTxwYDJ/bLYFuURcX9iYSwwmk=;
        b=aZVSYc0T5DvyY2MlZkqFY0EQVzPeO66Tsa+YO5GMMUZ2JEeJcXm5MTSgHL2w9WMRAC
         6rF6NnOJx2a54lkMSAFBqcR/aLzUEyyD1wKdQ8KY98o2BMbAS4+EyR9/AmecrZAu20v6
         MASDzqHDMGzoKM7/z+9I1TWCFfVzUzNeAYvFNmaMPhKV6eM0qnyuYi1ptnWb04DZeI9/
         IsxIjegK+uL5xq26RmxGfJPtDc4C65cMz8jUZOeHPzamCLP8Z4uSdVABLHNRB6/WUJ5p
         cQtgcUZkmjhMQF+rmOKAqy8d/WIhvg294NqqDUg9xCr6WQlcr5sosP4CQ+ArHfI6QJ5b
         VZ9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796752149; x=1797356949;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OoZ79TQt4l+5f0v7sPxTxwYDJ/bLYFuURcX9iYSwwmk=;
        b=JzImCXBzbwutTbfYzJ14vcQJwycMC3tWcFddli/yw8imQanYpakHJ5NHGmaSjb3vcB
         ZSYo7Pn1/O5zOvoavSom4fakQIDWHwKA/YoAWER2Q3LbQ3tlgg3+LdBatNREzP+ZpZvN
         zHVbpgLPj43EyIavZ8xyNTgfP0eVJNtuSgp73KzTScVIFsXj+WhYV4FORa6me64UyTNl
         aV3tCEZbMdIqxGteJYn+fYDxfh/4ixwKEC87jUWy/yxzqRJcYsGKCITKpfNzYR3c6ZEi
         qcE96Q3AdfAS2dO5yTkTtfXHaq9MjGVgM9yy8vILiOZIMD3I+9Sv9Qp2LbN1LT2yT0I6
         P7Wg==
X-Gm-Message-State: APuU4Z9Sf8WLLzdp9thIZU5nUz8GYDkvZnayR3N3Y9FnurHLSNA3LM/O
	Z9jf61wwRwLa/oe+BFZBFDMKoQafIH/KSr44g3N0pLBqguh0y412tw6Z94vCCAiWzYtXoqJUvEG
	TNqbTWzzKRXTSYmvA3Px6o3/WrAbJjDs=
X-Gm-Gg: AZFdTZcXP6AXbpTI0Ak4bpShdIci9cwnPxMgxmujGpSaUtYNhCq7dQs/G68B9hDVFDA
	GuSuarF1d0sesiW/ov4bm0y9h0WtxRL3ubvrjvLTw/wsPKzJ0hzdzhKhBR/e4bIf+XsBXZjucQ5
	3lATN6ESd3XkgbnA5m7hQvjPkjd34xheVY6AtcnP+iBjtr5IlCk8BY7W9ls+drYA/F3+UvsOA8r
	fZwNkrcpdWWH5tlG3FHvA6Ww5b4VqRyqZpKmJGDwRuSwEuNEMi8l+V0uK1o+K8uziqCmnztSUUx
	M81D7tgSmMihghSqiM+jkptakv8PYIgBr3rK/wSC5JkmFOHIpNS3AJYbMsL7H/boJ0nU7vFie6L
	bnOia6sTIJUnFL/8OnP7NDR6lHeO0Kbj7IZ+f
X-Received: by 2002:a05:6820:1c87:b0:6f6:96f1:1b5 with SMTP id
 006d021491bc7-71c299a24c0mr266184eaf.18.1796752149094; Tue, 08 Dec 2026
 09:49:09 -0800 (PST)
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CA+JtMhHMmp7A8SriH-_GT_YduhunJTWrQotgbh0dopO2dvfDzA@mail.gmail.com>
 <0e1a31ea-fc80-4cd9-9bc7-87e0eafd780a@arm.com>
In-Reply-To: <0e1a31ea-fc80-4cd9-9bc7-87e0eafd780a@arm.com>
From: Jorge Corte-Real Palma Dias <jorge.palmadias@gmail.com>
Date: Tue, 8 Dec 2026 17:48:32 +0000
X-Gm-Features: Aa3M54qFjT4Xg147cz_Pg9qcvDa-878HhS9N8UIpRqoXabqxlBbhxmcqXZH-FKQ
Message-ID: <CA+JtMhERv8OT_enxWdSQQ_fmBR+t1koohw1E9vwBk80dMY2PNQ@mail.gmail.com>
Subject: Re: [BUG] iommu/iova: millisecond IRQ latency after AMD GPU workloads
To: Robin Murphy <robin.murphy@arm.com>
Cc: iommu@lists.linux.dev, joro@8bytes.org, riel@surriel.com
Content-Type: text/plain; charset="UTF-8"

Hi Robin,

Sorry, I wasn't clear about what those numbers represented.

Each run makes one 1-GiB hipHostMalloc(), but many IOVA allocation calls.
The quoted figures describe the individual alloc_iova() call overlapping
the timerlat IRQ event that tripped the 2 ms guard in each run:

  A: 7,963 pages, 8.629 ms entry-to-return, 6.018 ms timer IRQ delay.
     KWin, 4.678 s after normal HIP process exit.

  B: 128 pages, 6.179 ms entry-to-return, 5.933 ms timer IRQ delay.
     The HIP process, during the initial hipMemset(), before cleanup.

These are individual events, not accumulated times or a comparison of
identical operations. Separate counters recorded about 265,000 one-page
alloc_iova_fast() calls in the HIP main thread in each run, including
runtime allocations.

It is the latter IRQ scenario you describe. The mapping calls are in
process context, through ioctl. The captured stack shows the timer
interrupt being taken at _raw_spin_unlock_irqrestore() in alloc_iova().
I meant delayed handling of that CPU's timer interrupt, not mapping
from an IRQ handler. The entry-to-return measurements do not separate
lock-wait time from lock-hold time.

I should also clarify the tree/depot comparison: the 277,078-node walk
was taken while the host buffer was still allocated, with the 4-KiB
depot reading zero. The depot peak came after cleanup. Their numerical
match does not establish that cached reservations caused the initial
tree growth, or that there is a separate depot defect. The drainage
fits the reclaim policy you describe.

The retained kernel log already contains, for this GPU on the same boot:

  amdgpu 0000:0d:00.0: Using 44-bit DMA addresses

Both selected calls also used limit_pfn=0xffffffff with a 4-KiB granule,
consistent with that 44-bit limit. I have not tested iommu=forcedac.

I agree that the GPU mapping pattern needs consideration too. The
measurements support your observation about page-sized mappings, but
do not establish whether changing the driver, the allocator, or both
would best address the latency.

Thanks,

Jorge Corte-Real Palma Dias

On Tue, 8 Dec 2026 at 17:18, Robin Murphy <robin.murphy@arm.com> wrote:
>
> On 2026-12-08 3:19 am, Jorge Corte-Real Palma Dias wrote:
> > Hello,
> >
> > I have experienced persistent desktop and audio stalls after local GPU
> > inference workloads using Strata and llama.cpp on an RX 7900 XTX.
> >
> > During the investigation, a timerlat capture recorded 82.957 ms IRQ
> > latency returning through alloc_iova() in the AMDGPU DMA mapping path.
> >
> > A smaller HIP workload subsequently reproduced approximately 6 ms IRQ
> > latency, including after the triggering process had exited, without
> > significant RAM or VRAM pressure.
> >
> > System configuration:
> >
> > AMD Ryzen 7 5800X
> >
> > 32 GiB RAM
> >
> > AMD Radeon RX 7900 XTX (24 GiB VRAM)
> >
> > AMD IOMMU, DMA-FQ mode
> >
> > 44-bit DMA mask, 4-KiB IOVA granule
> >
> > Manjaro Testing, KDE Plasma/Wayland
> >
> > Kernel: 7.4.0-rc5-1-MANJARO
> >
> > Upstream base: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> >
> > HIP package: 10.2-1
> >
> > Loaded runtime: libamdhip64.so.7.17.0-0000000
> >
> > The Manjaro kernel patches do not appear to modify iova.c or
> > dma-iommu.c directly.
> >
> > The HIP workload allocates 1 GiB of mapped, portable host memory,
> > touches it on the CPU, and allocates and clears a 256-MiB device
> > buffer. The full workload also includes four bounded copy rounds and
> > cleanup. HSA_USERPTR_FOR_PAGED_MEM=0.
> >
> > Two runs at this configuration recorded:
> >
> > Run A:
> >
> > IRQ latency: 6.018 ms in KWin, 4.678 s after normal HIP process exit.
> >
> > IOVA allocation request: 7,963 pages.
> >
> > alloc_iova() wall time: 8.629 ms.
> >
> > Run B:
> >
> > IRQ latency: 5.933 ms in the HIP process during the initial hipMemset().
> >
> > IOVA allocation request: 128 pages.
> >
> > alloc_iova() wall time: 6.179 ms.
>
> Sorry, I don't follow what you mean here. Do these numbers represent
> each workload only making this one allocation call, accumulated totals
> over multiple calls, or just two arbitrary single data points out of many?
>
> And what's the significance of IRQ latency? Do you mean this massive
> amount of DMA mappings is all happening _in_ an IRQ handler? Or just
> that the lock being help is preventing some other IRQ from being handled
> by the given CPU?
>
> > Selected stack frames from Run B:
> >
> > _raw_spin_unlock_irqrestore
> > alloc_iova
> > alloc_iova_fast
> > iommu_dma_alloc_iova
> > __iommu_dma_map
> > iommu_dma_map_phys
> > dma_map_phys
> > __ttm_pool_alloc
> > ttm_pool_alloc
> > amdgpu_ttm_tt_populate
> > ...
> > amdgpu_amdkfd_gpuvm_alloc_memory_of_gpu
> >
> > Available RAM remained above 14.7 GiB and free VRAM above 21.2 GiB
> > throughout both runs.
> >
> > In Run A, the IOVA tree grew from 14,469 to 277,078 nodes. The 4-KiB
> > rcache depot peaked at 2,078 magazines in Run A and 2,081 in Run B.
> >
> > The increase of 262,609 tree nodes in Run A closely matches the
> > 263,906 IOVA ranges represented by 2,078 full magazines. Although the
> > snapshots were not simultaneous, this suggests that cached IOVA
> > reservations account for much of the observed tree growth.
>
> Those numbers sound consistent with ~1GB of memory being DMA-mapped
> mostly as individual page-sized mappings, which frankly is as about as
> pathological as it sounds. Indeed that is going to create significant
> fragmentation in the tree which will impact any allocations for larger
> mappings, especially above dma_opt_mapping_size(). If you're not already
> seeing the "Using %d-bit DMA addresses" message then I'd also suggest
> tying "iommu=forcedac" for comparison, as the pci_32bit_workaround
> definitely doesn't do any favours once the lower IOVA space starts to
> get full (however, beware that you might have other devices that do go
> wrong without it).
>
> The fact that the IOVAs end up in the rcache depot doesn't necessarily
> mean anything other than that they were all unmapped within a short
> period of time, which for instance at the end of a workload would be
> entirely expected.
>
> > Both depots returned near their initial occupancy approximately 216
> > seconds after cleanup, without reboot or GPU reset.
>
> Nice to hear that my 100ms delay does indeed lead to a rate of about 10
> per second :)
>
> Yes, the depot reclaim runs pretty gradually, as the main aim is to
> minimise additional allocator contention, and to help smooth out
> "bursty" workloads by still optimising for shorter-term reuse. It's more
> just to ensure that resources don't stay "leaked" forever if the system
> does switch to entirely differently-shaped workloads.
>
> However if a driver itself is switching between mapping/unmapping
> thousands of small buffers at once, and then trying to map larger ones
> such that it trips over its own fragmentation _during_ a job, then it's
> almost going out of its way to create the worst possible scenario. If
> that is the situation then it might be even better off using the
> IOMMU-aware dma_iova API to control the mapping of individual pages
> within one large persistent IOVA region.
>
> In summary, sure the IOVA tree has room to be better, but the evidence
> so far doesn't rule out the GPU driver also being able to do better to
> avoid contending on it so much in the first place.
>
> Thanks,
> Robin.
>
> > A passive 30-second capture after recovery recorded a maximum IRQ
> > latency of 18.519 us. One 7,963-page allocation took 171 us, compared
> > with 8.629 ms for the same-sized allocation associated with the
> > latency event in Run A.
> >
> > During the original, more severe Strata incident, the IOVA tree
> > contained approximately 1.1 million nodes, and a subsequent depot
> > snapshot counted 7,345 magazines. The depot declined at approximately
> > 9.6 magazines per second, and desktop and audio responsiveness
> > gradually recovered without a reset.
> >
> > The existing IOVA allocator work, including Rik van Riel's Maple Tree
> > v5 series and the October 9 hardware validation results, appears
> > particularly relevant:
> >
> > https://lore.kernel.org/all/20260818152505.1057922-1-riel@surriel.com/
> >
> > https://lists.openwall.net/linux-kernel/2026/10/09/755
> >
> > Does this behaviour correspond to the known IOVA allocator latency problem?
> >
> > Would the prolonged retention of IOVA ranges in the rcache depot
> > warrant separate consideration, or is the allocator replacement
> > expected to address its latency consequences sufficiently?
> >
> > The attached technical appendix provides further experimental results,
> > methodology and measurement limitations. The tested HIP source, traces
> > and complete experimental records are available on request.
> >
> > I have not tested an alternative IOVA allocator, but I would be
> > interested in contributing hardware validation on this workstation if
> > useful.
> >
> > OpenAI Codex and ChatGPT assisted with source analysis,
> > instrumentation, experimental design, interpretation of measurements
> > and preparation of this report. The investigation was initiated in
> > response to a problem I personally experienced, and all reported
> > hardware measurements were obtained on my workstation.
> >
> > Thank you for your time and for your work on the IOMMU subsystem.
> >
> > Best regards,
> >
> > Jorge Corte-Real Palma Dias
>
