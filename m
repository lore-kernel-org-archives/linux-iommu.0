Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796416944;
	b=aoVPco14q71fziqC8JnT4MVZKct/kwTUp+7bNgZfPnT88kG0XDC3yIjNYsUlmn+MqZKI
	 7KTej4Ks7lYrCleuNRbZ1hl7NZl6f8dernOl+YgbOwkfv7sllqca4AgXQ5CzRhpoh7pUM
	 OkTF1wuPN/ydR01TRjbuxRg2YGpC+1s3O0gXsP7vtMQk42wyEDhyQ29XrcVlvbgMSWfzd
	 Nwc01SK5x0/DzVv6rr3rAm0h35u+topji3GFsyBQXi3eNCeY+auJMlWQyz3uj0b8brBPd
	 wRKz92NLnv3iVuVCbVnlQtV1AzMEKeklNn1kXDtxg94Gwvb/xvScBLQkQMp+tUHVxHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796416944;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=OJ3y4sZBNMK953EnD3r2gchFL14yy9/qdMM63ShMHpg=;
	b=Z0ZgahzduzLehBqeztn56/uFhm2m/z5BoZkIpxFZbDa8OUDUX+oZfLrAg3pXOa5j7eYD
	 VeCI72M6m/1sFH1NlbYzvJHxmHs8+l+aJGPHhiCJyjp65Cn9qrEsKZ0WycAuLPMDORVfp
	 h69eCmBe+nOJcUBwaXOXRE+F6lHaPpIQzHbCb4O21uTweaXqWebIjrQt2IHvHCjZeKt32
	 //dDiTls0ev0nlVIieEBR5qBKM2pqO1KNRcQ/2PCzCDJ0tsAeEN7C18lXJYdgD8dmLJIm
	 0FlFMDZk9+iOMGZtiuj81YxCG9zatfwFYMQYv5ypecjF9Sy6bV+4KuPKvh5FCL4mijQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eryiN2hS;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E56A4606A32C
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 20:42:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E56A4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eryiN2hS
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so8120665e9.2
        for <iommu@lists.linux.dev>; Fri, 04 Dec 2026 12:42:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796416942; x=1797021742; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OJ3y4sZBNMK953EnD3r2gchFL14yy9/qdMM63ShMHpg=;
        b=eryiN2hSdYkpDRYrBH4iqzgg3ztqeLFww7HcdOLn5eEG812Wzxk6ok/2ZJX7I1bxc3
         CKOJ4cTAj7hqNlxHI+hieHYWebhdfvguPguKYZWFq4oJGo8ndY9TEXWr3VL0KzmDE6n0
         MPZ+snUxzYJuocSSw0LRsYWmpMr9V1i9pNuLS5kYria+Pqu45JP2BfgHLfeyKkzIR9fM
         tfojZfeKDFjwZg65oh+aj5QtyyaM9P7MY7uR3oHSwSijxEFSRSTiavCHKIGEg61+yrmU
         Olnr5rjTfF4rk8+O2nA/xZ7rzm3pHz0X6fdA1ov+qsE1HvYcK6LnxrFkkSGP4Z+5RkK+
         o7Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796416942; x=1797021742;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OJ3y4sZBNMK953EnD3r2gchFL14yy9/qdMM63ShMHpg=;
        b=zbzTFQdsLu6vekSqaXteM24Cicx4zm1BVrJqsJgMTcuWTMiHUYTmdhOKvmKCOuZmc1
         ExdhRZ7azgYtJ8JdSoGDRdqGLG8+tJdLrrAa2k5NAqr64TO+irOst7UZw4/1NqIDKwU8
         i5QX0wGfQuFmalyKq5DcjaVxtuiTzTAB+siF32GTAkCOIbWBRNlfahzt0Rkj4GgQ2Xlf
         qBsS7ygYv+xY7H75UiuSiGu6pJ1keQgzybYoits8eOEDwgkpZaYn01JhmIu67Wk1o67D
         fR6VyA4yGZN3EGDXZBmh3pL3X4A5U4chAScC1aP7HU/ZbQ+SPUR9tDVfVPsS5uyW6vlj
         dzWw==
X-Forwarded-Encrypted: i=1; AL+hErECVYK/pW6WHHAuTie0DRDugd3u5H9/qIkmYphZF62BcBq7w1ksNJzHE/rFZ64vheoZpcAnUA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8UJ8aLMpezAFSU+wScye0MCvzCBZsPr/yYQBtO7sd7jhDnYgZw
	iODxaNS67kpYEHnIgfJ17xdw6cLwgr8E9VEOdU+ALylOzBDy1QTuWhGVgrKOP6/O+Q==
X-Gm-Gg: AZFdTZddHpbqm+r3RRwo/J3iz8/WykvMSQt16eKdl5W2IjItGdSdL3/y7qRI1E0ffW2
	oOhsuJZzU3fpsUnUDQmxnbZwirn71zqMtwF5vpvjscV9qt/uc8JzZB6Mn2ipopt+DX9cBYl2Cll
	hAERYfNmFWPe01lmFsf1OHKAnuRdkuJM0uN6Z7iAvYxXWjsd12fEMYtjU6Lbqfy+6TSBBmzPnnr
	nH+3v8k3/hSaVretDkZHu7xt8o0c3AeKKQvW4IMnM4tjc7hltroHDmM+oSXuAS8gi7xIumRHbq1
	I9cBNgPIPJs/q7rt4gXhY0drNvwVJ7S/V2P1C99bq7U+12yWgFj1PsRm6UrH0+rgi8+Kh+paQiQ
	DHssTsXw1WrUaIjGEH8eLT5GJOGkOJhwaUQjXMJuj1cGP1kjI/KLlYxROsFb4u1Yoz9b5Hhrc9i
	xy1vUVa6qC0uqdn7Y4AKf/zurziAFYUgFKIpK2YxebSaAKzN4wXiY6Nxypq8Wx4EhNMyxFlBgaQ
	3Wfr/+GHS4vaXZP7fmk7zKVqbO0PqKkIdRdU+yVVJQzs+ETKpY8TkMBB5a2DEFSms22M9PgzNKq
	warzHhTMU2jfbiYieMHo4mPaUA2VWYQ8SATUWS3DQpXioOvGU34Ycqc7AdLfqTqKOB5rnlnGKO5
	sEXhe5mVnsZWdwMmLajt2H/c9pxmV5WDwVMHtoCRLBA==
X-Received: by 2002:a05:600c:e54a:10b0:4bb:7757:fe58 with SMTP id 5b1f17b1804b1-4bbeb8d4973mr40644145e9.19.1796416941734;
        Fri, 04 Dec 2026 12:42:21 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8b6fsm7545224f8f.10.2026.12.04.12.42.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 12:42:21 -0800 (PST)
Date: Fri, 4 Dec 2026 20:42:17 +0000
From: Vincent Donnefort <vdonnefort@google.com>
To: Robin Murphy <robin.murphy@arm.com>
Cc: catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org,
	akpm@linux-foundation.org, m.szyprowski@samsung.com,
	jenswi@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>, mark.rutland@arm.com,
	hch@lst.de, ryan.roberts@arm.com, sumit.garg@kernel.org,
	sudeep.holla@kernel.org, ardb@kernel.org, thierry.reding@kernel.org,
	david@kernel.org, danielmentz@google.com,
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org,
	iommu@lists.linux.dev, op-tee@lists.trustedfirmware.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/8] arm64: Unmap FF-A lent memory from direct map
Message-ID: <axMlqcGkay7HC2vf@google.com>
References: <20261111110738.872947-1-vdonnefort@google.com>
 <e9dff2e8-90fb-4233-b917-1e08e453c0ac@arm.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <e9dff2e8-90fb-4233-b917-1e08e453c0ac@arm.com>

On Wed, Dec 02, 2026 at 03:47:52PM +0000, Robin Murphy wrote:
> On 11/11/2026 11:07 am, Vincent Donnefort wrote:
> > This series is a follow-up to the discussion that has started here [1].
> > 
> > When memory is lent to the Secure world via FF-A, CPU speculative
> > accesses from NS to the lent pages can still occur as long as it retains
> > a cacheable mapping to it.
> > 
> > Ideally, lent memory would be "no-map" but that would mean giving up
> > MiBs of useful memory, so let's try to do better with the help of a CMA
> > pool.
> > 
> > On arm64, modifying the direct map at runtime is generally restricted
> > because the linear map defaults to block mapping and splitting blocks at
> > runtime may trigger fatal page fault, unless the CPU implements BBML3
> > or the entire direct map was mapped at page granularity from boot.
> > Forcing last-level mappings system-wide incurs a severe penalty we want
> > to avoid. Instead, this series introduces targeted last-level mappings
> > for designated memory regions, along with a generic "lendable-dma-pool"
> > CMA driver to manage unmapping and remapping on lend/reclaim transitions:
> 
> This has a lot of conceptual overlap with the ongoing CoCo work here:
> 
> https://lore.kernel.org/r/20261202095446.2029567-1-aneesh.kumar@kernel.org
> 
> Delegating memory to a Secure TEE should be the exact same thing as
> delegating memory to a CCA guest in terms of kernel housekeeping - a page
> goes into a different PAS and we can (and must) no longer touch it, that's
> that. Shared memory is actually in the same boat too, it's just "delegated"
> from a guest back to the host, and while the guest does still touch the
> memory in this case, it's still a change of PAS (from Realm back to NS) with
> a potentially similar degree of linear map manipulation.

The way the isolation is enforced changes what the kernel has to do. On a CCA
host, delegation is internal to KVM and doesn't unmap the linear map at all. So
there's no abstraction to reuse.

That series from Aneesh is strictly guest side, and is about sharing memory
(contrary to lending the memory). And just like CCA on the host, it does leave
the memory mapped into the linear map. I do not see any abstraction that
could be reused either.

However, the MEMBLOCK_PTEMAP introduced in this series could benefit CCA guests
by having a fixed-size pool known to contain last-level mappings while keeping
the rest of the linear map with block mappings.

> 
> I appreciate that there are still differences, like some TEEs only being
> prepared to share specific fixed ranges of memory, that justify some new DT
> bindings and/or other specific discovery mechanisms, but beyond that can we
> please try to converge on a single common abstraction of memory state,
> rather than have multiple different implementations of the same thing? Not
> to mention the potential for conflicts - what happens if a CCA guest wants
> to interact directly with a TEE and tries to delegate a Realm IPA through
> this standalone dma-pool mechanism?

the lendable-dma-pool doesn't delegate, it only lets the caller zap and restore
the stage-1 direct map. The caller transport driver owns the actual delegation
protocal.

The guest would need to unmap that memory from its linear map.

Do CCA guests support FF-A anyway? If it does, it would simply have to call the
dma_zap_direct_map() before lending the memory (doesn't even need a pool, since
can_set_direct_map() is already true for those guests).

-- 
Vincent

> 
> To me this still looks suspiciously like all the previous vendor-specific
> "secure heap" proposals in a trenchcoat...
> 
> Thanks,
> Robin.
> 
> > 
> > 1. memblock:
> >     - Introduce MEMBLOCK_PTEMAP to force PTE mappings only for a specific region.
> > 
> > 2. dma-mapping:
> >     - Introduce the "lendable-dma-pool" CMA reserved-memory driver, along with
> >       generic dma_zap_direct_map() and dma_restore_direct_map() APIs to unmap
> >       pages from the direct map and restore them.
> > 
> > 3. arm64 direct map support:
> >     - Implement the "lendable-dma-pool" hooks.
> > 
> > 4. OP-TEE support:
> >     - Hook OP-TEE dynamic protected memory allocation (tee_shm_alloc_dma_mem()) to
> >       dma_zap_direct_map() and dma_restore_direct_map().
> > 
> > Testing:
> > ========
> > 
> > Tested with QEMU v8 using OP-TEE OS (built with CFG_CORE_DYN_PROTMEM=y)
> > under both SMC and FF-A transports [2]
> > 
> > static void dump_direct_map(const char *label)
> > {
> > 	printf("\n=== %s ===\n", label);
> > 	fflush(stdout);
> > 	system("sed -n '/Linear Mapping start/,/Linear Mapping end/p' /sys/kernel/debug/kernel_page_tables");
> > 	fflush(stdout);
> > }
> > 
> > int main(int argc, char *argv[])
> > {
> > 	int heap_fd;
> > 	int dmabuf_fd;
> > 	struct dma_heap_allocation_data data = { 0 };
> > 	size_t size = 1024 * 1024; /* 1MB */
> > 
> > 	if (argc > 1)
> > 		size = strtoul(argv[1], NULL, 0);
> > 
> > 	dump_direct_map("BEFORE ALLOCATION");
> > 
> > 	heap_fd = open("/dev/dma_heap/protected,secure-video", O_RDWR);
> > 	if (heap_fd < 0) {
> > 		perror("open /dev/dma_heap/protected,secure-video");
> > 		return 1;
> > 	}
> > 
> > 	printf("\nOpened /dev/dma_heap/protected,secure-video\n");
> > 	printf("Allocating %zu bytes of protected memory via DMA heap...\n", size);
> > 
> > 	data.len = size;
> > 	data.fd_flags = O_RDWR | O_CLOEXEC;
> > 	if (ioctl(heap_fd, DMA_HEAP_IOCTL_ALLOC, &data) < 0) {
> > 		perror("ioctl DMA_HEAP_IOCTL_ALLOC");
> > 		close(heap_fd);
> > 		return 1;
> > 	}
> > 
> > 	dmabuf_fd = data.fd;
> > 	printf("Successfully allocated %zu bytes! dmabuf_fd = %d\n", size, dmabuf_fd);
> > 
> > 	dump_direct_map("DURING LEND (EXPECT HOLE IN DIRECT MAP)");
> > 
> > 	printf("\nReleasing dmabuf_fd...\n");
> > 	close(dmabuf_fd);
> > 	close(heap_fd);
> > 
> > 	dump_direct_map("AFTER RECLAIM (RESTORED DIRECT MAP)");
> > 
> > 	return 0;
> > }
> > 
> > [1] https://lore.kernel.org/all/20260807-tegra-vpr-v4-7-5510d16af89e@nvidia.com/
> > [2] https://optee.readthedocs.io/en/latest/building/gits/build.html#qemu-v8
> > 
> > Changelog:
> > 
> > v3:
> >    - Replace "arm,ffa-lend-pool" and OP-TEE "memory-region" DT binding with generic
> >      "lendable-dma-pool" compatible with "linux,cma-default" (Sumit).
> >    - move conflict check to flag-setting time in memblock_setclr_flag()
> >      (Mike)
> >    - Rebase onto v7.4-rc1.
> > 
> > v2 (https://lore.kernel.org/all/20260921110050.3977591-1-vdonnefort@google.com/):
> >    - Rename MEMBLOCK_LLMAP to MEMBLOCK_PTEMAP (Mike)
> >    - Warn on conflicting MEMBLOCK_NOMAP and MEMBLOCK_PTEMAP flags (Mike)
> >    - Drop DT "ll-map" property and mark MEMBLOCK_PTEMAP from ffa_lend_pool_setup() (Rob, Thierry)
> >    - Drop "reusable" and "no-map" property checks from ffa_lend_pool_setup() (Rob)
> >    - dt-bindings: Document arm,ffa-lend-pool (Rob)
> >    - Rework the Optee support with a separate ffa_lend_pool.c file.
> >    - use walk_kernel_page_table_range_lockless() for
> >      can_set_direct_map_range() to fix folded page table (Sashiko)
> >    - Add missing TLB flush in ffa_prepare_lend()
> >    - Disable hibernation
> >    - Rebase on linux-next (next-20260918) to use the new set_direct_map*() ranges (Mike)
> > 
> > v1 (https://lore.kernel.org/all/20260902104712.2399797-1-vdonnefort@google.com/)
> > 
> > Vincent Donnefort (8):
> >    memblock: Introduce MEMBLOCK_PTEMAP
> >    arm64: Add support for MEMBLOCK_PTEMAP
> >    dma-contiguous: Expose rmem_cma_ops
> >    dt-bindings: reserved-memory: Add lendable-dma-pool
> >    dma-mapping: Introduce lendable-dma-pool
> >    arm64: Introduce direct_map_is_ptemap()
> >    arm64: Add support for lendable-dma-pool
> >    optee: Add support for lendable-dma-pool
> > 
> >   .../reserved-memory/lendable-dma-pool.yaml    |  58 +++++
> >   arch/arm64/Kconfig                            |   1 +
> >   arch/arm64/include/asm/set_memory.h           |   6 +
> >   arch/arm64/mm/dma-mapping.c                   |  71 +++++
> >   arch/arm64/mm/mmu.c                           |  22 +-
> >   arch/arm64/mm/pageattr.c                      | 121 ++++++++-
> >   drivers/tee/optee/protmem.c                   |  48 +++-
> >   include/linux/dma-map-ops.h                   |   9 +
> >   include/linux/dma-mapping.h                   |  16 ++
> >   include/linux/memblock.h                      |   9 +
> >   kernel/dma/Kconfig                            |   3 +
> >   kernel/dma/Makefile                           |   1 +
> >   kernel/dma/contiguous.c                       |   4 +-
> >   kernel/dma/contiguous.h                       |  10 +
> >   kernel/dma/lendable.c                         | 243 ++++++++++++++++++
> >   mm/memblock.c                                 |  39 ++-
> >   16 files changed, 630 insertions(+), 31 deletions(-)
> >   create mode 100644 Documentation/devicetree/bindings/reserved-memory/lendable-dma-pool.yaml
> >   create mode 100644 kernel/dma/contiguous.h
> >   create mode 100644 kernel/dma/lendable.c
> > 
> > 
> > base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> 
