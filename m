Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.26.1.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798583433;
	b=M+m+wvx+ERWtd4o+tywjGisTdsoZifwDOn7jgCWyLpVBWs62YZWlPy0aW0o4FVYlOa14
	 BXwN/Recpce0yzKXiEws15002j71Efb0yZimwTGeqDylXGoiKYar+c4QbgyRYcFkC/oRC
	 gcpQYt7apWopJLM/iYtQoGUJCAIeLDOShZpM3Ni5/yIQes9l55U70wRKD+bZS7BH7Aprd
	 UuwgEc717Oc6oJmZFDwM5xOT2/qrPgBiZ0Jnn3mlVdrPn39Z69fr8OTag62zUNRgiVDjC
	 I2Qejonv/o0bXRtw9mpjJsR8WteMWvNpCCCcUgWoUs26mfV6RXykTIaBNACx0sE11jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798583433;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=IGoVGgae9IqtkydPDIUE9jZcpe/OF/xhvOwWS6Wj7xM=;
	b=Q6xt91VMIPNqmWkc8go17lMjcfEyFl+46xekMrCWI/Jp7Q9v/97Mf/gLYXw7w4YZr1n4
	 GBKlSzGhiPIq4agdI8NiDJ7f3AmjpNZUWLBz62Z6KP/09OT+WZHjcaw7p54sIw+WfTpv5
	 t7197GiUK+WpaPfONwYosm/5VdUdGTSgwm2ghRjf18m3OHR1B4px4SQobO84KCzQDrZUn
	 pusSxZ1NM8oeyuzkOfN3StR3rrkjMkfvgokGLwATaNevJU884pfKPgGByOLRUV5yY+z2/
	 C8B9cLHeDwy/6F1/wjgAeuW03Y9Ftubj0tE8CH6UKUpY48eohwd69jZeclJ/9Szg8/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=cYgHp6NA;
	arc=none smtp.remote-ip=52.26.1.71
Received: from pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.26.1.71])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D200C606A689
	for <iommu@lists.linux.dev>; Tue, 29 Dec 2026 22:30:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D200C606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=cYgHp6NA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1798583432; x=1830119432;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=IGoVGgae9IqtkydPDIUE9jZcpe/OF/xhvOwWS6Wj7xM=;
  b=cYgHp6NAaEtdm0w0AoAeU0yjp/IOBJTBtaEBvk2llydhPNP5XwBLOZl8
   vTgzHq2sG4TOS73DMS4t3X68LzIdNVU5OfAKYRDjNEB8geW0d/yOap8tc
   lRh/LkJSXn7kdV2AEe3n5JHBi9pxiPHQQRDMKPsifVAAyi5Gc0hewDq46
   rHJYVhPlj0O90DxXc638MbXkHjmt2b+oge32oXOhA+sTAQoc+ltVKn2IJ
   J3c0oQ1tbxH5V7zR8e0rxIqcfJNKORC0P3ocg9mvWQoNbQd15JoF5n3N4
   0MLEKPAw68NWbExpFGcP5oL0rqyElz88H/x5zyx+KQeFOturmkveOZ53H
   g==;
X-CSE-ConnectionGUID: ZjCCJg9wTIyfctNKvTcXAQ==
X-CSE-MsgGUID: aNO4P5k6TbaGf+Hwr8MjUg==
X-IronPort-AV: E=Sophos;i="6.29,135,1794873600"; 
   d="scan'208";a="38460839"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 22:30:32 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:14510]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.33.24:2525] with esmtp (Farcaster)
 id f5df8857-9b2f-4ca0-ab36-56084f54ad41; Tue, 29 Dec 2026 22:30:32 +0000 (UTC)
X-Farcaster-Flow-ID: f5df8857-9b2f-4ca0-ab36-56084f54ad41
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Tue, 29 Dec 2026 22:30:32 +0000
Received: from dev-dsk-wanjay-2c-d25651b4.us-west-2.amazon.com (172.19.198.4)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Tue, 29 Dec 2026 22:30:31 +0000
From: Jay Wang <wanjay@amazon.com>
To: <stable@vger.kernel.org>
CC: Jason Gunthorpe <jgg@nvidia.com>, Will Deacon <will@kernel.org>, "Mostafa
 Saleh" <smostafa@google.com>, Pranjal Shrivastava <praan@google.com>,
	"Nicolin Chen" <nicolinc@nvidia.com>, Vijayanand Jitta
	<vijayanand.jitta@oss.qualcomm.com>, Robin Murphy <robin.murphy@arm.com>,
	Joerg Roedel <joro@8bytes.org>, Jean-Philippe Brucker <jpb@kernel.org>,
	<iommu@lists.linux.dev>, <linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>
Subject: [PATCH 6.12.y] iommu/arm-smmu-v3: Handle ARM erratum for CONT under invalidation with SVA
Date: Tue, 29 Dec 2026 22:30:30 +0000
Message-ID: <20261229223030.15535-1-wanjay@amazon.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261107051857-failed-6.12-84c6089a365f@kernel.org>
References: <20261107051857-failed-6.12-84c6089a365f@kernel.org>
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC003.ant.amazon.com (10.13.139.252) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

From: Jason Gunthorpe <jgg@nvidia.com>

[ Upstream commit 84c6089a365ff5547f9ea30cb407dc5fe3124fd3 ]

The erratum (MMU-700: #3777127, S3: #3673557) deals with under
invalidation of a CONT PTE grouping in the SMMU. The recommended work
around is to use a range invalidation that spans the entire CONT. The only
user of CONT in the kernel right now is through SVA sharing a CPU page
table that contains a CONT created by the mm.

Previously it was thought that this errata was dealt with because the
driver always uses range invalidation. However, there is a subtle detail
in the errata that the invalidation range must fully enclose the entire
CONT for it to work.

It seems that two sequential range invalidations, with a split point
falling inside a CONT grouping, will not prevent the errata.

The SMMU's range invalidation generation algorithm does not produce a
single invalidation for a single SVA invalidation request, nor does the mm
carefully align the SVA invalidation ranges to accommodate the splitting
of the invalidation into several ranges.

Thus, when processing a SVA invalidation, the range invalidation splitting
routine can generate a range invalidation that is split in the middle of
the CONT and risk under invalidation from this errata. This condition
could be triggered by a malicious userspace manipulating the TLB gathers
via mmap/mprotect/munmap.

Update the errata list to the include the S3 variation, detect the IOMMUs
that have it, and then have SVA invalidations use a simplified version of
the over invalidation algorithm from the tlbi rework series. This ensures
that a single range invalidation is issued for a single MMU notifier
callback and now the range invalidation is guarenteed to cover any posible
CONT.

Future work to add CONT to iommu_domain page tables should either use this
one-invalidate/one-range invalidation algorithm or disable CONT support in
the iommu_domain.

Cc: stable@vger.kernel.org
Cc: Vijayanand Jitta <vijayanand.jitta@oss.qualcomm.com>
Fixes: 3f1ce8e85ee0 ("iommu/arm-smmu-v3: Share process page tables")
Reviewed-by: Mostafa Saleh <smostafa@google.com>
Reviewed-by: Pranjal Shrivastava <peaan@google.com>
Tested-by: Nicolin Chen <nicolinc@nvidia.com>
Tested-by: Pranjal Shrivastava <praan@google.com>
Signed-off-by: Jason Gunthorpe <jgg@nvidia.com>
Signed-off-by: Will Deacon <will@kernel.org>
[ 6.12: This tree does not have the arm_smmu_invs based invalidation
  (arm_smmu_domain_inv_range(), added in v7.1). SVA invalidation still
  goes through arm_smmu_tlb_inv_range_asid(), which has no other caller,
  so issue the single range command from there, with the same scale and
  num calculation, and fall back to invalidating the whole ASID when the
  scale does not fit. Commit 3b793983834e ("iommu/arm-smmu-v3: Update Arm
  errata") is not here either, so add the MMU S3 product ID and list only
  the two errata this change handles. ]
Signed-off-by: Jay Wang <wanjay@amazon.com>
---
 Documentation/arch/arm64/silicon-errata.rst   |  3 ++
 .../iommu/arm/arm-smmu-v3/arm-smmu-v3-sva.c   |  7 +++
 drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c   | 51 +++++++++++++++++++
 drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.h   |  5 ++
 4 files changed, 66 insertions(+)

diff --git a/Documentation/arch/arm64/silicon-errata.rst b/Documentation/arch/arm64/silicon-errata.rst
index d0007e8b96aa..b8ed316ea007 100644
--- a/Documentation/arch/arm64/silicon-errata.rst
+++ b/Documentation/arch/arm64/silicon-errata.rst
@@ -263,6 +263,9 @@ stable kernels.
 | ARM            | MMU-600         | #1076982,1209401| N/A                         |
 +----------------+-----------------+-----------------+-----------------------------+
 | ARM            | MMU-700         | #2268618,2812531| N/A                         |
+|                |                 | #3777127        |                             |
++----------------+-----------------+-----------------+-----------------------------+
+| ARM            | MMU S3          | #3673557        | N/A                         |
 +----------------+-----------------+-----------------+-----------------------------+
 +----------------+-----------------+-----------------+-----------------------------+
 | ARM            | GIC-700         | #2941627        | ARM64_ERRATUM_2941627       |
diff --git a/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3-sva.c b/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3-sva.c
index 6cb2fbf43037..14d3b8c12191 100644
--- a/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3-sva.c
+++ b/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3-sva.c
@@ -209,6 +209,13 @@ bool arm_smmu_sva_supported(struct arm_smmu_device *smmu)
 	if (vabits_actual == 52)
 		feat_mask |= ARM_SMMU_FEAT_VAX;
 
+	/*
+	 * The workaround for ARM_SMMU_OPT_FULL_CONT_RANGE_INV requires range
+	 * invalidation support.
+	 */
+	if (smmu->options & ARM_SMMU_OPT_FULL_CONT_RANGE_INV)
+		feat_mask |= ARM_SMMU_FEAT_RANGE_INV;
+
 	if ((smmu->features & feat_mask) != feat_mask)
 		return false;
 
diff --git a/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c b/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c
index 5e19fce65e2b..3eef7fcb4074 100644
--- a/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c
+++ b/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c
@@ -2263,6 +2263,38 @@ static void arm_smmu_tlb_inv_range_domain(unsigned long iova, size_t size,
 	arm_smmu_atc_inv_domain(smmu_domain, iova, size);
 }
 
+/*
+ * Generate a range invalidation for ARM_SMMU_OPT_FULL_CONT_RANGE_INV by
+ * ensuring the entire SVA requested range is covered with a single range
+ * invalidation command. The scale is adjusted so that the range invalidation
+ * may extend past the end of the requested range. This ensures that any CONT
+ * the MM is invalidating is covered by a single range invalidation. TTL and
+ * LEAF are always 0 because this is only used by SVA.
+ */
+static bool arm_smmu_tlb_inv_single_range(struct arm_smmu_cmdq_ent *cmd,
+					  unsigned long iova, size_t size,
+					  struct arm_smmu_domain *smmu_domain)
+{
+	/* Get the leaf page size */
+	u8 tgsz_lg2 = __ffs(smmu_domain->domain.pgsize_bitmap);
+	u64 cur_tg = iova >> tgsz_lg2;
+	u64 num_tg = ((iova + size - 1) >> tgsz_lg2) - cur_tg + 1;
+	unsigned int scale = fls64((num_tg - 1) / 32);
+
+	if (scale > 31)
+		return false;
+
+	cmd->tlbi.num = DIV_ROUND_UP_ULL(num_tg, 1ULL << scale) - 1;
+	cmd->tlbi.scale = scale;
+	cmd->tlbi.leaf = false;
+	cmd->tlbi.ttl = 0;
+	/* Convert page size of 12,14,16 (log2) to 1,2,3 */
+	cmd->tlbi.tg = (tgsz_lg2 - 10) / 2;
+	cmd->tlbi.addr = cur_tg << tgsz_lg2;
+	arm_smmu_cmdq_issue_cmd_with_sync(smmu_domain->smmu, cmd);
+	return true;
+}
+
 void arm_smmu_tlb_inv_range_asid(unsigned long iova, size_t size, int asid,
 				 size_t granule, bool leaf,
 				 struct arm_smmu_domain *smmu_domain)
@@ -2275,6 +2307,16 @@ void arm_smmu_tlb_inv_range_asid(unsigned long iova, size_t size, int asid,
 			.leaf	= leaf,
 		},
 	};
+	/* SVA is the only user of this function */
+	bool single_range_inv =
+		smmu_domain->smmu->options & ARM_SMMU_OPT_FULL_CONT_RANGE_INV;
+
+	if (single_range_inv && size > granule) {
+		if (!arm_smmu_tlb_inv_single_range(&cmd, iova, size,
+						   smmu_domain))
+			arm_smmu_tlb_inv_asid(smmu_domain->smmu, asid);
+		return;
+	}
 
 	__arm_smmu_tlb_inv_range(&cmd, iova, size, granule, smmu_domain);
 }
@@ -4137,6 +4179,7 @@ static int arm_smmu_device_reset(struct arm_smmu_device *smmu)
 #define IIDR_IMPLEMENTER_ARM		0x43b
 #define IIDR_PRODUCTID_ARM_MMU_600	0x483
 #define IIDR_PRODUCTID_ARM_MMU_700	0x487
+#define IIDR_PRODUCTID_ARM_MMU_S3	0x498
 
 static void arm_smmu_device_iidr_probe(struct arm_smmu_device *smmu)
 {
@@ -4166,6 +4209,14 @@ static void arm_smmu_device_iidr_probe(struct arm_smmu_device *smmu)
 			smmu->options |= ARM_SMMU_OPT_CMDQ_FORCE_SYNC;
 			/* Arm errata 2268618, 2812531 */
 			smmu->features &= ~ARM_SMMU_FEAT_NESTING;
+			/* Arm errata 3777127 */
+			smmu->options |= ARM_SMMU_OPT_FULL_CONT_RANGE_INV;
+			break;
+		case IIDR_PRODUCTID_ARM_MMU_S3:
+			/* Arm errata 3673557 */
+			if (variant < 1 || (variant == 1 && revision < 1))
+				smmu->options |=
+					ARM_SMMU_OPT_FULL_CONT_RANGE_INV;
 			break;
 		}
 		break;
diff --git a/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.h b/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.h
index 1e9952ca989f..fa64de1d6fdd 100644
--- a/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.h
+++ b/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.h
@@ -733,6 +733,11 @@ struct arm_smmu_device {
 #define ARM_SMMU_OPT_MSIPOLL		(1 << 2)
 #define ARM_SMMU_OPT_CMDQ_FORCE_SYNC	(1 << 3)
 #define ARM_SMMU_OPT_TEGRA241_CMDQV	(1 << 4)
+/*
+ * Range invalidation is mandatory and one range invalidation must fully span an
+ * invalidated CONT
+ */
+#define ARM_SMMU_OPT_FULL_CONT_RANGE_INV (1 << 6)
 	u32				options;
 
 	struct arm_smmu_cmdq		cmdq;

base-commit: 013075f5de70b3c9e3d12bd3fd15e18faad91552
-- 
2.47.3

