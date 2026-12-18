Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592235;
	b=HTtd3H+Wpfd31CDGEZabzAyas2Gb2vgluOhGSOhJgq/+16EDsT+WnTXD+jZejF2bS2Vk
	 XYiUvi1OinChqslIpD3oEA5at1tORFQkLrNp+4nPNaDbbse9hucFiLIhKoiac0AHZ9prw
	 OhP1tJmJtu+CeuH0dhYb4pHG1hRinTSl5wOtM8MJWoeCgCchcUS2CFIgRqq5zE8qvaj/a
	 YjjVe/N+nsADCXRKSE8COCGbLWCRGwk396xYnoJpbmxC+4YEF2/K87L7DHnF1g7YA6ywD
	 JaecTU/zTKl6xn47kLtNRACf3eY27a5SqcaaJAKPzqiYIPBltQEq4y3/yZAAQleztuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592235;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-CMS-MailID:X-Msg-Generator:Content-Type:
	 X-RootMTR:X-EPHeader:X-CMS-RootMailID:References;
	bh=U3/aPPa1c510DfnayG9GIAce8/1PV9To2H3alJBROSE=;
	b=Ww+Lf3LJMsLYvXBpAuACXBDwXy7Of5ZfAL6CTYVVQar8cHyVV5e+BQzwzdW8/+3bZ+zc
	 JvV7OjOg6ADDSrT12Q74JrM+RlGyK+F3YE6/s6EkW6JKBL+oKC8BlQXpX43KOdghHQSKe
	 7c8bvV53sjGptrmvfCnqCZbGrD1cHRUw4AQkOHOpsvX0VGJOj/4I1tTYczFLkpKRTq37U
	 T4omRl+a60EfOM9IT1SbKl57qgSWUSvfeMECk+m3m0Y1wHpJAtrL0pGBBbI+l8JjcWfCE
	 Jy6QLU7g86KagY/l+eJcgxTaoKdZkVQOUi3N1y0VfoIwHPhngHN5tBofOWuhv024L7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=e5w9ySp4;
	arc=none smtp.remote-ip=210.118.77.11
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 765E6606A32E
	for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 11:10:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 765E6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=e5w9ySp4
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261218111027euoutp018912fa71f44eef8535d8aa077dce8054~yVJtW0quz0976509765euoutp01-
	for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 11:10:27 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261218111027euoutp018912fa71f44eef8535d8aa077dce8054~yVJtW0quz0976509765euoutp01-
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797592227;
	bh=U3/aPPa1c510DfnayG9GIAce8/1PV9To2H3alJBROSE=;
	h=From:To:Cc:Subject:Date:References:From;
	b=e5w9ySp4YItwRdUUTaKFDINd1skUHTeI6xoobkr4mtgCW+M6ajni9w291nXoVVzXO
	 JaZzU8beCw7Ekhpy7HqPFpeDxyaY2h7TobhngJKM1x1YIhOD3N5LTqYV4jOC+JNisj
	 AsgMaFtPsMzwOPmsKqw3mIXzAHW1FjpNnrwvih5g=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261218111027eucas1p1e7ff72137476493598cca0cd90b3a0eb~yVJtG3_UD0878708787eucas1p17;
	Fri, 18 Dec 2026 11:10:27 +0000 (GMT)
Received: from AMDC4653.digital.local (unknown [106.120.51.32]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261218111026eusmtip267fe2a724eebab2e47fdeafbff0904c1~yVJsgJ3kR3199331993eusmtip2_;
	Fri, 18 Dec 2026 11:10:26 +0000 (GMT)
From: Marek Szyprowski <m.szyprowski@samsung.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, iommu@lists.linux.dev, Marek Szyprowski
	<m.szyprowski@samsung.com>, Robin Murphy <robin.murphy@arm.com>, Jakub
	Kicinski <kuba@kernel.org>, Magnus Lindholm <linmag7@gmail.com>
Subject: [GIT PULL] dma-mapping updates for Linux 7.5
Date: Fri, 18 Dec 2026 11:54:17 +0100
Message-ID: <20261218105419.3571860-1-m.szyprowski@samsung.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261218111027eucas1p1e7ff72137476493598cca0cd90b3a0eb
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261218111027eucas1p1e7ff72137476493598cca0cd90b3a0eb
X-EPHeader: CA
X-CMS-RootMailID: 20261218111027eucas1p1e7ff72137476493598cca0cd90b3a0eb
References: <CGME20261218111027eucas1p1e7ff72137476493598cca0cd90b3a0eb@eucas1p1.samsung.com>

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/mszyprowski/linux.git tags/dma-mapping-7.5-2026-12-18

for you to fetch changes up to e264120ed55a981479dd004fed19cc5e95a0a1f5:

  dma-contiguous: reject missing and empty CMA cmdline parameter values (2026-12-08 13:36:41 +0100)

----------------------------------------------------------------
dma-mapping updates for Linux 7.5:

- new dma_alloc_coherent_node() / dma_alloc_attrs_node() API for
  NUMA-aware coherent allocations, with the node passed down through the
  dma-direct, dma-contiguous and dma-iommu paths; this lets networking
  drivers allocate rings and buffers close to the NAPI-handling core
  without set_dev_node() tricks (Jakub Kicinski)

- fixes for DMA_ATTR_NO_KERNEL_MAPPING allocations in dma-direct: zero
  the allocated memory and do not skip cache maintenance for highmem
  pages; arch_dma_prep_coherent() is now required to handle highmem and
  was fixed accordingly on xtensa, MIPS and powerpc (Marek Szyprowski)

- dma-debug cleanups: skip debugfs registration when dma-debug is not
  initialized and remove an obsolete mapping dump helper (Avi Weiss)

- minor fixes and cleanups: eliminate a spurious CMA allocation warning
  in atomic_pool_expand() (Maximilian Heyne), use system_percpu_wq for
  dynamic swiotlb pool freeing (Kohei Enju), allocate the restricted DMA
  pool slot array with kvzalloc() (Zhendong Liu), reject missing and
  empty CMA command line parameter values, fix a stale dma_map_benchmark
  path in Kconfig (Zenghui Yu) and remove redundant 0x prefixes in
  messages (Thorsten Blum)

Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>

----------------------------------------------------------------
Avi Weiss (2):
      dma-debug: Skip debugfs registration when uninitialized
      dma-debug: Remove obsolete mapping dump helper

Jakub Kicinski (11):
      dma-mapping: add dma_alloc_attrs_node() and dma_alloc_coherent_node()
      dma-direct: add dma_direct_alloc_node()
      iommu/dma: pass the NUMA node to iommu_dma_alloc()
      dma-contiguous: pass the NUMA node to dma_alloc_contiguous()
      eth: libwx: restore the device's NUMA node after ring allocation
      eth: libwx: use dma_alloc_coherent_node()
      eth: ixgbe: use dma_alloc_coherent_node()
      eth: xgbe: use dma_alloc_coherent_node()
      eth: fungible: use dma_alloc_coherent_node()
      eth: mlx5: use dma_alloc_coherent_node()
      eth: mlx4: use dma_alloc_coherent_node()

Kohei Enju (1):
      dma: swiotlb: Use system_percpu_wq for dynamic pool freeing

Marek Szyprowski (11):
      Merge tag 'dma_alloc_coherent_node' of git://git.kernel.org/pub/scm/linux/kernel/git/kuba/linux into dma-mapping-for-next
      xtensa: write back dirty lines in arch_dma_prep_coherent()
      xtensa: handle highmem pages in arch_dma_prep_coherent()
      MIPS: mm: handle highmem pages in arch_dma_prep_coherent()
      powerpc/mm: skip kmap for lowmem pages in __dma_sync_page()
      powerpc/mm: handle highmem pages in arch_dma_prep_coherent()
      dma-mapping: document that arch_dma_prep_coherent() must handle highmem
      dma-direct: do not skip cache maintenance for highmem pages in no-mapping allocations
      dma-direct: zero memory allocated with DMA_ATTR_NO_KERNEL_MAPPING
      Merge tag 'no_kernel_mapping_fixes' into dma-mapping-for-next
      dma-contiguous: reject missing and empty CMA cmdline parameter values

Maximilian Heyne (1):
      dma/pool: eliminate CMA alloc warning in atomic_pool_expand

Thorsten Blum (1):
      dma: Remove redundant 0x prefixes

Zenghui Yu (1):
      dma-mapping: fix stale path to dma_map_benchmark in Kconfig

Zhendong Liu (1):
      dma: swiotlb: Allocate the restricted DMA pool slot array with kvzalloc()

 Documentation/core-api/dma-api.rst                | 17 +++++++++
 arch/mips/mm/dma-noncoherent.c                    | 10 +++---
 arch/powerpc/mm/dma-noncoherent.c                 | 16 +++++----
 arch/x86/kernel/amd_gart_64.c                     |  1 -
 arch/xtensa/kernel/pci-dma.c                      | 12 ++++++-
 drivers/iommu/dma-iommu.c                         | 30 +++++++++-------
 drivers/net/ethernet/amd/xgbe/xgbe-desc.c         |  6 +---
 drivers/net/ethernet/fungible/funcore/fun_queue.c |  8 ++---
 drivers/net/ethernet/intel/ixgbe/ixgbe_main.c     | 20 ++++-------
 drivers/net/ethernet/mellanox/mlx4/alloc.c        | 12 +++----
 drivers/net/ethernet/mellanox/mlx4/en_cq.c        |  9 ++---
 drivers/net/ethernet/mellanox/mlx4/en_netdev.c    |  2 +-
 drivers/net/ethernet/mellanox/mlx4/en_rx.c        |  5 ++-
 drivers/net/ethernet/mellanox/mlx4/en_tx.c        |  5 ++-
 drivers/net/ethernet/mellanox/mlx5/core/alloc.c   | 24 ++-----------
 drivers/net/ethernet/mellanox/mlx5/core/main.c    |  4 ---
 drivers/net/ethernet/wangxun/libwx/wx_lib.c       | 22 +++++-------
 include/linux/dma-direct.h                        | 11 ++++--
 include/linux/dma-map-ops.h                       | 20 +++++++----
 include/linux/dma-mapping.h                       | 14 ++++++++
 include/linux/iommu-dma.h                         |  2 +-
 include/linux/mlx4/device.h                       |  2 +-
 include/linux/mlx5/driver.h                       |  2 --
 kernel/dma/Kconfig                                |  2 +-
 kernel/dma/contiguous.c                           | 22 ++++++------
 kernel/dma/debug.c                                | 44 +++++------------------
 kernel/dma/direct.c                               | 31 +++++++++-------
 kernel/dma/mapping.c                              | 40 ++++++++++++++++++---
 kernel/dma/ops_helpers.c                          |  5 +--
 kernel/dma/pool.c                                 |  2 +-
 kernel/dma/swiotlb.c                              | 10 +++---
 31 files changed, 217 insertions(+), 193 deletions(-)
----------------------------------------------------------------

Thanks!

Best regards
Marek Szyprowski, PhD
Samsung R&D Institute Poland
