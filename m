Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798144315;
	b=fnEsTrnhq9neJUSmlS+HQiywW3W9i07k7QWBK9xdew4jzyhYH0yiSYHOMnHnzLVgzUgr
	 u2Te5hfOjz9kj7Ix6Y9QZoTZb9gxwdFyUCK6Je/yyUFE7VQ4/jEgpAwf5bdZSPCVmKefp
	 jDGuF+rT4eDh/BSLnWyipqxAIXInKZMBFXQzt7b/LyLR2ZNYV3LqJW0n3LtmksJIwDXuj
	 BLY4qNFt06l4fkZg1POhgrlRIyTZAeNJEqUe3MTv4qSaiY2mkvnBCyOQGwY/AfFNriAI/
	 OleGettDNuHZV7bxWM4pOJOkFfxIDIiGtXEgs9lW5vtZ3jxzQz+u/mS6RiCR4SLut8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798144315;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=kkLV1iVtx66/Xf4V8YMzgwRtt0w3C/NVnYXrj/hDwFw=;
	b=xsjq3/ELS5bVkUBpbzmMAa8dyTq8X8fm1WdcQxkXJq2y0QG2vCqSKk5GipSPgR9BnwbW
	 rhQvj61RQhcCWKZSZo3QAZ6LYfqvy+bYQPPmwrQ/GFvp6oNYrNiGV8RxmXyK9wXPOycP2
	 qQ9ZGVnjSazk8UkP9sBwoggaELLItNqtasm4r70mjPbQkXcrIaqJLkXAM+JB37mjOy/dw
	 HkInEzsB+0fRzSBA1T1q67bx2D/omCvpVI+797rprimX4EYhWT0oyilcybVJ52SarM0pG
	 GdWK9v6cnGjT6NTfSNCtVWEM+ZxzAnoON386K7sdmPREGqMzPiVaQvTBLvdN1Qtrpgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OTXGK+cQ;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F314606A336
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 20:31:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F314606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OTXGK+cQ
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce1b6a65227so1400238a12.1
        for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 12:31:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798144314; x=1798749114; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kkLV1iVtx66/Xf4V8YMzgwRtt0w3C/NVnYXrj/hDwFw=;
        b=OTXGK+cQVV6pnqTiNAPgRla+PuhmqhKWPfyilyqFN0WgEIJ1n1wsjKBs8gz467Il3M
         Gw9PFQyBvZjd/EVoR8MGt/lIEUAKgnuBbDZkmJfZbyVUpSv4t/ecSo17lcKLl8ocAIjo
         9cl0V5c1c3O2MeoQvAZ1OI7kZVzAeAxuMv80z0mrCyj4wjm098xnb4v3vhpIm8mI8zFG
         WcNi6HsJ3C+/wbMLk3DfyUJD/e+UhUY/fxcjPJn4bPPoOAE9LKCUEPMTLbIvBBmG8LID
         TPwvIPk7JnOrzG8da+1dr3y7j+xGIpy25TbCysrlIX4rcGjmS3zCJ2sCC70QZ7nQuBOl
         Y4VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798144314; x=1798749114;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kkLV1iVtx66/Xf4V8YMzgwRtt0w3C/NVnYXrj/hDwFw=;
        b=jn6Aa5xRB5A6/7ajfFxZAulu9RnEKCEyBVsOxP7A0zvppRuylifUfJK8aSTCEpWKuT
         3AEjVukYw1hwoiWI1Cj7MAsylXY8JE6r+0SbvuxDvjBzV6ciNx/Lksf6freAcgbtpgkD
         E0IGsSdpgh3fx1URkldsktQgn/ZK/60eWfL9iNzB/bYMCsmM649aHDBgzzJ1IAGE885T
         g2q04jLRvwWVFVwa8QFcQYq62YsZ51lTdqm7Tglyqq5PilpOEzCejUxKeH416yJ3/QVv
         PN50W8jYOVaVHjmN8CtnbvQLoVONAjHamA2oYyr3qrautTwK3Z8btpn0RhroaXsdrKWz
         fB7g==
X-Forwarded-Encrypted: i=1; AL+hErFnFtof9W8Wgdomt2rPKDX4fPV2jcm2wjWYGN7vOaat1zQIf8+sGspE0ZaWqH8aSGxTp5Kg0g==@lists.linux.dev
X-Gm-Message-State: AB4q+uF6l8e73E4fnVJIr8HkOk01T1zGkh14FsfDRV49tP+TQSHj98bj
	LRv9LinP2oV0Lz+8KPCPo8qe66tkBJCEsTAb1xJ3Ap+3e2mh+uIxnVdg
X-Gm-Gg: AZFdTZdZzUK50D/YpxjttlyL8ufuZXph3WKsOCu89BVTBTxRqXfrnhGlSzoKtsr5g8u
	xuk6VZ2/guJ23nklm2v/vTqL5YeSfufq4pky6mzEXHRzIBlsry6ZDk+malq2aT1HxIH4PWrmWod
	mLXQtzrJKVF1ZdBwIcMwa8umlPf/tSTirCHac3ykuWP8gtmdh3CT9MpcO0O5ElfdovcdsVhMXeC
	3m36hQVokx+oNVdJttrJp1AthIW7PwjMsjMOozY6VASmebWoFFYTAPLaa7WmuHAZKFl9LRD3nnX
	uOqMwZdypnT/+rWEzu8jlpTV6gmgpiMgM1ypcFp+RKIFrWppbvJngZl2sOkSbqVJYTFtmHtwsso
	JEuCGRAFtkvJ7seMBW+0NmAWBvmf0Je1ICZGHHg/zOcM2n3Q2/uSy4+PxWj8gZIoK6gfMkVmxm/
	LWk+RhjxZkljMG1tk1cU+1u7Nvzsa4zIn0w8W1Wm4Bv3X9uGpSWQ9MlHWmL1rG7ekW8MfVJLo2J
	fjT929RyTC7nlTQNThfoYIgPSjERtmjlrATPVr6OyQeY8/OAnjZLwFAYRgl9Qo9H99yFxHeovCO
	gwTCmiPgEy1rrjWJmSAQfXPf4t1Kde7ieIYFGysSHeVmbzzuV5SUfXQHTh1uK6dI+Sv5qUAc5ch
	MAuw8f63VhbnyazNUsSwJ7xPoCrV7WFvXu0p4iWNqRYpzAex7w163DZMt0smBrQ==
X-Received: by 2002:a05:6a21:8a8b:b0:3e2:13e9:fbdf with SMTP id adf61e73a8af0-430dd613ea1mr9173555637.35.1798144314315;
        Thu, 24 Dec 2026 12:31:54 -0800 (PST)
Received: from localhost (32.16.125.34.bc.googleusercontent.com. [34.125.16.32])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34aec5sm14079132a12.22.2026.12.24.12.31.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 12:31:53 -0800 (PST)
From: Chia-I Wu <olvaffe@gmail.com>
Date: Thu, 24 Dec 2026 12:31:42 -0800
Subject: [PATCH 2/3] iommu/arm-smmu-qcom: use identity mapping for X1E Q6V5
 in EL2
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
Message-Id: <20261224-mica-adsp-v1-2-798e8b7f7390@gmail.com>
References: <20261224-mica-adsp-v1-0-798e8b7f7390@gmail.com>
In-Reply-To: <20261224-mica-adsp-v1-0-798e8b7f7390@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-remoteproc@vger.kernel.org, 
 Chia-I Wu <olvaffe@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1653; i=olvaffe@gmail.com;
 h=from:subject:message-id; bh=mXynNJqGm0W9qK85W7tcnMGxF6M2TTUMRGYrKSCAutI=;
 b=owGbwMvMwCV2uuv6dHcvAWnG02pJDNm6jaaNqxvTvlVJNzeJ1Ngxtk9JnHVnwhU/qb4nKy5rt
 tq5T5zSUcrCIMbFICumyLJT6fPXwIzCy3eEG9fBzGFlAhnCwMUpABMJfcXwmy1x/3PXlYEpD1ad
 nL8+dX7ZvWsnls3jXRUqujBOvtzs/nRGhq5ZD6Wm/TDNVvp84OaanR4ZE1i0Zj7LNXv679Viicy
 H7KwA
X-Developer-Key: i=olvaffe@gmail.com; a=openpgp;
 fpr=8C8F791802BBB330399230F27CB6CD58BE1B6831

When in EL2 but SCM lacks QCOM_SCM_PIL_PAS_GET_RSCTABLE, we have no
choice but to fall back to IOMMU_DOMAIN_IDENTITY.

Assisted-by: LLM
Signed-off-by: Chia-I Wu <olvaffe@gmail.com>
---
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
index 583bd58fc7b5c..3a743ce3d89ce 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
@@ -436,6 +436,12 @@ static const struct of_device_id qcom_smmu_client_of_match[] __maybe_unused = {
 	{ }
 };
 
+static const struct of_device_id qcom_smmu_pas_client_of_match[] __maybe_unused = {
+	{ .compatible = "qcom,x1e80100-adsp-pas" },
+	{ .compatible = "qcom,x1e80100-cdsp-pas" },
+	{ }
+};
+
 static const char * const qcom_smmu_500_tlbival_errata[] = {
 	"qcom,eliza-smmu-500",
 	"qcom,glymur-smmu-500",
@@ -617,10 +623,14 @@ static void qcom_smmu_write_s2cr(struct arm_smmu_device *smmu, int idx)
 
 static int qcom_smmu_def_domain_type(struct device *dev)
 {
-	const struct of_device_id *match =
-		of_match_device(qcom_smmu_client_of_match, dev);
+	if (of_match_device(qcom_smmu_client_of_match, dev))
+		return IOMMU_DOMAIN_IDENTITY;
+
+	if (of_match_device(qcom_smmu_pas_client_of_match, dev) &&
+	    !qcom_scm_is_pas_get_rsc_table_available())
+		return IOMMU_DOMAIN_IDENTITY;
 
-	return match ? IOMMU_DOMAIN_IDENTITY : 0;
+	return 0;
 }
 
 static int qcom_sdm845_smmu500_reset(struct arm_smmu_device *smmu)

-- 
2.98.0.rc2.307.g244b56dba8-goog

