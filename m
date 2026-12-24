Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.76.5.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798096793;
	b=bS2rVlQ6JZ0V63bvhuhQLEmf2LAsg4Bo70D4UMwJF5Di9TxdLuMnl6S3fvm3zxHktm8q
	 AfiCsWlcfNax9PdmKo4hN6ooIoRheIAPGydJMswJsbfOPDTRBPmreOAn9/CMJQX7gJ72U
	 YwU2Ul8njbBHZsoW0h5BTsWmdmDRUyGPZrxdtRkiR76jI8SVtg0fYdAeXAuHfvo+GbRt2
	 Q48r6hSLQNELzapbiQ1dHIA+7pNA0EPlB0zUxkiExQVUUAGrBV98StV7Z6+LhevwbtgAQ
	 7+eEpHKppS0Dmo7oSeP732ZlphsAzPY0WrmA+IovCicSQ5fxxguHSQ0naxGDcG0rw2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798096793;
	h=DMARC-Filter:X-MD-Sfrom:X-MD-SrcIP:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:DKIM-Signature;
	bh=9/W0W7E61ngklfX8wQLbfH8k13HM+5hXiX9ReiODcQg=;
	b=M0r5SVzs/kXBI9R+9bUiNvLA52KU8HxgojztevtCKea899fk6MDioB8LloPhKNsXOq/r
	 MnAsJtTYqW0oxvEGOe59l4jdUGs6QjCvQ/K7JRCoxQ/7VVfHJQrMpXDj7OnxSbC0eaJlW
	 sB2cVFeZLK/JghPQrq47sua9CrlWphlj74lL9R9swy1Aq3BY7wk9T0nIz7G4PWcjTNbyU
	 +8esv+tbXqXEp22Z9II1g2+OKbI92yRi+BgnmIm8aUVfxVR71cmi7BnfEekgX69siT25W
	 XR4fsMZfGpFQcIylJAYTyG24IB+hWDY0M5rw1VHjeODQH8LdLCXBqAV8TRqwOjazzjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baidu.com;
	spf=pass smtp.mailfrom=baidu.com;
	dkim=pass header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=VthmSEzc;
	arc=none smtp.remote-ip=180.76.5.236
Received: from outbound.baidu.com (outbound.baidu.com [180.76.5.236])
	by smtp.subspace.kernel.org (Postfix) with SMTP id 323E3606A31F
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 07:19:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 323E3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=baidu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baidu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=VthmSEzc
X-MD-Sfrom: lirongqing@baidu.com
X-MD-SrcIP: 172.31.50.47
From: lirongqing <lirongqing@baidu.com>
To: Marek Szyprowski <m.szyprowski@samsung.com>, Robin Murphy
	<robin.murphy@arm.com>, <iommu@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>
CC: Li RongQing <lirongqing@baidu.com>
Subject: [PATCH] swiotlb: cache the CC platform flags for the map-time checks
Date: Thu, 24 Dec 2026 15:19:41 +0800
Message-ID: <20261224071941.1719-1-lirongqing@baidu.com>
X-Mailer: git-send-email 2.17.1
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-ClientProxiedBy: bjhj-exc7.internal.baidu.com (172.31.3.17) To
 bjkjy-exc3.internal.baidu.com (172.31.50.47)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=baidu.com;
	s=selector1; t=1798096789;
	bh=9/W0W7E61ngklfX8wQLbfH8k13HM+5hXiX9ReiODcQg=;
	h=From:To:CC:Subject:Date:Message-ID:Content-Type;
	b=VthmSEzcjUF5UkVRPlep0Xm1l6m2GelYlmPAxuCQDwatOsHbeQdzu4f2eVsw0zPGo
	 0kJmAvQmQe422fRFu5uuliK9U1FheEs4I7rsqFtTuEI245siOMLm2mxXRDdMU3Y6Tf
	 CWUrQey1nsj74A7d+EyipkMqtgPBDYw5hPd/BZx2kNVzN98JtwlME5PaJTGoSIi8DS
	 5y8+H7lJcxOZF8iX+o6CnMJrFu6KuSa3TviD/+NpOViKsVxbnYNT55bmKfeSjsKDXg
	 Qh+iC8Y2hzqFIL5LKtzCm76+T+FQ9OUSjnVkgfIAm6hxJ8ESA//MJXoWi+mDa6qe+W
	 0ur5losmz/sTg==

From: Li RongQing <lirongqing@baidu.com>

swiotlb_tbl_map_single() calls cc_platform_has() two or three times on
every mapping, but the checked attributes are boot-constant: the
architecture confidential-computing detection code sets them once
during boot and nothing toggles them afterwards. Cache them in
__ro_after_init variables computed by swiotlb_init_cc_flags(), which
swiotlb_init_remap() calls before any early return, so that every
SWIOTLB platform computes them during boot before any device maps.
The cached values are then used on the mapping hot path.

The flags are deliberately not initialized from swiotlb_init_late():
it can be invoked after the read-only sections have been marked, and
writing __ro_after_init variables from there would fault.

Signed-off-by: Li RongQing <lirongqing@baidu.com>
---
 kernel/dma/swiotlb.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/kernel/dma/swiotlb.c b/kernel/dma/swiotlb.c
index 2eac4bf..dbf2abd 100644
--- a/kernel/dma/swiotlb.c
+++ b/kernel/dma/swiotlb.c
@@ -102,6 +102,9 @@ static struct io_tlb_mem io_tlb_default_mem;
 
 static unsigned long default_nslabs = IO_TLB_DEFAULT_SIZE >> IO_TLB_SHIFT;
 static unsigned long default_nareas;
+static bool cc_mem_encrypt __ro_after_init;
+static bool cc_guest_mem_encrypt __ro_after_init;
+static bool cc_host_mem_encrypt __ro_after_init;
 static bool swiotlb_cmdline_size_set __initdata;
 
 /**
@@ -525,6 +528,13 @@ static void __init *swiotlb_memblock_alloc(unsigned long nslabs,
 	return tlb;
 }
 
+static void __init swiotlb_init_cc_flags(void)
+{
+	cc_mem_encrypt = cc_platform_has(CC_ATTR_MEM_ENCRYPT);
+	cc_guest_mem_encrypt = cc_platform_has(CC_ATTR_GUEST_MEM_ENCRYPT);
+	cc_host_mem_encrypt = cc_platform_has(CC_ATTR_HOST_MEM_ENCRYPT);
+}
+
 /*
  * Statically reserve bounce buffer space and initialize bounce buffer data
  * structures for the software IO TLB used to implement the DMA API.
@@ -538,6 +548,8 @@ void __init swiotlb_init_remap(bool addressing_limit, unsigned int flags,
 	size_t alloc_size;
 	void *tlb;
 
+	swiotlb_init_cc_flags();
+
 	if (!addressing_limit && !swiotlb_force_bounce)
 		return;
 	if (swiotlb_force_disable)
@@ -1631,16 +1643,16 @@ phys_addr_t swiotlb_tbl_map_single(struct device *dev, phys_addr_t orig_addr,
 		return (phys_addr_t)DMA_MAPPING_ERROR;
 	}
 
-	if (cc_platform_has(CC_ATTR_MEM_ENCRYPT))
+	if (cc_mem_encrypt)
 		pr_warn_once("Memory encryption is active and system is using DMA bounce buffers\n");
 
-	if (cc_platform_has(CC_ATTR_GUEST_MEM_ENCRYPT)) {
+	if (cc_guest_mem_encrypt) {
 
 		/* swiotlb pool is incorrect for this device */
 		if (unlikely(mem->cc_shared != force_dma_unencrypted(dev)))
 			return (phys_addr_t)DMA_MAPPING_ERROR;
 
-	} else if (cc_platform_has(CC_ATTR_HOST_MEM_ENCRYPT)) {
+	} else if (cc_host_mem_encrypt) {
 		/*
 		 * On hosts with memory encryption, SWIOTLB-backed memory is
 		 * unencrypted. DMA addresses returned for bounce buffers must
-- 
2.9.4

