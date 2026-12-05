Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=139.150.92.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796480324;
	b=qn8iSv1yXp5+zcqvEqEEeeffwPnQLnlD2RMV7lSW53dnm5EUUMq15K+4ELQINSfPlOnE
	 pqPnXsvaf9EAJW3s9BDHp3O0Af9SlR+Sn604Rp2rVMgtNbkXK3eL5mFnvpgs0G72q5yC9
	 AKOhv0AcYu2Sax+HaZmO2CyK+cPkjesawaRaVYxghN6zwh4pQm6yfisb2Ty+tyCoxrYWZ
	 p7VkHZnQ4x7IzTK7mERLewSRVa8LBH+QVBP0ynQihNkHKqMbZETmnKT1Bd+IsvxWt4d2x
	 6rAqfZLUCOPRbIKK4/9wE9jDAT0qbMUtQv96Yp27bnqPdPbAouCWIp7TdK9IuET+7qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796480324;
	h=DMARC-Filter:Received:Received:Received:X-Authinfo:
	 X-Hiworks-Remote-IP:X-Hiworks-User:X-MailFrom-INFO:Received:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q83Q+D7dSbv9rAkg1dqEbx/uAfyV5OKynVzVlliveEQ=;
	b=GA/XHuy+RRxAurBBPzyl3+sYtvbWhio3Jq8dtYTpH1cEjPSv3QrfcMy7X+6gy5XOS820
	 M8R+qgwjnR+RoNUNOcgN/2AQeR14vrwW2PyF1JIvr7C7tjMP34IsUKiSnmUeweYLcX2FK
	 i2LtRZwpuO1rl4WSeCw2+0AkjkRObZv05dEr2hGiBx60zQ+A4sNRmLtXq5KkXK7sM/er6
	 2flQL4xx24EugK/COECx0rFLKOzSN1YDh9t5bYTLBJqSw/9+hyrYqq1zVo7YXneIO0hmr
	 qBxgeQ9RM1WhgyUkjEAepdFJgRfQ14nykdZKqTL9sOwRuvPfiQf8K/6X/u92PYkyFgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=nirvanahyj.com;
	spf=pass smtp.mailfrom=nirvanahyj.com;
	arc=none smtp.remote-ip=139.150.92.17
Received: from smtp92-17.hiworks.co.kr (smtp92-17.hiworks.co.kr [139.150.92.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AB7C606A322
	for <iommu@lists.linux.dev>; Sat,  5 Dec 2026 14:18:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AB7C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=nirvanahyj.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nirvanahyj.com
Received: from hi-smtp-node1 (unknown [172.18.0.2])
	by smtp92-17.hiworks.co.kr (Postfix) with ESMTPS id 4jhVpS2jfkzmwM9x
	for <iommu@lists.linux.dev>; Sat,  5 Dec 2026 23:18:40 +0900 (KST)
Received: from hi-smtp-node1 (unknown [192.168.71.54])
	by hi-smtp-node1 (Postfix) with ESMTP id 4jhVpS2ZbZzQJWlg
	for <iommu@lists.linux.dev>; Sat,  5 Dec 2026 23:18:40 +0900 (KST)
Received: from hi-total-node4 (amphora-3294b420-308a-4b9e-8a1d-bf25580dae1f.openstack.gabia.io)
 	by hi-smtp-node1 with ESMTP id 7g4ywo3twizvbfmy;
 	Sat, 05 Dec 2026 23:18:40 +0900 (KST)
X-Authinfo: HIWORKS SMTP authenticated <nirvanah@nirvanahyj.com|114.203.237.180|nirvanah@nirvanahyj.com|261205231840_1303243169>
X-Hiworks-Remote-IP: 114.203.237.180
X-Hiworks-User: (SASL_USER) nirvanah@nirvanahyj.com
X-MailFrom-INFO: <country_code:KR|rbl_level:0>
Received: from localhost.localdomain (unknown [114.203.237.180])
	(Authenticated sender: nirvanah@nirvanahyj.com)
	by hi-total-node4 (Postfix) with ESMTPSA id 4jhVpR1t99zSq5kC;
	Sat,  5 Dec 2026 23:18:39 +0900 (KST)
From: Young-Jun Hong <nirvanah@nirvanahyj.com>
To: "Joerg Roedel (AMD)" <joro@8bytes.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Will Deacon <will@kernel.org>
Cc: Shigeaki Asai <y-asai.0816@docomonet.jp>,
	linux-arm-kernel@lists.infradead.org,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] iommu/io-pgtable-arm: Use inner-shareable PTEs for non-coherent Mali
Date: Sat,  5 Dec 2026 23:18:35 +0900
Message-ID: <20261205141838.2492928-1-nirvanah@nirvanahyj.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261106054210.2893230-2-nirvanah@nirvanahyj.com>
References: <20261106054210.2893230-2-nirvanah@nirvanahyj.com>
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

ARM Mali systems originally used inner-shareable PTEs when the
ARM_MALI_LPAE format was introduced.

Commit 7618e4790982 ("iommu/io-pgtable-arm: Improve attribute handling")
changed non-cached mappings from inner-shareable to outer-shareable.
Because panfrost did not request IOMMU_CACHE, this changed
non-coherent Mali systems as well.

Commit 728da60da7c1 ("iommu/io-pgtable-arm: Support coherency for Mali
LPAE") later made Mali mappings outer-shareable regardless of
IOMMU_CACHE and documented Mali-specific shareability semantics.

On Exynos5422 with Mali-T628 (COHERENCY_NONE), outer-shareable PTEs
cause reproducible system hangs under GPU memory pressure. In testing
on a 6.12.55-based kernel, systems using outer-shareable PTEs failed
in 22 out of 22 runs, while inner-shareable PTEs completed 3 out of 3
runs under the same workload. This patch has been applied to v7.4-rc5
and passes checkpatch and a W=1 build without warnings.

The vendor kbase driver (r16p0) used on this SoC allocates
outer-shareable memory only on CPU-coherent configurations.

Restore inner-shareable PTEs only for ARM_MALI_LPAE configurations
that do not use coherent page-table walks. Configurations with
coherent_walk enabled remain unchanged.

The code and this changelog were generated with Claude Code (Anthropic),
a coding assistant; I designed the experiments, reviewed the generated
changes, and verified the results on hardware.

Fixes: 7618e4790982 ("iommu/io-pgtable-arm: Improve attribute handling")
Tested-by: Shigeaki Asai <y-asai.0816@docomonet.jp>
Signed-off-by: Young-Jun Hong <nirvanah@nirvanahyj.com>
---
v2:
  - dropped the claim about atomics, which was not supported by later
    measurements
  - reworded the rationale around the documented Mali shareability model
  - limited the justification to measured behaviour and vendor practice
  - dropped Cc: stable
  - updated the coding-assistants disclosure


v1: https://lore.kernel.org/r/20261106054210.2893230-2-nirvanah@nirvanahyj.com/

 drivers/iommu/io-pgtable-arm.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/iommu/io-pgtable-arm.c b/drivers/iommu/io-pgtable-arm.c
index 476c0e25631a..5fd2c3080b22 100644
--- a/drivers/iommu/io-pgtable-arm.c
+++ b/drivers/iommu/io-pgtable-arm.c
@@ -565,6 +565,12 @@ static arm_lpae_iopte arm_lpae_prot_to_pte(struct arm_lpae_io_pgtable *data,
 	 */
 	if (prot & IOMMU_CACHE && data->iop.fmt != ARM_MALI_LPAE)
 		pte |= ARM_LPAE_PTE_SH_IS;
+	else if (data->iop.fmt == ARM_MALI_LPAE && !data->iop.cfg.coherent_walk)
+		/*
+		 * Non-coherent Mali systems use inner-shareable PTEs.
+		 * Outer-shareable PTEs hang Exynos5422 under GPU load.
+		 */
+		pte |= ARM_LPAE_PTE_SH_IS;
 	else
 		pte |= ARM_LPAE_PTE_SH_OS;
 
-- 
2.47.3

