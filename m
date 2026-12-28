Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.76.5.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798442619;
	b=ebfaoo7uHR7OcERbON5+C/eZyRq5sEaG6pPQE3dJKbzV6BmfGkypYITV0Qcpe8USNrj4
	 aZDffDb0TFIbjeHevBe43+crKrS3hOHoGHwNQ2OJTNuJGWCy/AEkBtzfqaeJv7NRG3WEU
	 CcvNkKGEAfLCIL+I4bQh/jWsOTZjjZnFCbRXnutkOe+gH09eVqDAlT3z20F5zGDZJ5A3y
	 S1r4EgCvXTeJdY7zOSKPH/4J+rx7btBgjLhPKvIn/qYyTqBECOrr7FSr8b7wxHTTN2nRM
	 qLvVMyyd8IWQerioHEhbo2w2m52GRwvqUqHXocujn551qbadNDJNFhb2ZvD0OTPTb2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798442619;
	h=DMARC-Filter:X-MD-Sfrom:X-MD-SrcIP:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:DKIM-Signature;
	bh=4zYPCqZF+HZaHwe3sXy6TWhLYKSM4Os7HwywkOsw7Tk=;
	b=gzKl8OiaGbf92DqM44pyENbn+VBOz6M/k29zmlPMVjPyohVtQBqCt76ASlSc2gA3Bubc
	 IdP2BDr5UeDwpa1p9EdXiVAK3qKgiA1wBE8Z9qgxWrcSgs6W+ksZ/u3NGwnJqfiTpH33E
	 LLTYT3OaGMeKWQcHZJegv7y4fJoQNkd0cQUkKTIGXJ9xSbfvBCrRVSniM3YGb7IMjF0Lg
	 0ckXKcS+YvEV46/a7tfqZTD2v/FCScAd4TGJos5JQ9sQvLi6n5UhZwIoauvJY3WODEv5i
	 wYhy+9mPtbNQblnnwm4CluBCy4JIRH8A+yjxz5cHfifrDwVXhHhEbyAJDir3d0qnguw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baidu.com;
	spf=pass smtp.mailfrom=baidu.com;
	dkim=pass header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b="VNyZlg/j";
	arc=none smtp.remote-ip=180.76.5.236
Received: from outbound.baidu.com (outbound.baidu.com [180.76.5.236])
	by smtp.subspace.kernel.org (Postfix) with SMTP id CED39606A31F
	for <iommu@lists.linux.dev>; Mon, 28 Dec 2026 07:23:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CED39606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=baidu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baidu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=VNyZlg/j
X-MD-Sfrom: lirongqing@baidu.com
X-MD-SrcIP: 172.31.50.47
From: lirongqing <lirongqing@baidu.com>
To: Marek Szyprowski <m.szyprowski@samsung.com>, Robin Murphy
	<robin.murphy@arm.com>, <iommu@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>
CC: Li RongQing <lirongqing@baidu.com>
Subject: [PATCH] swiotlb: tolerate dynamic pool allocation failures quietly
Date: Mon, 28 Dec 2026 15:23:23 +0800
Message-ID: <20261228072323.1720-1-lirongqing@baidu.com>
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
X-ClientProxiedBy: bjkjy-exc13.internal.baidu.com (172.31.51.13) To
 bjkjy-exc3.internal.baidu.com (172.31.50.47)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=baidu.com;
	s=selector1; t=1798442614;
	bh=4zYPCqZF+HZaHwe3sXy6TWhLYKSM4Os7HwywkOsw7Tk=;
	h=From:To:CC:Subject:Date:Message-ID:Content-Type;
	b=VNyZlg/jKZqMJvHmqhHTOHQumDhfIQ19BWUVUXFHobtAHD6FOzjj2x9zUn1YReLVr
	 3KsUunCrepFg9alutBavv4NHM9LeUsq1qPaUDSh8nVtnyufliCVLNwyx2Bfl2E5JL3
	 mJQCMzlWKlPs+iDfPY+/Odb5g4yQEHwNA6BD0b1BD9Lu+lSCOa9K3oHdED/2p/Pos5
	 1GbuMnivYlKvK9LERyE5RtnGGAr+MDSWjUmduD6G+xaxZMplkAXLdkisiY27DWPPHB
	 bn4qEmJP/ekgQuNkOVQX5W9peZ/a+HJCnDul/izbe5n0V0PfUqZXLiwN3TbQzE12Fe
	 QBZg+8GpDsFpA==

From: Li RongQing <lirongqing@baidu.com>

Dynamic pools are allocated exactly when the system is under memory
pressure, and both call sites handle allocation failure: the worker
retries smaller sizes and is rescheduled on the next demand, and the
transient path fails the mapping.  The page allocator nevertheless
reports every failed attempt with warn_alloc(), including a full
memory state dump.

Pass __GFP_NOWARN at both call sites, and __GFP_NORETRY to the worker:
the OOM killer is never invoked for the high-order TLB allocation, but
it can be reached by the small pool structure and slot array
allocations, and killing a task for bounce buffer metadata is
disproportionate -- the whole pool is freed again if the slot array
still cannot be allocated.

Signed-off-by: Li RongQing <lirongqing@baidu.com>
---
 kernel/dma/swiotlb.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/kernel/dma/swiotlb.c b/kernel/dma/swiotlb.c
index 5ac9a0e..ee3df33 100644
--- a/kernel/dma/swiotlb.c
+++ b/kernel/dma/swiotlb.c
@@ -1016,7 +1016,8 @@ static void swiotlb_dyn_alloc(struct work_struct *work)
 	struct io_tlb_pool *pool;
 
 	pool = swiotlb_alloc_pool(NULL, mem, IO_TLB_MIN_SLABS, default_nslabs,
-				  default_nareas, mem->phys_limit, GFP_KERNEL);
+				  default_nareas, mem->phys_limit,
+				  GFP_KERNEL | __GFP_NOWARN | __GFP_NORETRY);
 	if (!pool) {
 		pr_warn_ratelimited("Failed to allocate new pool");
 		return;
@@ -1511,7 +1512,7 @@ static int swiotlb_find_slots(struct device *dev, phys_addr_t orig_addr,
 	nslabs = nr_slots(alloc_size);
 	phys_limit = min_not_zero(*dev->dma_mask, dev->bus_dma_limit);
 	pool = swiotlb_alloc_pool(dev, mem, nslabs, nslabs, 1, phys_limit,
-				  GFP_NOWAIT);
+				  GFP_NOWAIT | __GFP_NOWARN);
 	if (!pool)
 		return -1;
 
-- 
2.9.4

