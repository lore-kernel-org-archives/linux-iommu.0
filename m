Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798858524;
	b=Bt9pYydHSBqgWP529mL6+rm7WGxq65/NV/NYbTSksMHAPEgMDp6DaGa1/Pf6v/L9USJi
	 TXpKydMENcy3RGPT7VpoeuqpL+wBDFF6iB5h3Jzrj9Tc2K9MtS6HRt/300RQHQroeLXb6
	 CIdHqA66kWOQ/RmBECbtq70Wbqqv6yPrXZDxtd8Am0T66Qgt6Y3D0wyKQcviR8/AEMitU
	 ObtUmumQDjz95yGKfnauXsG4+MadoTf4ro6st8ZPz9kyLGqe0RYhHWEYg/s7Aqna5V34Q
	 BrmLritatjwAs11ZjzIfGDY99egieuElnXVdF+jbj/Ccd/QITQXaZFIiqk42dP3mTqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798858524;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Zu9GKdE1zf8W1+DOYFGkHYJN9kmglgJlKQcIggRFEbQ=;
	b=mFRIiKIfw+L3diRAeGRSpMeesEsr3sq53AuNtFfL+2pfDlxY+s2D1kFc7dbVwTeFZ2qw
	 yyeD2K4t0g6D5EYnBD73JFIRsumb7hKCAP7GHv2QLPObhBsYUgnwvcwfMgenv0DOqUyNi
	 B+i1/qNxkqOg2oUuW/K8FA0/7Mb3DEttJIHReO5So8MK2W+2WilhLqBC21DvO8+5WAnYd
	 ZoAN4xSDSSMymmGGU4s5Rb/dagcce8k1QHPyYGeNsPkrRaunYpAuiN4TudLe1tlNLHCIR
	 qjup4xOuULVEj7b2AwgEnL1LZxdrLHgW9/u8sXpaLk8Op4+fCiEckiZEGJKBPAoQ7jQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RZvy2zmG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB2B5606A31F;
	Sat,  2 Jan 2027 02:55:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RZvy2zmG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798858524;
	b=u4FD1y+QiF/nPghmoeYvxKkcmVvvGmhg4CFqMDaBp/IWo5IpmuRDf6XPyConDdolFkNV
	 yDvOp9ortVS0T33EBWn2uMymeR6JWHXkwQ4ZwSR58ZKKaLXdx20rJXKBbjhEl4Q7MJcpj
	 wRKfAuOTTFmRWnqMejuT6ocNRj+FgiEGV6ONTXuUqAHHO6VvApIrAkGpNcO52zPnQpXYx
	 ow190uGxlWk36b7EQh2zvkljmuXMnZw0jFkHmYXsu9XdJbrLmUg+M4EbE1gt7lpbfbj8e
	 W1SGh/bTZv6CoDPDO+gprxxbgGLphu6iwarDqY85Cqwy2UEau7GmLRFesLqqQZARaPg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798858524;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Zu9GKdE1zf8W1+DOYFGkHYJN9kmglgJlKQcIggRFEbQ=;
	b=1VU9QxM7NY2T2iHA55/o5r/mgCiwcw5kF5gSz+0XhY6+Ewcg4EA+Sk9e2forbdZp9O4d
	 jSLjUrXuXUI1cYZ/xU7HHZG+mH8w6OEPA36pRKoq3SelVbKere+ZNVEpNUYM4Issi4QQd
	 FJTFWhwN8eB58OF9MVV4n9HrDc+n1AFSeAOidFCxe+mQENRHaxwlOpo847i225HrrGEYs
	 4mzcdjXdHhn/nl/84HrGjj1HhVtvxI5BrtaYSz1B/Xs3TNePwUSGXPWykEdwl/WHGiD95
	 rBEHkyeu0+qLkpP7td7xbUQqGD3D/1Xiatk6fKUCneKZqvSPIjS15hMuxIXn8RuHmSQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F18891F000C4;
	Sat,  2 Jan 2027 02:55:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798858524;
	bh=Zu9GKdE1zf8W1+DOYFGkHYJN9kmglgJlKQcIggRFEbQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=RZvy2zmGO6cj5aiTrTRbKmoUKW2fbvSGNhytXZgRr6St1I9xWxxb4p2Oj2A8pT7Ze
	 HOW4cIHzj/GDdW0CWpykz7nluO6ICRwQdL+b6jE88v1Ihk845VfOA0i4ltmAOCeu6l
	 vIyyscQYF1+OQoFXM17y/+zke9katR2pHUsFw3/gNXxjKMBJONEcP0lqYNx1lkpet8
	 UW3alKA8dXKwZDWHKtdku15pehMmoKM+/az2IZqYKSuoxFeBJDRErz5vhqtrqgbRvm
	 o7XZ9+2vTzvhtV22yb8Jx6JZfW3cF1aX/5Kt1IQXhn+fTrJvbL9ovKUQYK0B0FRfwV
	 ZlL0Zzz8348XA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4DBF8593DB;
	Sat,  2 Jan 2027 02:55:23 +0000 (UTC)
From: Edward Jessen via B4 Relay <devnull+edwardjessen.gmail.com@kernel.org>
Date: Fri, 01 Jan 2027 20:55:23 -0600
Subject: [PATCH] iommu/arm-smmu-qcom: Fix A2NOC SMMU context bank count on
 SDM630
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
Message-Id: <20270101-sdm630-a2noc-smmu-cb-v1-1-ef7b412e1618@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBCF4avIrB1IomjxKsVFHMd2CokloyKId
 ze2y4/H+w9QTsIKXXFA4k1U5phhywLo7eOLUcZscMa1xhqLOoamMuhdnAk1hBVpQKa8uto/pqa
 FfP0mnmT/ZZ/937oOH6blbsF5XmXOfCV4AAAA
X-Change-ID: 20270101-sdm630-a2noc-smmu-cb-ec27024a8f67
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, Bjorn Andersson <andersson@kernel.org>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, 
 Edward Jessen <edwardjessen@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798858523; l=2566;
 i=edwardjessen@gmail.com; h=from:subject:message-id;
 bh=BqWeCQ6EYzL2xn284OVBYJRki6Oq+uk0F3l90pw5LEU=;
 b=9PEjiT6/NQR1kr8/gV6xRsxfq1gZ0emnz+npjUoU74LVaADKUMHVgEc3YeDnpphLAjrWKKxSE
 7ZRACiqb5huDTqghx+jEZZSyHk1sKfuNbn5Xh9KTvHv+QvU2andnpgC
X-Developer-Key: i=edwardjessen@gmail.com; a=ed25519;
 pk=i/CaLjB/3M5LmIrYjEEcl4NadtmQXb5CS2fgn8A5PkQ=
X-Endpoint-Received: by B4 Relay for edwardjessen@gmail.com/default with
 auth_id=2081
X-Original-From: Edward Jessen <edwardjessen@gmail.com>
Reply-To: edwardjessen@gmail.com
Content-Transfer-Encoding: 7bit

From: Edward Jessen <edwardjessen@gmail.com>

On actual Qualcomm SDM630 silicon (tested on Motorola Moto X4 / payton),
the A2NOC SMMU (16c0000.iommu, compatible "qcom,sdm630-smmu-v2") reports
11 context banks in IDR1.NUMCB rather than the 21 context banks reported
on SDM660 / SDM636.

Inspection of the QHEE hypervisor (hyp.mbn) Stage-2 MMIO page tables on
SDM630 confirms that, just like SDM660, only the first 7 context banks
(CB 0..6, 0x016e0000..0x016e6fff) are mapped to HLOS, while CB 7..10
(0x016e7000..0x016eafff) are unmapped/protected.

Because qcom_smmu_cfg_probe() previously only checked for
num_context_banks == 21, SDM630 fell through unclamped and selected
bypass_cbndx = 10 (11 - 1) for the S2CR bypass quirk, causing an
immediate CPU hard-lockup on the first write to CB 10's SCTLR register
during arm_smmu_init.

Clamp num_context_banks to 7 when num_context_banks == 11 as well,
allowing all four SDM630 SMMUs (A2NOC, KGSL/Adreno 508, LPASS, and MMSS)
to probe cleanly.

Fixes: 19eb465c969f ("iommu/arm-smmu-qcom: apply num_context_bank fixes for SDM630 / SDM660")
Signed-off-by: Edward Jessen <edwardjessen@gmail.com>
---
Tested on Motorola Moto X4 (XT1900-1, SDM630): all four SDM630 SMMUs
(A2NOC, KGSL, LPASS, MMSS) probe cleanly without hard-locking on
bypass_cbndx = 10.

Tool-Generated Content Disclosure: Patch analysis and commit message
drafted with assistance from Google Antigravity and reviewed,
hardware-tested, and signed off by Edward Jessen.
---
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
index 795e8ec7e8fa..714c28e470a1 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
@@ -464,7 +464,8 @@ static int qcom_smmu_cfg_probe(struct arm_smmu_device *smmu)
 	    smmu->num_context_banks == 13) {
 		smmu->num_context_banks = 12;
 	} else if (of_device_is_compatible(smmu->dev->of_node, "qcom,sdm630-smmu-v2")) {
-		if (smmu->num_context_banks == 21) /* SDM630 / SDM660 A2NOC SMMU */
+		if (smmu->num_context_banks == 21 ||
+		    smmu->num_context_banks == 11) /* SDM630 / SDM660 A2NOC SMMU */
 			smmu->num_context_banks = 7;
 		else if (smmu->num_context_banks == 14) /* SDM630 / SDM660 LPASS SMMU */
 			smmu->num_context_banks = 13;

---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20270101-sdm630-a2noc-smmu-cb-ec27024a8f67

Best regards,
--  
Edward Jessen <edwardjessen@gmail.com>


