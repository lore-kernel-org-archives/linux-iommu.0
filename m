Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797853076;
	b=pFuB5WS4R4yDLeqP5QuQD2rEbwWwmnPQHP/2PNhBp0n4Wa25lV3OxTHGRwhuKuZDx9Rm
	 EI/NrrkW0c2G0sSc8VCpz+ErvjcF2j1Mrf6Qq7xoEqaiLXyWePkFHm9dQab3elKxR3TtP
	 oZbEEKlwcha+1GUHgynrBqQ7A49XqtZV1mpbJVcdn54FtYEdYO8gb1oF5QSD9YlCWlxy4
	 MECzmvkL74DJh3VIgFE6yuRYzG1AM2/PBJhawit/G54hqNb7lgO1nush84hvs2dEh9tue
	 c/3A7DieysErhMC5gqLApi5l+5se/SkmUbCw3Ugp7r6BnrAPXVJ1uIkHfFJ5eGf9TVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797853076;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1sJ9A5+/ONVv36G2/ViywGwtngi48vpve4My8wDmftY=;
	b=QBQeZxPzYvOanIvF0WiTnXyU/H/a7alUixwE7MfeP+qt11uqq0+vwoPSivbB8A6M6TTZ
	 pxG/i6O4uphP1/58NzgjfiQGcCQKSDv0Ter6XvouOf0UQVbLEkQ6D5nxFG6leEa3ZdHT9
	 1DkX4qYYsIdjx6mQSz9rznDhVnv62BdBb94loCWTrXrPq1pRPNB85x7jsijQQSLepU6HV
	 tAYpY5WtrZnzsaxxhnuC7pyjr4tPoXf47kpDmVr+/C3TeM0IEFYMQoYw3JKcsD14BvFZg
	 Or2SMNns25zlGEuDo35Hw66udbvX6wnQYoKNXBbmvN9UDkRAWTCmA5AUonR+eUvr7HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=nUbfkUee;
	arc=none smtp.remote-ip=115.124.30.113
Received: from out30-113.freemail.mail.aliyun.com (out30-113.freemail.mail.aliyun.com [115.124.30.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DFEA606A31A
	for <iommu@lists.linux.dev>; Mon, 21 Dec 2026 11:37:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DFEA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=nUbfkUee
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797853071; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=1sJ9A5+/ONVv36G2/ViywGwtngi48vpve4My8wDmftY=;
	b=nUbfkUeeFo4+uYDM/eixiwSaGZwMZkyaS+eyKwJwy7IA2j5mu4bC1samPmssJ61QwmcFjc5I/g5C3AjlNjgG35a+iwrJ5j7PzD9xuSohtMliuETkr/LkWvEm8pyv5BtwqokwlicWU3A/OxDIOtMeLclgOGg52M71fUl5PTfdMn8=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R181e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033032031034;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=9;SR=0;TI=SMTPD_---0XHrqj3L_1797853056;
Received: from VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XHrqj3L_1797853056 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 21 Dec 2026 19:37:50 +0800
From: Guanghui Feng <guanghuifeng@linux.alibaba.com>
To: joro@8bytes.org,
	vasant.hegde@amd.com,
	suravee.suthikulpanit@amd.com,
	will@kernel.org,
	robin.murphy@arm.com
Cc: iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Guanghui Feng <guanghuifeng@linux.alibaba.com>,
	stable@vger.kernel.org
Subject: [PATCH] iommu/amd: Flush the full domain ID space in amd_iommu_flush_tlb_all()
Date: Mon, 21 Dec 2026 19:37:08 +0800
Message-ID: <20261221113708.2727944-1-guanghuifeng@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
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

last_bdf is the largest DeviceID (BDF) of a PCI segment, but DomainIDs
are software-assigned tags from a global IDA. Commit a3cf6ab35751
("iommu/amd: Flush upto last_bdf only") applied this DeviceID bound to
the DomainID loop in amd_iommu_flush_tlb_all(); the DTE and IRT loops
are indexed by DeviceID and remain correct. iommufd can allocate
paging domains attached to no device, so DomainIDs can exceed last_bdf.

On IOMMUs without IASup, amd_iommu_flush_all_caches() falls back to
per-domain invalidation. A kdump kernel reusing the old device table
never disables the IOMMU, so its TLB may hold entries for DomainIDs
above last_bdf that no DTE references (e.g. a crash in detach_device()
between clearing the DTE and flushing the domain). The loop misses
them, and reusing those IDs lets DMA hit stale translations.

Restore the full ID space scan, as before the offending commit. The
sweep runs only on hardware without IASup, once per IOMMU init or
resume; IASup-capable hardware uses a single INVALIDATE_IOMMU_ALL,
and IVRS tables with DEV_ALL entries already set last_bdf to 0xffff.
The DTE and IRT flushes keep the last_bdf bound. Also fix the stale
comment: the function is called during IOMMU initialization and resume.

Fixes: a3cf6ab35751 ("iommu/amd: Flush upto last_bdf only")
Cc: stable@vger.kernel.org
Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
---
 drivers/iommu/amd/iommu.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/iommu/amd/iommu.c b/drivers/iommu/amd/iommu.c
index 0f04013f590d..303e056b7bfe 100644
--- a/drivers/iommu/amd/iommu.c
+++ b/drivers/iommu/amd/iommu.c
@@ -1536,14 +1536,19 @@ static void amd_iommu_flush_dte_all(struct amd_iommu *iommu)
 
 /*
  * This function uses heavy locking and may disable irqs for some time. But
- * this is no issue because it is only called during resume.
+ * this is no issue because it is only called during IOMMU initialization and
+ * resume.
  */
 static void amd_iommu_flush_tlb_all(struct amd_iommu *iommu)
 {
 	u32 dom_id;
-	u16 last_bdf = iommu->pci_seg->last_bdf;
 
-	for (dom_id = 0; dom_id <= last_bdf; ++dom_id) {
+	/*
+	 * DomainIDs are allocated independently of DeviceIDs, and a kdump
+	 * kernel may inherit stale TLB entries for any DomainID, so the
+	 * entire ID space must be invalidated.
+	 */
+	for (dom_id = 0; dom_id < MAX_DOMAIN_ID; ++dom_id) {
 		struct iommu_cmd cmd;
 		build_inv_iommu_pages(&cmd, 0, U64_MAX,
 				      dom_id, IOMMU_NO_PASID,
-- 
2.43.7

