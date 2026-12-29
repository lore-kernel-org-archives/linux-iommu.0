Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798576495;
	b=jQXQkqZHdgvVstOzrBx6v5ZvKMTxAlzmaOH9znJjv9pURUmsHpy1Nmx1s5N2C7zX3sBE
	 5vJ8rREFptwfWMGILMsy+MDwt3ieqnnPHIr375voPMcU6UFyyb7oftSQhJ0Phl6rpjWcp
	 GweXFBu8bF0R89AmEXyweP8eqiGp3igSdEjxBhqhaTt/ZuXlJCOdNHKZLoqb3OHVlO8o5
	 vgog7gMVp3MAT59WzleMJqiL+8FSOh0bqxq7s8/T2kdplufNLJcI4fO+/pB5YwAj4EFGJ
	 yNz4JfNHcoUN9/xi9xMmrPPj5DDB3mKlvwI6gTJfs25J9ltibPDHX/KimUCU6c3/bhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798576495;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=bt/H2oLw2qcecSf01vqzH3LjdvQjykn4aUHNxCTXzgo=;
	b=gY4bDUm1PicMAPxdY263ybvVCYWnD+G1qQvh9iI6oKFrR9ipMRAhWBoFh74hmG8aYRM9
	 TI6GeKxaWiZWmT50CuJpI7gJYW54Cdv3Cj5u1DBEeKzmyxkpZl4DSSJauVqHe2T45cucS
	 J5qW7rVkD/AEsMwT+g+r+yydvyDf1D7ZnhXu6DX/fexmlIip07BkiP+u6uuPRJXLxIwe+
	 uYBwH1FqqelbJ1mKxoDxrvD+8ecN3lyeB4Nu02RE+A3rKqLsiBlXp1IQRDTvWw+QzyTtz
	 fvCbF4e5894v87dRcRRdzNQdGgNdv3fKWd8kS+i+pRkNnRZDvvDhWFt6utWH52+pEzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b="z65SdTS/";
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=cdmzqi+E;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 021A9606A335
	for <iommu@lists.linux.dev>; Tue, 29 Dec 2026 20:34:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 021A9606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=z65SdTS/;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=cdmzqi+E
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1798576473; bh=bt/H2oLw2qcecSf01vqzH3L
	jdvQjykn4aUHNxCTXzgo=; b=z65SdTS/fp7plSvcyhRJactGDSq/qzhpLMfxrMeE7LXfNRD7gh
	QKyV935X0ocU2tis2CAv9UImptXYPjI1v9Bg==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1798576473; bh=bt/H2oLw2qcecSf01vqzH3L
	jdvQjykn4aUHNxCTXzgo=; b=cdmzqi+EZBmIgPSWB+XomsX+MFxV3f0xmtnnQcH/5+8Tbi/QFQ
	oBgyUCAAAndqoJp4psNqsPUaeO8aJFJo9G0xfIt7kKzcyIT1vdqOxgYXiol+BK+F46mqnSfSREP
	YmmixyW8/b9slNCauEgKUpdgBIluu6avuuAndII2ItedhpaDeeMh80EsXQW1miIBHjBFC10SamE
	rfsrK0VWaLCbCZTbQVdnd+LWsNTGtrhAgwcS1OgGw1nFcyETAlCHznA3RUhihNWIXPms6gWuV3v
	OR4hTfWEwCC8ppTJJ9atAc3jcHOoffERdVfRsUm22/+dm91PiImelCtCHrTtiBAYZpg==;
Message-Instance: m=1; h=sha256:L7aRmohkS++4o12k3cvn1+nosHEmvs5i0voTEH3d
	WI8=:k+RvOKheUY0jrztJp/UtGizeslFn+7fP7CFo8K2RDsc=;
DKIM2-Signature: i=1; m=1; t=1798576473; d=mainlining.org; mf=PHNldG90YXVA
	bWFpbmxpbmluZy5vcmc+; rt=PGpvcm9AOGJ5dGVzLm9yZz4=,PHJvYmluLm11cnBoeUBhcm0u
	Y29tPg==,PHdpbGxAa2VybmVsLm9yZz4=,PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFk
	ZWFkLm9yZz4=,PGlvbW11QGxpc3RzLmxpbnV4LmRldj4=,PHNldG90YXVAbWFpbmxpbmluZy5v
	cmc+,PHJvYmluLmNsYXJrQG9zcy5xdWFsY29tbS5jb20+,PGpyb2VkZWxAc3VzZS5kZT4=,PGxp
	bnV4LWFybS1tc21Admdlci5rZXJuZWwub3JnPg==; s=v2-ed25519-20261206:
	ed25519-sha256:x/uxIY1/qrs3hok4efysYm0zLBVl448eHcp3GdrawjvXBmmq6zVdLKm3SgIv
	iiHTg8Fga2YhI/gggr+lmPsnBA==|v2-mldsa44-20261206:mldsa44:1Ni55AK+gIH06tqM
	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|v2-rsa-20261206:rsa-sha256:
	P/33PKNXRiTxSUap1pZ9NBuspV7nQ6jmQ9AsAUAAdp7ed83fZQCO8su+drcADD2R8dQXlLGz
	FmY4+3GvUpJZx+bn9ualBBV0frbmQkhtEBvMJg1rqcDyzf20EfabXqYh0x/jjPInXiDOKfg/
	lLYy0VzxRNZCYAvn5Nktk6BDLQiJEc3JZSAPJ5/YHAag3sRUQIDFRChn6UK6VtbFRyf51Rnd
	RrlRe1EQqjSya7/ioO0G43Ib4cVutxkPLURcMsHJ6uGVLeHLFNa54F9qaC9VkedHSP2Y48pb
	/ao/GJtMRIGwoBcTV6Op80n13C4bWJldrNexUJnv9RpVfoWuoPK48g==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Tue, 29 Dec 2026 23:34:30 +0300
Subject: [PATCH v3 1/2] iommu/arm-smmu: do not clobber group with ungrouped
 SID
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-qcom-iommu-dma-for-ipa2-v3-1-69a0a96a7818@mainlining.org>
References: <20261229-qcom-iommu-dma-for-ipa2-v3-0-69a0a96a7818@mainlining.org>
In-Reply-To: <20261229-qcom-iommu-dma-for-ipa2-v3-0-69a0a96a7818@mainlining.org>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
 "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Joerg Roedel <jroedel@suse.de>
Cc: Nickolay Goppen <setotau@mainlining.org>, 
 linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev, 
 linux-arm-msm@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798576472; l=2039;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=k+RvOKheUY0jrztJp/UtGizeslFn+7fP7CFo8K2RDsc=;
 b=F8r7aZEum7T4DYrlhGJRDb8O/OnBFTuR/vq+4t56A/gV28RXWiqb9OtLBSdrPBLBjUwCrhJ/F
 7z93KHw80xFCZoK1OnYYxw4Zqw80qlIIUkEZE6srApCL4toc/90wC/t
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=

arm_smmu_device_group() overwrote a found group with NULL from an
ungrouped stream ID, so a device with one grouped and one ungrouped
SID got a second group and reprogammed the shared context bank.

Only assign group when the stream entry has one.

Fixes: 588888a7399db352d2b1a41c9d5b3bf0fd482390 ("iommu/arm-smmu: Intelligent SMR allocation")
Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
 drivers/iommu/arm/arm-smmu/arm-smmu.c | 30 +++++++++++++++++++-----------
 1 file changed, 19 insertions(+), 11 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu.c b/drivers/iommu/arm/arm-smmu/arm-smmu.c
index d233781dfa22..6c690a0853c8 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu.c
@@ -1544,22 +1544,30 @@ static struct iommu_group *arm_smmu_device_group(struct device *dev)
 			return ERR_PTR(-EINVAL);
 		}
 
-		group = smmu->s2crs[idx].group;
+		/*
+		 * Do not clobber a found group with NULL from an ungrouped
+		 * stream ID: a device with one grouped and one ungrouped SID
+		 * would otherwise lose its group and get a second one,
+		 * reprogramming the shared context bank.
+		 */
+		if (smmu->s2crs[idx].group)
+			group = smmu->s2crs[idx].group;
 	}
 
 	if (group) {
-		mutex_unlock(&smmu->stream_map_mutex);
-		return iommu_group_ref_get(group);
+		group = iommu_group_ref_get(group);
+	} else {
+		if (dev_is_pci(dev))
+			group = pci_device_group(dev);
+		else if (dev_is_fsl_mc(dev))
+			group = fsl_mc_device_group(dev);
+		else
+			group = generic_device_group(dev);
 	}
 
-	if (dev_is_pci(dev))
-		group = pci_device_group(dev);
-	else if (dev_is_fsl_mc(dev))
-		group = fsl_mc_device_group(dev);
-	else
-		group = generic_device_group(dev);
-
-	/* Remember group for faster lookups */
+	/* Remember group for faster lookups, including previously
+	 * ungrouped stream IDs.
+	 */
 	if (!IS_ERR(group))
 		for_each_cfg_sme(cfg, fwspec, i, idx)
 			smmu->s2crs[idx].group = group;

-- 
2.98.0

