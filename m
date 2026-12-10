Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925146;
	b=eITSifp7epZBs+oJkUOvOQSB8g95VX9kHodfjjQM+lxkedwUCjVe5yJ7YsaVx0UzPLpJ
	 IwxSnIPk6/0fmE1rHtvVFPtMZj8usHT4iaSve1AOKXMLZc9RPfygf8LwHonpalRB1i/MF
	 MNWOz9DeVsOcP0WCWAt96LxAuc8FFPfKfNjRJu1iKqLhfISzzsBoG9Fe2DtMIPRew3S3l
	 kYGSyEtv+pK45/VgivOSTmTFyZvv0P/LXBRfkIzbbsGtumEcnOo7A8TVZtuRtwo2VMkTX
	 xu5lPNvw8ZwJ+/w3V6pHz9kummBDzoy0idaNdXSzSyDobU23aaf/8OBvRnzTWRKY8kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925146;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=tOrj3kmQggkMDzxgdW7kk8iW8pQGbK17PdfMYv4iD50=;
	b=MHxWAGDzainuQkhRzbXu3bAEtslvNxot6+ivWxagF33xLPFfgtmEEJ0z8VuEuV1paAGK
	 WUwV4QH417Kmkkh4wPytoRV/ac1g12lT09zppgsHbwAxavpoKzaTEJAGy2CsH77BdedJj
	 fewTu6g4k8X34DWMCp4w2/KPJMIT73OJifhxexa004twYHUq+hBO00kKW0lG+flx0vXoJ
	 woqGTvVyzpun8FQvGr9EEt5LASje4r2g6RRNHcQ00cFvKyXU5ljQVJSg22S7aum77iUzG
	 95mbjA6x3ZDpREjeTdefCD5tcdVWmkTknZpD87ckLSZpqE/qP74hq9Uts+KlVfCY5bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DveEUalu;
	arc=none smtp.remote-ip=209.85.128.71
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com [209.85.128.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60A36606A31D
	for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 17:52:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60A36606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DveEUalu
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4b764ffc014so701415e9.0
        for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 09:52:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796925144; x=1797529944; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tOrj3kmQggkMDzxgdW7kk8iW8pQGbK17PdfMYv4iD50=;
        b=DveEUaluGou0WQyXPUJpOhicLoTUKU1IRrQScQzar4Yw+garO5c3KEUWoBQc3dTy+w
         bx6HAPWyFzFaGRAlGdxFIymH0eC48rgiMMq1XVHXMm4neEQv+Ra7sXpBGDFPW8mh/G2G
         b2QgjvtAYMOSxhcQzNl7nXdX3rosx8kQs548FEoRjKqHl/H34OhCN8zQ8HbbmTK0/TMc
         CrOToKEbUSS4rmL+FVOckGjj0cfPsiu7Cpt0V30RrVsPODRsGUC5MfkGbMTVwF7m3NnU
         KNM0oKkVdU59PX/dDPT1ITCZj9Z9IMSNKNbsXj5JVOLU/S4nnyPpBiTc9fzczXlEWlyZ
         DR3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925144; x=1797529944;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tOrj3kmQggkMDzxgdW7kk8iW8pQGbK17PdfMYv4iD50=;
        b=FEXXAbGnTNxxYJCDZDB+5wBCdQD9ivCY/zbK3NyJxJrUAdAtX+NRIfOctvb3Hp+1pz
         XVrCB3FlCf7M79iVo66tPt9r3772k2lC0s2q051RMgbnd6qoJQUwgfGgnapqqHeipNox
         oMtNIfNkh+mQSEKVA8EIT277bFyHby4YytGeKpcRbIMZRZzKd5gghshqMA6/5w5KkyU3
         sP/t10o7GytFAwQ1t2Tsa5EHsYluzjHtxJ6Jw6t68mBVsBc3/an2+bYFYN8Mg6eCwAiM
         7DSJyQ0AnCPPJk/SlXJfL+/Nk8w0YKG0Z3LobvoP7VtAJrOjPlol/QD8sGJo8COwiX1Q
         kG5w==
X-Forwarded-Encrypted: i=1; AL+hErFJdF+lJKljS2n8bNpnvitOtbS1y1CXX0OZ9zeZ5Lw3oADlTfcFXrNwul4/ltyKX1o6Bm2XMg==@lists.linux.dev
X-Gm-Message-State: APuU4Z/JLp/RlKkTj3rAPxpixg1Umy3z1gt/Avqw8fdXOGp5/oJ1m1Wh
	3jAEvjRflnh9tbotmDb9RQUP3yxye8ZiH+pfME5KGxqm4FS43x7bcXOS8WfeY1Ah03NBAN65MhO
	puJYvXWoD6OXZs/moSAW/Cg==
X-Received: from wmbjw11.prod.google.com ([2002:a05:600c:574b:b0:4bc:1299:841a])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:34c8:b0:4bc:31e:98ef with SMTP id 5b1f17b1804b1-4bc27a0d9cbmr2086705e9.9.1796925143480;
 Thu, 10 Dec 2026 09:52:23 -0800 (PST)
Date: Thu, 10 Dec 2026 17:52:00 +0000
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210175209.224169-1-vdonnefort@google.com>
Subject: [PATCH v4 0/9] arm64: Unmap FF-A lent memory from direct map
From: Vincent Donnefort <vdonnefort@google.com>
To: catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org, 
	akpm@linux-foundation.org, m.szyprowski@samsung.com, jenswi@kernel.org, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: mark.rutland@arm.com, robin.murphy@arm.com, ryan.roberts@arm.com, 
	sumit.garg@kernel.org, sudeep.holla@kernel.org, ardb@kernel.org, 
	thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, 
	iommu@lists.linux.dev, op-tee@lists.trustedfirmware.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"

This series is a follow-up to the discussion that has started here [1].

When memory is lent to the Secure world via FF-A, CPU speculative
accesses from NS to the lent pages can still occur as long as it retains
a cacheable mapping to it.

Ideally, lent memory would be "no-map" but that would mean giving up
MiBs of useful memory, so let's try to do better with the help of a CMA
pool.

On arm64, modifying the direct map at runtime is generally restricted
because the linear map defaults to block mapping and splitting blocks at
runtime may trigger fatal page fault, unless the CPU implements BBML3
or the entire direct map was mapped at page granularity from boot.
Forcing last-level mappings system-wide incurs a severe penalty we want
to avoid. Instead, this series introduces targeted last-level mappings
for designated memory regions, along with zap_direct_map() and
restore_direct_map() to unmap and remap pages on lend/reclaim
transitions:

1. memblock:
   - Introduce MEMBLOCK_PTEMAP to force PTE mappings only for a specific region.

2. dma-mapping:
   - Introduce the "lendable-dma-pool" CMA reserved-memory driver, which marks
     its region with MEMBLOCK_PTEMAP.

3. arm64 direct map support:
   - Introduce zap_direct_map() and restore_direct_map() to unmap and restore
     pages from the direct map (with hibernation protection), supporting both
     MEMBLOCK_PTEMAP regions and globally modifiable direct maps
     (can_set_direct_map()).

4. OP-TEE support:
   - Hook OP-TEE dynamic protected memory allocation (tee_shm_alloc_dma_mem()) to
     zap_direct_map() and restore_direct_map().

Testing:
========

Tested with QEMU v8 using OP-TEE OS (built with CFG_CORE_DYN_PROTMEM=y)
under both SMC and FF-A transports [2]

static void dump_direct_map(const char *label)
{
	printf("\n=== %s ===\n", label);
	fflush(stdout);
	system("sed -n '/Linear Mapping start/,/Linear Mapping end/p' /sys/kernel/debug/kernel_page_tables");
	fflush(stdout);
}

int main(int argc, char *argv[])
{
	int heap_fd;
	int dmabuf_fd;
	struct dma_heap_allocation_data data = { 0 };
	size_t size = 1024 * 1024; /* 1MB */

	if (argc > 1)
		size = strtoul(argv[1], NULL, 0);

	dump_direct_map("BEFORE ALLOCATION");

	heap_fd = open("/dev/dma_heap/protected,secure-video", O_RDWR);
	if (heap_fd < 0) {
		perror("open /dev/dma_heap/protected,secure-video");
		return 1;
	}

	printf("\nOpened /dev/dma_heap/protected,secure-video\n");
	printf("Allocating %zu bytes of protected memory via DMA heap...\n", size);

	data.len = size;
	data.fd_flags = O_RDWR | O_CLOEXEC;
	if (ioctl(heap_fd, DMA_HEAP_IOCTL_ALLOC, &data) < 0) {
		perror("ioctl DMA_HEAP_IOCTL_ALLOC");
		close(heap_fd);
		return 1;
	}

	dmabuf_fd = data.fd;
	printf("Successfully allocated %zu bytes! dmabuf_fd = %d\n", size, dmabuf_fd);

	dump_direct_map("DURING LEND (EXPECT HOLE IN DIRECT MAP)");

	printf("\nReleasing dmabuf_fd...\n");
	close(dmabuf_fd);
	close(heap_fd);

	dump_direct_map("AFTER RECLAIM (RESTORED DIRECT MAP)");

	return 0;
}

[1] https://lore.kernel.org/all/20260807-tegra-vpr-v4-7-5510d16af89e@nvidia.com/
[2] https://optee.readthedocs.io/en/latest/building/gits/build.html#qemu-v8

Changelog:

v4:
  - Replace dma_{zap,restore}_direct_map() with generic {zap,restore}_direct_map()
    in <linux/set_memory.h> and move range tracking and hibernation protection to
    arch/arm64/mm/pageattr.c so non-CMA callers can share the interface.
  - Use PAGE_ALIGN_DOWN() and clarify the commit message in
    "arm64: Add support for MEMBLOCK_PTEMAP" (Mike).
  - Do not restore OP-TEE dynamic protected memory if reclaim_protmem()
    fails (Sashiko).
  - Drop Sumit's v3 tags on "dma-mapping: Introduce lendable-dma-pool" and the
    OP-TEE patch due to the API and error-handling rework.
  - Rebase onto v7.4-rc4.

v3 (https://lore.kernel.org/all/20261111110738.872947-1-vdonnefort@google.com/):
  - Replace "arm,ffa-lend-pool" and OP-TEE "memory-region" DT binding with generic
    "lendable-dma-pool" compatible with "linux,cma-default" (Sumit).
  - move conflict check to flag-setting time in memblock_setclr_flag()
    (Mike)
  - Rebase onto v7.4-rc1.

v2 (https://lore.kernel.org/all/20260921110050.3977591-1-vdonnefort@google.com/):
  - Rename MEMBLOCK_LLMAP to MEMBLOCK_PTEMAP (Mike)
  - Warn on conflicting MEMBLOCK_NOMAP and MEMBLOCK_PTEMAP flags (Mike)
  - Drop DT "ll-map" property and mark MEMBLOCK_PTEMAP from ffa_lend_pool_setup() (Rob, Thierry)
  - Drop "reusable" and "no-map" property checks from ffa_lend_pool_setup() (Rob)
  - dt-bindings: Document arm,ffa-lend-pool (Rob)
  - Rework the Optee support with a separate ffa_lend_pool.c file.
  - use walk_kernel_page_table_range_lockless() for
    can_set_direct_map_range() to fix folded page table (Sashiko)
  - Add missing TLB flush in ffa_prepare_lend()
  - Disable hibernation
  - Rebase on linux-next (next-20260918) to use the new set_direct_map*() ranges (Mike)

v1 (https://lore.kernel.org/all/20260902104712.2399797-1-vdonnefort@google.com/)

Vincent Donnefort (9):
  memblock: Introduce MEMBLOCK_PTEMAP
  arm64: Add support for MEMBLOCK_PTEMAP
  dma-contiguous: Expose rmem_cma_ops
  dt-bindings: reserved-memory: Add lendable-dma-pool
  dma-mapping: Introduce lendable-dma-pool
  arm64: Introduce direct_map_is_ptemap()
  arm64: Extract non-splitting direct map helpers
  arm64: Introduce zap_direct_map() and restore_direct_map()
  optee: Unmap dynamic protected memory from direct map

 .../reserved-memory/lendable-dma-pool.yaml    |  58 +++
 arch/Kconfig                                  |   5 +
 arch/arm64/Kconfig                            |   1 +
 arch/arm64/include/asm/set_memory.h           |   4 +
 arch/arm64/mm/mmu.c                           |  22 +-
 arch/arm64/mm/pageattr.c                      | 355 +++++++++++++++++-
 drivers/tee/optee/protmem.c                   |  55 ++-
 include/linux/memblock.h                      |   9 +
 include/linux/set_memory.h                    |  18 +
 kernel/dma/Kconfig                            |   4 +
 kernel/dma/Makefile                           |   1 +
 kernel/dma/contiguous.c                       |   4 +-
 kernel/dma/contiguous.h                       |  10 +
 kernel/dma/lendable.c                         |  78 ++++
 mm/memblock.c                                 |  39 +-
 15 files changed, 630 insertions(+), 33 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/reserved-memory/lendable-dma-pool.yaml
 create mode 100644 kernel/dma/contiguous.h
 create mode 100644 kernel/dma/lendable.c


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.56.1.987.g2ec0ab4260-goog

