Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798641230;
	b=10pE/rXBPUbF/b/w0qL3ExD0u61uk76UxNs84IlLETGZOoFtEWwo8l5jRuAGgHglcIJ1
	 MabtAz5E9cPpDxl5FhhsoE9DnuDTcbNeq+MLKRlIj8lmcqLE95WE5elOHDmi0CU0IGQRC
	 ZgoDdF3xr8MHgEibntjRpLVRVWSwu/jDIseUd3MaVbV2M+A0E6UgTmBEmRvpQkjUyMFfN
	 syKwglRiKY/dg3ODh29BV93BR7Zb352W/1wTkOyp6tkdnL/zX9TeWdlJJgwZth3+C1UNx
	 GhgDjc+jEq0485I+Gt2ESBuLgHUNrJkaIC90DXW1Tdp7f7zz/1uI05WEmFkWgp7U82Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798641230;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/taE/wzq3I6DRjuyfzBE8IsWd3uMaPzm5yf56D122j0=;
	b=kJMYsj2aAKldQxeOi+NJ+q5uHZw/L1RwqVtsTPV3vKNYVhkCPIrEOb8cf3bpHNlZp0IC
	 YiZsgMyVPTYvseK+YwcewOD48akHpjWtM+ieUuDp/USDvxBBwmCMXyWSzz+qOOqD3mW0T
	 2JcabBZQIvVv7j4U1BeV/dkyeJ5k3UnI5oAdQL7BlH/YoAaUA6Cqr5TOlw2Fqpb6xIqTo
	 BbVlC0PSgOV+0iAs0jQsZWcKD0CFxSAZ6n3uCePaCoWJYyu7Hz0QrcLF228EVrz2qGcq7
	 btrbUZN/mVRoGtheATUNFXFFlZuQNgDxbDU9lpVvN5F8isovSMd4PgRubOWWg5MiIuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Dt4S06kF;
	arc=none smtp.remote-ip=115.124.30.131
Received: from out30-131.freemail.mail.aliyun.com (out30-131.freemail.mail.aliyun.com [115.124.30.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D0C1606A683
	for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 14:33:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D0C1606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Dt4S06kF
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798641225; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=/taE/wzq3I6DRjuyfzBE8IsWd3uMaPzm5yf56D122j0=;
	b=Dt4S06kF/DO3AW0Cpu+JZW98ZLhe5uhjdsxulDuI5F685mgVWYsD0JEHI98RX84SzHiDg2k6ivdDLo3RU0AD6RQyR5t5acYjV95mAXkdQcXd/ulQX/jMkqpsedl7Fy/aJHs2S2BA9lcbSEEgRZg2X7LNB1CNggxX5HHEgPuQ0Iw=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R221e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065140142;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=11;SR=0;TI=SMTPD_---0XJ5ecBk_1798641186;
Received: from VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XJ5ecBk_1798641186 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 30 Dec 2026 22:33:44 +0800
From: Guanghui Feng <guanghuifeng@linux.alibaba.com>
To: ankit.soni@amd.com
Cc: guanghuifeng@linux.alibaba.com,
	iommu@lists.linux.dev,
	joro@8bytes.org,
	linux-kernel@vger.kernel.org,
	robin.murphy@arm.com,
	stable@vger.kernel.org,
	suravee.suthikulpanit@amd.com,
	vasant.hegde@amd.com,
	will@kernel.org,
	Ankit Soni <Ankit.Soni@amd.com>
Subject: [PATCH v2] iommu/amd: Flush the full domain ID space in amd_iommu_flush_tlb_all()
Date: Wed, 30 Dec 2026 22:33:02 +0800
Message-ID: <20261230143302.201532-1-guanghuifeng@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <7nijfsiogq5qgyodptea4mfkjfgemehk2l7qafies2t7o74i67@xeyxwnxcqost>
References: <7nijfsiogq5qgyodptea4mfkjfgemehk2l7qafies2t7o74i67@xeyxwnxcqost>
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
are software-assigned 16-bit tags from a global IDA. Commit a3cf6ab35751
("iommu/amd: Flush upto last_bdf only") applied this DeviceID bound to
the DomainID loop in amd_iommu_flush_tlb_all(), and iommufd can allocate
device-less paging domains whose DomainIDs exceed last_bdf.

On IOMMUs without IASup the flush falls back to per-DomainID
invalidation. A kdump kernel reusing the old device table never
disables the IOMMU, so its TLB may hold entries for DomainIDs above
last_bdf that no DTE references (e.g. left by a crash in detach_device()
between clearing the DTE and flushing the domain). Only those IDs are
at risk: the loop still sweeps 0..last_bdf, and INVALIDATE_DEVTAB_ENTRY
does not invalidate translation caches, so orphaned entries survive
until their DomainID is flushed. If the new kernel reuses such an ID
for another domain, device DMA could hit stale translations pointing
to stale physical pages, risking memory corruption or cross-domain
data leakage.

Restore the full ID space scan, as before the offending commit. The
sweep runs only on hardware without IASup, during IOMMU init and
resume; IASup-capable hardware uses a single INVALIDATE_IOMMU_ALL,
and IVRS tables with DEV_ALL entries already set last_bdf to 0xffff.
The DTE and IRT flushes keep the last_bdf bound as they are indexed by
DeviceID. Also fix the stale comment: the function is called during
IOMMU initialization and resume.

Fixes: a3cf6ab35751 ("iommu/amd: Flush upto last_bdf only")
Cc: stable@vger.kernel.org
Reviewed-by: Ankit Soni <Ankit.Soni@amd.com>
Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
---
v1 -> v2: commit message only, no functional/code changes.
- Explain why only DomainIDs above last_bdf are at risk: the bounded
  loop still sweeps 0..last_bdf and INVALIDATE_DEVTAB_ENTRY does not
  invalidate translation caches; also describe the pre-fix risk of
  stale translations on ID reuse (Ankit Soni)
- Reword "once per IOMMU init or resume" to "during IOMMU init and
  resume"; the sweep actually runs twice during init, from
  early_enable_iommus() and amd_iommu_init_pci(), so "once" was
  inaccurate (Ankit Soni)
- Collect Reviewed-by from Ankit Soni
- Tighten the message wording; git patch-id identical to v1

v1: https://lore.kernel.org/all/20261221113708.2727944-1-guanghuifeng@linux.alibaba.com/

 drivers/iommu/amd/iommu.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/iommu/amd/iommu.c b/drivers/iommu/amd/iommu.c
index 82217d28f12b..66d61e703007 100644
--- a/drivers/iommu/amd/iommu.c
+++ b/drivers/iommu/amd/iommu.c
@@ -1530,14 +1530,19 @@ static void amd_iommu_flush_dte_all(struct amd_iommu *iommu)
 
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

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.43.7

