Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.61.224.105
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798143303;
	b=As5hJCtu4jEBOvDKXTsvd86FdwzY+ITiJ/RF+iyT0hxSTrTpdeAqWfBFSPHY1SVNsKBY
	 V5pFRW3W9RgC8+BEM35BDQhqS6K93+t3icg6rn5SG5G7/D6gGAE4o99SCkGlpAYanProd
	 wq/iCGDjQHtIHRppAayuNvEqo2rguMb1NLXiHfvjjBe15bdRWADI3bMafJHx1Ie5mNFC6
	 eTkDYdMHVlQv/ynRl6ynR6KyEgxDBJFE32TV5mUIu184xbAovtLeA78EDStEZH/DEwGTJ
	 kE0N/dSwpxLfmBOdfKNXmjVc/XYlevrLoSHeHbRNWK0/k4AQvJ1QBVSLGRqGaM+6+yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798143303;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=bRfyjdCroVqux54TeK25DHltPI6GAeGY/8PgW8JAwM8=;
	b=EsmIOWFR7Cde1RAOOFuFlIVOnEl+FJijbapQlr68N8L2HD4tADL0vNjB1ZisdtS13KVb
	 DOiNXEvymmMvmNDEVD0hfgqwwLDp5p6oNGrrELiyACsEFQPzs1/cTq2YBAWseK8AVnZ8r
	 85nUCfn0YWXz1apSZAxoY2ICiFuNjxR5A+IlXIk4yD/3pz3Gf9SHK0aZkIHj+th8IAE4u
	 ieQP3sJlfo5F/pJdMT9UIZFiQM7U5G2Ni/PlCTMRa2C2CfqSLIQPc04hza+1NDj0bRZ0Y
	 wkiXCECnmeVpfT86vg+2vgCyztuDRjMDDqdodfe3i/EjqHh1tiOjr9DH2AeEBn0WMbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cachyos.org;
	spf=pass smtp.mailfrom=cachyos.org;
	dkim=pass header.d=cachyos.org header.i=@cachyos.org header.a=rsa-sha256 header.s=dkim header.b="Nx/wz3/J";
	arc=none smtp.remote-ip=202.61.224.105
Received: from mail.ptr1337.dev (mail.ptr1337.dev [202.61.224.105])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDA4E606A680
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 20:15:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDA4E606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cachyos.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cachyos.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cachyos.org header.i=@cachyos.org header.a=rsa-sha256 header.s=dkim header.b=Nx/wz3/J
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 814742825D6;
	Thu, 24 Dec 2026 21:14:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cachyos.org; s=dkim;
	t=1798143294; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=bRfyjdCroVqux54TeK25DHltPI6GAeGY/8PgW8JAwM8=;
	b=Nx/wz3/JrmMEpvHOBQXJRsdWjoeono45LCGQJuNkfuAzd/awgoUJxOjW422KEgMmcpyblw
	qqUnBlgG7FZ6HhFZXBxcjBOB9/kuF0zSjqmTUVWPh6h0uymNeL34l1D3B64rO8gQJeO0wp
	y9sDJNDwrwLFIB0drOqdazGpp1UIWEBpLZt9OByqsrt0+bBcDw3bQqthArYwVxGihh0yEU
	ZuKlWexpasTPXI8RLsrsg27Drc66sw2Zecp7RYRxObF/GE7nnP1rCKEvU0g6zMy2ar0UR8
	H+I6bsDYLnglEBS8RG1IKtmcYHmWV4tNlbyGtq+bG+2935It9vegUz2bgynjUw==
From: Peter Jung <ptr1337@cachyos.org>
To: iommu@lists.linux.dev,
	Joerg Roedel <joro@8bytes.org>
Cc: Vasant Hegde <vasant.hegde@amd.com>,
	Mario Limonciello <superm1@kernel.org>,
	Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>
Subject: [PATCH] iommu/amd: Mark v2 page tables incoherent on Renoir
Date: Thu, 24 Dec 2026 21:14:15 +0100
Message-ID: <20261224201435.426939-1-ptr1337@cachyos.org>
X-Mailer: git-send-email 2.98.0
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
X-Last-TLS-Session-Version: TLSv1.3

Since commit bf5bdfd1f8d4 ("iommu/amd: Force identity mode for selected
GPUs only"), discrete Radeon GPUs behind an ATI PCIe switch can use
v2 page tables for DMA instead of an identity domain.

On two Ryzen 5 4500 systems (Renoir, family 17h, model 60h) running
CachyOS 7.4, amdgpu fails to initialize a Radeon RX 6600 or RX 6600 XT.
AMD-Vi reports IO_PAGE_FAULT events with GN set and PASID 0 before
PSP firmware loading or VCN initialization fails, leaving the display
blank.

Commit 10bcc637f7a6 ("iommu/amd: Mark v2 page tables incoherent on
Cezanne") fixed similar failures on Cezanne by flushing page table
updates from the CPU cache before the IOMMU walks the tables.

Extend that workaround to Renoir. With this change, the RX 6600
reporter confirmed that both displays work and the GPU faults are
gone without using iommu=pt.

OpenAI Codex helped analyze the fault logs, draft the changelog and
verify the patch with a Clang build of iommu.o.

Fixes: bf5bdfd1f8d4 ("iommu/amd: Force identity mode for selected GPUs only")
Link: https://github.com/CachyOS/linux-cachyos/issues/1262
Link: https://github.com/CachyOS/linux-cachyos/issues/1262#issuecomment-8040104191
Cc: stable@vger.kernel.org
Signed-off-by: Peter Jung <ptr1337@cachyos.org>
---
 drivers/iommu/amd/iommu.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/iommu/amd/iommu.c b/drivers/iommu/amd/iommu.c
index 82217d28f12b..8a96bc08ae00 100644
--- a/drivers/iommu/amd/iommu.c
+++ b/drivers/iommu/amd/iommu.c
@@ -2831,12 +2831,13 @@ static const struct iommu_domain_ops amdv2_ops = {
 };
 
 /*
- * Force a clflush on Cezanne (family 19h, model 50h) when the v2
- * page-table is enabled.
+ * Force a clflush on Renoir (family 17h, model 60h) and Cezanne (family
+ * 19h, model 50h) when the v2 page-table is enabled.
  */
 static bool amd_iommu_force_incoherent(void)
 {
-	return boot_cpu_data.x86 == 0x19 && boot_cpu_data.x86_model == 0x50;
+	return (boot_cpu_data.x86 == 0x17 && boot_cpu_data.x86_model == 0x60) ||
+	       (boot_cpu_data.x86 == 0x19 && boot_cpu_data.x86_model == 0x50);
 }
 
 static struct iommu_domain *amd_iommu_domain_alloc_paging_v2(struct device *dev,

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.98.0

