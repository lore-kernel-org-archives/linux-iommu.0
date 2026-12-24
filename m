Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798133905;
	b=10CuLFE8LQIFpM+8PWXPKdxx3cOTjwmc6+SVG9mWQEd/RIy8QFsKH7cjTyyWDdstoCbc
	 ig8DD6zSSD9Jeix3sFnuCIOhzE7mAz8aTX1mMv+oAfGibY5ZCwn4L62eNVGCf4WEcM7BE
	 KJpHlBms9eDv9IvvP/O/Qi3w0C9UK6GvIKGOehWyoDdcKMMZZf78ZqsH30zs9rW38t4bE
	 J82+cYoNux7cVYHW4gWBgrKtdPSS+iKD/p0LP4H3xs+SasxhoNqPJGVBH1shGs2Bv8Kbl
	 K+Qi2egY9ywVXi2jwh+hmStHMA5Y55woS2hjb+4Kl8UzpFkDdFoF9MfrSzlFzFKxF/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798133905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=uPpXkESONllPcnhHEMXGsZOSLpUzN5WUt9jYRJk9zXk=;
	b=FCCYLLCDC9hoYfQ3DluHEel9ii7SuqFb6WfoyU34RPlMevXc7hzzcgSbcQ95PWHT/egF
	 D+XjpjN1FwgYkZ7z3spN4k1MLyUtduxpzxllYQ0oAwTuwNX0nLBVULiWgs4ZsM5J7XK7j
	 +VZ2E6Sq1amuEIzCLHEDkVGxzZJFrnCN5t2tau7NR5RCRqutuTAAl4Ox24QhJSQE4X0Sk
	 iEBBgCPXq2E8+ihyUmsHak4aDfZrCy9h0xoJO6zcRAfP1f4prcNf4NU6vzdw+SIp4jGRj
	 lsnD0cSlm9WUDTu/IfP0Bz0HbOD2FxmVX97iuyK0rHywW6hHdCZPRvKheEbBXxdhIfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IUOzcBm+;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFC7A606A321
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 17:38:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFC7A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IUOzcBm+
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1cd844d8719so681949c88.1
        for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 09:38:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798133904; x=1798738704; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uPpXkESONllPcnhHEMXGsZOSLpUzN5WUt9jYRJk9zXk=;
        b=IUOzcBm+KgoKdTIsR4CyKzbJNqHY+iIDUmq8Jdel/jsXSQr1jmhBsvyZBDg5skxLTK
         SlzsXXHUuKXGZEPV5y+Xmkcm4ixDo/GtVitz4wB8+qemXoIe2eYw5nRnLDYox7CiG7ac
         kxoQ3RXWIOFWIKi43KaXH8BS9ZDEaRkefzCTCHgPuV7DGGQj0Dl+9l0dOmgDCfZTK6pC
         liQE/Yf89mQanpu1RfMgXPWwA5ofPVDwdk2y5k6CrdeMq/W5djyltSvgYhqQEiRzs7dh
         rkMj+GJVe7AMRZhi2ETvyFhsQ73Ag1XowtypEB0V2oMTK9l/E0p+saMOZ9YcenodOcdY
         eUsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798133904; x=1798738704;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uPpXkESONllPcnhHEMXGsZOSLpUzN5WUt9jYRJk9zXk=;
        b=Fi97KBvDi07vlXeyM+xgROGwdvot7lk4QpIg3webUu070GBBhjppY0ci7yuin8XxGm
         uOuPkBXrYr8M8U5E+FJgHxjsuIndhnZCLbjAofwsKIZJxwhDLRVkX8KJxxGVJN9vXrJB
         i64yzH1ELtKRDlc28kar4BakVs+O4IwEabgGtuKfRe6n1CC9X6Onoencedh6EIRN0hwM
         fb078Fmq9eHu+jYEIfN7STjYA4IsTZ3RBqkB0JoQk6awaIYfTN3BEOpt21aw4sCJRHO7
         I6FxL+1lYtSRG0gnY4wSj88t8DMVW0NcJje/Lv9YPg2fola8e9lh2cTkywEbpXVpwx7e
         RZ9w==
X-Forwarded-Encrypted: i=1; AL+hErHu/zDILRtT+EZmlZjUmXJCYFSZn2C34YUWx2hqei6Es2T8tZy6YiAmIGPPihmLtA2lFw2rcQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uExfKQn6puN/I3m22aGAgZDf6p9r/EGsgQClAczM8IMTsLrf0fE
	j28ELaAYCM+I3Z14U8ilvkeRmYTIZx7QhDDpcSq0TA4aNemztxiv6wH1
X-Gm-Gg: AZFdTZf0rvqSVwoJ/VwAGGXBbUbfJXUw1C5Mo2Ek8XIQSd0nAlpjlNk6lYjfjEUse3W
	16XriXJIt8ykA8fx3oLIcCD5/mFRsBtljGwyY7r1DUddo/UERcgS1hKA0X2MYPsbu972hRx9GIn
	RJgFXTbQY5S5k9W0lQdY88OmRUjK70uylgc/Tlc8zs9eF5QxJDNiL8i29bxBuOhZ0NZphH2mB65
	u5iGatRF1r5ysYbFEKOe7D90N9kgM8kH45z/rZiRIxS4qxUdmjVZiWdMag60n8TgVjFs0LPFZXx
	90EEnmBrqfCdbZZMbk/1moYfeiUHGgQ7lh333YiFENv8qoGZxnggTsMNiLcu1qbYpHCkwmRVdQb
	lf6ewk9QsOC4Tp2fFRzTt7nQqTahIlv88lPJivyFMszQxK19Jyf2J9JeQ21AchLH6pf0okpX/N6
	O/XpPwvK/Oy6lQ9do7ktIrmAxVvfkpCbFBi8UsnXa3HIumvh90JO/S0KXRNdaT55TBNUEPrThnn
	1LVzWWP9LpHD4Jb3Nueh3wtteWTGy33ks78OGgK/gTxA+3WomG18YEcn9r1iuEfY3cLdQiKA3Eh
	2T6jZRhXSbqrBMXDslfeTDyO7dVU2vpwr7f/VwUstZzwdQESJpnG6ZDvCqFcPKIHmpUbxLtGhVC
	4x2vU/g==
X-Received: by 2002:a05:7022:281:20b0:1c3:4d6e:973f with SMTP id a92af1059eb24-1c9b5ed8760mr8161670c88.10.1798133903947;
        Thu, 24 Dec 2026 09:38:23 -0800 (PST)
Received: from [192.168.0.108] ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm49907083c88.12.2026.12.24.09.38.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 09:38:23 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Thu, 24 Dec 2026 14:37:57 -0300
Subject: [PATCH 2/4] iommu/arm-smmu-qcom: Rename the interconnect voting
 helpers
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
Message-Id: <20261224-sdm630-mmss-smmu-path-v1-2-59eb5f9fc6d7@gmail.com>
References: <20261224-sdm630-mmss-smmu-path-v1-0-59eb5f9fc6d7@gmail.com>
In-Reply-To: <20261224-sdm630-mmss-smmu-path-v1-0-59eb5f9fc6d7@gmail.com>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
 "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, 
 Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>, 
 Martin Botka <martin.botka@somainline.org>, 
 Alexey Minnekhanov <alexeymin@minlexx.ru>, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798133881; l=2526;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=aTBkXfJgTzE+m+j7doluZDwqI1MeIvlcHsO+D9otby0=;
 b=siO0V5PjZBs4jgMHcn9JuZlDNKQEso/TfUpNHL45l0Y3sBb2tHufzfi3590C+cFlh7Nxx4oEK
 bnHq8S6ObnzCL0aGd1CgfUV9vkIqDI3TwEWTL+RP0iM773D7OlZtbpb
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=

The helpers that get an SMMU's interconnect path and vote on it at
runtime resume and suspend do nothing specific to the Adreno SMMUs.
Name them qcom_smmu_icc_*, so another SMMU can use them.

No functional change.

Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
index 2ea0daed70d2..106dfd4032c8 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
@@ -642,7 +642,7 @@ static int qcom_sdm845_smmu500_reset(struct arm_smmu_device *smmu)
 	return ret;
 }
 
-static int qcom_adreno_smmu_icc_init(struct arm_smmu_device *smmu)
+static int qcom_smmu_icc_init(struct arm_smmu_device *smmu)
 {
 	struct qcom_smmu *qsmmu = container_of(smmu, struct qcom_smmu, smmu);
 	int err;
@@ -661,7 +661,7 @@ static int qcom_adreno_smmu_icc_init(struct arm_smmu_device *smmu)
 			     "failed to get interconnect path\n");
 }
 
-static int qcom_adreno_smmu_runtime_resume(struct arm_smmu_device *smmu)
+static int qcom_smmu_icc_runtime_resume(struct arm_smmu_device *smmu)
 {
 	struct qcom_smmu *qsmmu = container_of(smmu, struct qcom_smmu, smmu);
 	int ret;
@@ -671,7 +671,7 @@ static int qcom_adreno_smmu_runtime_resume(struct arm_smmu_device *smmu)
 	return ret;
 }
 
-static int qcom_adreno_smmu_runtime_suspend(struct arm_smmu_device *smmu)
+static int qcom_smmu_icc_runtime_suspend(struct arm_smmu_device *smmu)
 {
 	struct qcom_smmu *qsmmu = container_of(smmu, struct qcom_smmu, smmu);
 	int ret;
@@ -736,8 +736,8 @@ static const struct arm_smmu_impl qcom_adreno_smmu_500_impl = {
 	.alloc_context_bank = qcom_adreno_smmu_alloc_context_bank,
 	.write_sctlr = qcom_adreno_smmu_write_sctlr,
 	.tlb_sync = qcom_smmu_tlb_sync,
-	.runtime_resume = qcom_adreno_smmu_runtime_resume,
-	.runtime_suspend = qcom_adreno_smmu_runtime_suspend,
+	.runtime_resume = qcom_smmu_icc_runtime_resume,
+	.runtime_suspend = qcom_smmu_icc_runtime_suspend,
 	.context_fault_needs_threaded_irq = true,
 };
 
@@ -821,7 +821,7 @@ static const struct qcom_smmu_match_data qcom_smmu_500_impl0_data = {
 	.adreno_impl = &qcom_adreno_smmu_500_impl,
 	.cfg = &qcom_smmu_impl0_cfg,
 	.client_match = qcom_smmu_actlr_client_of_match,
-	.icc_init = qcom_adreno_smmu_icc_init,
+	.icc_init = qcom_smmu_icc_init,
 };
 
 /*

-- 
2.56.1

