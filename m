Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796750302;
	b=yBb4G/6h9OKu0j+6nUeko64VpT0yXxy488s1+xdhiTKTCjjHBWSZEYruSQlGWEMIfcAF
	 JxD9/2fZRPOUrmF4/VoGiY0wmx3dUaOO6HVgzM8/Sw2ag0q5HLwJENjkuG8AOycZQ6dET
	 nxFlT9UFg205xH8rkK2e1shxkCa9LEBrnufx7OTknNrJLUTDCP94b0t2W2Thg4b8Tlrqe
	 PJprhitg63j5cO4I8sPN1kV2LiOh3fw8X0m0V4CGskbPPxmk894T66Vc0Fn7TuTeescuh
	 2r6LLGrOILqd56XWo1yWhnNewr+qLkGclt4KGem8qQ/BpWlmfNPPFzReIcsm5ggoFwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750302;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=+o/bV+AHtd4PT8jWYSWR9p937MZ/tx3cUBI+MMC+M7o=;
	b=u4JTUq/r96hxmfprwxPgVDokuFaIbl3Y8Gz5ThhoMLB5eiQpsRTPrsKRDdFbNjiLLMvn
	 JRY/PQDAD3Qmdsdt6nmFcFpyRvZ9bbc5OCTcfqivD6K+kH/7rnIHNHRjQJa4Rp9zl56+U
	 oklXrDUxCFFmKem87rfxiFqTaBmoUBN7UVdB8+TKveRHV/SizJHs8jW1fti7JZ+2+V0sr
	 wou66knoC9EDab+10VPZscLpyilQ1Wns2ZvxQDu+SAVzrXOz2evEht/4Ys6mK3L1jn4n8
	 lKL4AXTiGEDwiJeTXViIiJARmTj1ETw54KPpbCsMNTute6faZ/0ixpJlhdx9h+FBxAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=rYf1ydAX;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A0BDD606A31D
	for <iommu@lists.linux.dev>; Tue,  8 Dec 2026 17:18:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0BDD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=rYf1ydAX
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1B3B61476;
	Tue,  8 Dec 2026 09:18:18 -0800 (PST)
Received: from [10.57.91.164] (unknown [10.57.91.164])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id B52853F86F;
	Tue,  8 Dec 2026 09:18:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796750300; bh=o1UQm9I7Fj4X+uIl/3fCw2yG0ejgnPiicvyAnbFoCGA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=rYf1ydAXrlUm2iscJw9YneiZxmGqfIvBS/BV6V4oM21bU54r3H+hEz4CcoMWHU/v1
	 3W42XIZtmvGrMuTyoDSo1FTgcyMJEqfqIn/l4bbp9Z1ziNcswve96q9ErC6LVKP8qG
	 VfLMSDoEV8s+XVkd0NnWEzgU+yS96Mc4vudYWROQ=
Message-ID: <0e1a31ea-fc80-4cd9-9bc7-87e0eafd780a@arm.com>
Date: Tue, 8 Dec 2026 17:18:15 +0000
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
Subject: Re: [BUG] iommu/iova: millisecond IRQ latency after AMD GPU workloads
To: Jorge Corte-Real Palma Dias <jorge.palmadias@gmail.com>,
 iommu@lists.linux.dev
Cc: joro@8bytes.org, riel@surriel.com
References: <CA+JtMhHMmp7A8SriH-_GT_YduhunJTWrQotgbh0dopO2dvfDzA@mail.gmail.com>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <CA+JtMhHMmp7A8SriH-_GT_YduhunJTWrQotgbh0dopO2dvfDzA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 2026-12-08 3:19 am, Jorge Corte-Real Palma Dias wrote:
> Hello,
> 
> I have experienced persistent desktop and audio stalls after local GPU
> inference workloads using Strata and llama.cpp on an RX 7900 XTX.
> 
> During the investigation, a timerlat capture recorded 82.957 ms IRQ
> latency returning through alloc_iova() in the AMDGPU DMA mapping path.
> 
> A smaller HIP workload subsequently reproduced approximately 6 ms IRQ
> latency, including after the triggering process had exited, without
> significant RAM or VRAM pressure.
> 
> System configuration:
> 
> AMD Ryzen 7 5800X
> 
> 32 GiB RAM
> 
> AMD Radeon RX 7900 XTX (24 GiB VRAM)
> 
> AMD IOMMU, DMA-FQ mode
> 
> 44-bit DMA mask, 4-KiB IOVA granule
> 
> Manjaro Testing, KDE Plasma/Wayland
> 
> Kernel: 7.4.0-rc5-1-MANJARO
> 
> Upstream base: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> 
> HIP package: 10.2-1
> 
> Loaded runtime: libamdhip64.so.7.17.0-0000000
> 
> The Manjaro kernel patches do not appear to modify iova.c or
> dma-iommu.c directly.
> 
> The HIP workload allocates 1 GiB of mapped, portable host memory,
> touches it on the CPU, and allocates and clears a 256-MiB device
> buffer. The full workload also includes four bounded copy rounds and
> cleanup. HSA_USERPTR_FOR_PAGED_MEM=0.
> 
> Two runs at this configuration recorded:
> 
> Run A:
> 
> IRQ latency: 6.018 ms in KWin, 4.678 s after normal HIP process exit.
> 
> IOVA allocation request: 7,963 pages.
> 
> alloc_iova() wall time: 8.629 ms.
> 
> Run B:
> 
> IRQ latency: 5.933 ms in the HIP process during the initial hipMemset().
> 
> IOVA allocation request: 128 pages.
> 
> alloc_iova() wall time: 6.179 ms.

Sorry, I don't follow what you mean here. Do these numbers represent 
each workload only making this one allocation call, accumulated totals 
over multiple calls, or just two arbitrary single data points out of many?

And what's the significance of IRQ latency? Do you mean this massive 
amount of DMA mappings is all happening _in_ an IRQ handler? Or just 
that the lock being help is preventing some other IRQ from being handled 
by the given CPU?

> Selected stack frames from Run B:
> 
> _raw_spin_unlock_irqrestore
> alloc_iova
> alloc_iova_fast
> iommu_dma_alloc_iova
> __iommu_dma_map
> iommu_dma_map_phys
> dma_map_phys
> __ttm_pool_alloc
> ttm_pool_alloc
> amdgpu_ttm_tt_populate
> ...
> amdgpu_amdkfd_gpuvm_alloc_memory_of_gpu
> 
> Available RAM remained above 14.7 GiB and free VRAM above 21.2 GiB
> throughout both runs.
> 
> In Run A, the IOVA tree grew from 14,469 to 277,078 nodes. The 4-KiB
> rcache depot peaked at 2,078 magazines in Run A and 2,081 in Run B.
> 
> The increase of 262,609 tree nodes in Run A closely matches the
> 263,906 IOVA ranges represented by 2,078 full magazines. Although the
> snapshots were not simultaneous, this suggests that cached IOVA
> reservations account for much of the observed tree growth.

Those numbers sound consistent with ~1GB of memory being DMA-mapped 
mostly as individual page-sized mappings, which frankly is as about as 
pathological as it sounds. Indeed that is going to create significant 
fragmentation in the tree which will impact any allocations for larger 
mappings, especially above dma_opt_mapping_size(). If you're not already 
seeing the "Using %d-bit DMA addresses" message then I'd also suggest 
tying "iommu=forcedac" for comparison, as the pci_32bit_workaround 
definitely doesn't do any favours once the lower IOVA space starts to 
get full (however, beware that you might have other devices that do go 
wrong without it).

The fact that the IOVAs end up in the rcache depot doesn't necessarily 
mean anything other than that they were all unmapped within a short 
period of time, which for instance at the end of a workload would be 
entirely expected.

> Both depots returned near their initial occupancy approximately 216
> seconds after cleanup, without reboot or GPU reset.

Nice to hear that my 100ms delay does indeed lead to a rate of about 10 
per second :)

Yes, the depot reclaim runs pretty gradually, as the main aim is to 
minimise additional allocator contention, and to help smooth out 
"bursty" workloads by still optimising for shorter-term reuse. It's more 
just to ensure that resources don't stay "leaked" forever if the system 
does switch to entirely differently-shaped workloads.

However if a driver itself is switching between mapping/unmapping 
thousands of small buffers at once, and then trying to map larger ones 
such that it trips over its own fragmentation _during_ a job, then it's 
almost going out of its way to create the worst possible scenario. If 
that is the situation then it might be even better off using the 
IOMMU-aware dma_iova API to control the mapping of individual pages 
within one large persistent IOVA region.

In summary, sure the IOVA tree has room to be better, but the evidence 
so far doesn't rule out the GPU driver also being able to do better to 
avoid contending on it so much in the first place.

Thanks,
Robin.

> A passive 30-second capture after recovery recorded a maximum IRQ
> latency of 18.519 us. One 7,963-page allocation took 171 us, compared
> with 8.629 ms for the same-sized allocation associated with the
> latency event in Run A.
> 
> During the original, more severe Strata incident, the IOVA tree
> contained approximately 1.1 million nodes, and a subsequent depot
> snapshot counted 7,345 magazines. The depot declined at approximately
> 9.6 magazines per second, and desktop and audio responsiveness
> gradually recovered without a reset.
> 
> The existing IOVA allocator work, including Rik van Riel's Maple Tree
> v5 series and the October 9 hardware validation results, appears
> particularly relevant:
> 
> https://lore.kernel.org/all/20260818152505.1057922-1-riel@surriel.com/
> 
> https://lists.openwall.net/linux-kernel/2026/10/09/755
> 
> Does this behaviour correspond to the known IOVA allocator latency problem?
> 
> Would the prolonged retention of IOVA ranges in the rcache depot
> warrant separate consideration, or is the allocator replacement
> expected to address its latency consequences sufficiently?
> 
> The attached technical appendix provides further experimental results,
> methodology and measurement limitations. The tested HIP source, traces
> and complete experimental records are available on request.
> 
> I have not tested an alternative IOVA allocator, but I would be
> interested in contributing hardware validation on this workstation if
> useful.
> 
> OpenAI Codex and ChatGPT assisted with source analysis,
> instrumentation, experimental design, interpretation of measurements
> and preparation of this report. The investigation was initiated in
> response to a problem I personally experienced, and all reported
> hardware measurements were obtained on my workstation.
> 
> Thank you for your time and for your work on the IOMMU subsystem.
> 
> Best regards,
> 
> Jorge Corte-Real Palma Dias

