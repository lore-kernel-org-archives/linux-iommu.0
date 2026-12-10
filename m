Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925150;
	b=JYbYjOIvHSlBuwgBUUKUwCNmEtV+C+5pF9q+WtTCO1uCkkS7rmIxnQayeUKjL+E3FE7D
	 aj8wLNTCaY7T6BFFnWktWgdKChA7v91ntjZjRAiy43JcG7BPx9TPYYm9aX6N3/eP9KCEX
	 uUp42fy0ZePuWBWlqu8dDLYFBSI8SxBNZVP8g/d/SGnXnRwPPfxDTiXSHWmricDkxahb6
	 ZX0po4kRy0zb1pSipXOVy1PrXdPAczNFsJOIS32jNBBpmJbmedMrP5yAOziaH7ya5GNxV
	 D2BxFoktlbWIbMdTpdkPh9ysChUWyKxU9p0gII7h0mqq0wr5oOhhCCbZZYQRMRmS9xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=E7ZIOe+8rxVHD44M+SEMCcVaNI3ozmmagFilLpl+Td0=;
	b=HZ6SrS60Kt+be6buj2k3QYmCejr1acnDRD0GGKpD85JEW16lNKcUUIeeJgdZN/YA2qI6
	 bk48e2b1wH/EkPzju5s/K2lYg9NLIs3tYU24Z95T8ZVqPuf2YBz+i/EOUn8YExihs4/x0
	 54eOHHMYyi01va0tcgdSIP1gZj1AnABgkcfwmadikGfWAFS/nGEJvLWqpMSxZ2aFPjbXF
	 t38XfPRAM2jPKT171hGmZm9BvYfvzpbXj5LYxOeSlxKaQVetx/SujZkc94W924frUtzKf
	 Kbh2FJe9RYSodjhQT2L3TE2qS8hXuraL9aBYx7aNZJ3pvymmsVRxwqTZAeDd8JPmCFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YaKLXhKw;
	arc=none smtp.remote-ip=209.85.128.72
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com [209.85.128.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA668606A6A4
	for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 17:52:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA668606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YaKLXhKw
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4a1fdde384cso517165e9.3
        for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 09:52:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796925148; x=1797529948; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E7ZIOe+8rxVHD44M+SEMCcVaNI3ozmmagFilLpl+Td0=;
        b=YaKLXhKwtV5svhQgtioi6+aXDD0l4YBoYiFNFMuvH/MqF9aLQC5D+3aB/q0sNMTerU
         qBPO6a5Pf0YC/oNEO8jYkMJVJK4cNod8pafd9KDMJRbSNVog0sK3XqGgd2y57n6dkyo0
         qquvPsnwHJb7+c/6uQ4l3vZdp56RD+3XcxqceycBg7LBeuWZSqEPZr/9lKjgPx23MMwF
         glXX/ajvzN4bBipSQwavb0mK1e0cK+G5Ml5D5cgSZG1DklcTGK0LvC6lXublHhA9tz/L
         hyidxVdh2kBWDwR1IkJwjOjZiR6iAmPEjo6s6O3KUOMDi6OZhQc/lI8/6wzl5C78eWmH
         D4eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925148; x=1797529948;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E7ZIOe+8rxVHD44M+SEMCcVaNI3ozmmagFilLpl+Td0=;
        b=c4y7M4x9x6b4UXV58R4tWGMO0bwaa7NdtZA9RqsNinuDGiqF223XITsOsW/HoebkjY
         ccfq4w+TPkVps0WDGqvYhSqv/FBcztZIGEmN2IYbEFstVxl3mtbJ8AowbOJW4euyI8K9
         rF2VsrX/51gqkCY2rP+Vd2pcbjRiGnq2ty1rnHwPSS6iEJKg8Dzflvnzp9nscb/YsuLt
         3pnH3TQQETGSJvQ3uKWn3xJJcYtbvnwJnkqeZRiqlLU2PmSKPUTxdxB/Hlrw+t8bd8qw
         ZQ5ExPbHrI3V2SbnIujyFxEJViXuPkHKB/TwgiYgChB7/0xgxb8fwuy7YVokg30JM/V1
         /3XQ==
X-Forwarded-Encrypted: i=1; AL+hErF1oi9936fh9KDaZQVF0iJ5ICkHwOv7fk4b01SGxvZox6C+7nMkAeaitXkF9ZIvJHjziyTCeA==@lists.linux.dev
X-Gm-Message-State: APuU4Z/qGAASW63tF3+zmbqAmaalnl2WWnkF74N3agEe4Qhm35j3GEj8
	5RqpsnMklmjWS2lEiiHVHyedhjrC44pHw768NY19k2M/EPJDRvVifDwUK3c1BIKc/3kAKCaCJw1
	67kxMHnwAu5izyOhRDh/mfQ==
X-Received: from wmtf12.prod.google.com ([2002:a05:600c:8b4c:b0:4bc:1a56:a102])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600d:15:b0:4bc:245f:67ac with SMTP id 5b1f17b1804b1-4bc27a3df80mr1452485e9.30.1796925148095;
 Thu, 10 Dec 2026 09:52:28 -0800 (PST)
Date: Thu, 10 Dec 2026 17:52:05 +0000
In-Reply-To: <20261210175209.224169-1-vdonnefort@google.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261210175209.224169-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210175209.224169-6-vdonnefort@google.com>
Subject: [PATCH v4 5/9] dma-mapping: Introduce lendable-dma-pool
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

On arm64, when memory is lent to secure world (e.g. via Arm FF-A), fatal
CPU speculative reads can still occur while it retains a cacheable
direct mapping. Introduce the "lendable-dma-pool" reserved-memory CMA
pool to force PTE-level mappings with MEMBLOCK_PTEMAP in a specific
region instead of having to split the entire direct map to PTE-level.

Devices may use the pool via "memory-region" or "linux,cma-default":

  reserved-memory {
      #address-cells = <0x2>;
      #size-cells = <0x2>;
      ranges;

      linux,cma {
          compatible = "lendable-dma-pool";
          reusable;
          linux,cma-default;
          size = <0x0 0x4000000>;
      };
  };

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 kernel/dma/Kconfig    |  4 +++
 kernel/dma/Makefile   |  1 +
 kernel/dma/lendable.c | 78 +++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 83 insertions(+)
 create mode 100644 kernel/dma/lendable.c

diff --git a/kernel/dma/Kconfig b/kernel/dma/Kconfig
index 3830a63ae032..4139d9755571 100644
--- a/kernel/dma/Kconfig
+++ b/kernel/dma/Kconfig
@@ -192,6 +192,10 @@ config DMA_CMA
 
 if  DMA_CMA
 
+config DMA_LENDABLE
+	def_bool y
+	depends on OF_RESERVED_MEM
+
 config DMA_NUMA_CMA
 	bool "Enable separate DMA Contiguous Memory Area for NUMA Node"
 	depends on NUMA
diff --git a/kernel/dma/Makefile b/kernel/dma/Makefile
index 6977033444a3..6b257d82bd9b 100644
--- a/kernel/dma/Makefile
+++ b/kernel/dma/Makefile
@@ -4,6 +4,7 @@ obj-$(CONFIG_HAS_DMA)			+= mapping.o direct.o
 obj-$(CONFIG_DMA_OPS_HELPERS)		+= ops_helpers.o
 obj-$(CONFIG_ARCH_HAS_DMA_OPS)		+= dummy.o
 obj-$(CONFIG_DMA_CMA)			+= contiguous.o
+obj-$(CONFIG_DMA_LENDABLE)		+= lendable.o
 obj-$(CONFIG_DMA_DECLARE_COHERENT)	+= coherent.o
 obj-$(CONFIG_DMA_API_DEBUG)		+= debug.o
 obj-$(CONFIG_SWIOTLB)			+= swiotlb.o
diff --git a/kernel/dma/lendable.c b/kernel/dma/lendable.c
new file mode 100644
index 000000000000..2e93a0b673c1
--- /dev/null
+++ b/kernel/dma/lendable.c
@@ -0,0 +1,78 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Lendable DMA Contiguous Memory Pool
+ *
+ * Reserved-memory CMA pool compatible with "lendable-dma-pool" backed by
+ * MEMBLOCK_PTEMAP so its pages can be unmapped from the kernel direct map.
+ *
+ * Copyright (C) 2026 Google LLC
+ * Author: Vincent Donnefort <vdonnefort@google.com>
+ */
+
+#include <linux/cma.h>
+#include <linux/init.h>
+#include <linux/memblock.h>
+#include <linux/mm.h>
+#include <linux/of_reserved_mem.h>
+
+#include "contiguous.h"
+
+/*
+ * rmem_cma_ops returns -ENODEV on invalid DT properties so "shared-dma-pool"
+ * can fall back to rmem_dma_ops. "lendable-dma-pool" has no fallback, and
+ * of_reserved_mem treats -ENODEV as non-fatal (leaving the region reserved),
+ * so translate it to -EINVAL.
+ */
+static int __init rmem_lendable_err(int ret)
+{
+	return ret == -ENODEV ? -EINVAL : ret;
+}
+
+static int __init rmem_lendable_validate(unsigned long node, phys_addr_t *align)
+{
+	return rmem_lendable_err(rmem_cma_ops.node_validate(node, align));
+}
+
+static int __init rmem_lendable_fixup(unsigned long node, phys_addr_t base, phys_addr_t size)
+{
+	int ret;
+
+	if (!IS_ALIGNED(base | size, CMA_MIN_ALIGNMENT_BYTES))
+		return -EINVAL;
+
+	ret = rmem_lendable_err(rmem_cma_ops.node_fixup(node, base, size));
+	if (ret)
+		return ret;
+
+	return memblock_mark_ptemap(base, size);
+}
+
+static int __init rmem_lendable_setup(unsigned long node, struct reserved_mem *rmem)
+{
+	int ret = rmem_lendable_err(rmem_cma_ops.node_init(node, rmem));
+
+	if (ret)
+		memblock_clear_ptemap(rmem->base, rmem->size);
+
+	return ret;
+}
+
+static int rmem_lendable_device_init(struct reserved_mem *rmem, struct device *dev)
+{
+	return rmem_cma_ops.device_init(rmem, dev);
+}
+
+static void rmem_lendable_device_release(struct reserved_mem *rmem, struct device *dev)
+{
+	rmem_cma_ops.device_release(rmem, dev);
+}
+
+static const struct reserved_mem_ops rmem_lendable_ops = {
+	.node_validate	= rmem_lendable_validate,
+	.node_fixup	= rmem_lendable_fixup,
+	.node_init	= rmem_lendable_setup,
+	.device_init	= rmem_lendable_device_init,
+	.device_release	= rmem_lendable_device_release,
+};
+
+RESERVEDMEM_OF_DECLARE(cma_lendable, "lendable-dma-pool", &rmem_lendable_ops);
-- 
2.56.1.987.g2ec0ab4260-goog

