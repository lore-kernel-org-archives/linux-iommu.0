Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798144316;
	b=I1b0aZzq3ZymJ6Tuj0z3X4VzXbea83pxogbLP+prW4c6qo6MZf2NbOsyAkurqBcpzCvi
	 CaxhGlcPh/3og04dUdNQ/vObkbcsCSz4s0qchBOGYNoKVb6qAYzz0y9P/OhjEZyAEpdp8
	 o3pBwylNQfpSHGIHF7pQruxQ2teRPYqKY0yGHKVYmH0fKWr5Ud+pbr11+plo5Jm7rZ2qC
	 8ftNHEh5CJ8bHqY/xsXkMk/jPykxFgTo+f4hUfuZDqvdnji56+ZegeHCE8dJ2xHFlQRH1
	 lL7PbDNpXz56Cng4NBV1eGETE++ffj7EMROQUgJ0lmWTYu39BMCwu2JrDIELFbWYKRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798144316;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=NjZFLDrEyQR6bhePtETK2xkZM+GS4kGtZnybPp9fkwo=;
	b=U2SzW+2JEb9LuMTd5Hz0yTSQF56x0Q6rK5dCzghKpH2QEufpbj9SSzfC2cA3pvjmqeOs
	 +hv07oWJCrYC6/WLnyEdhdI65KtpMBGTHICZODOhPhM1rP+dGZeXw/WtFvk4jrSGSFUsq
	 z5BV0K0onNLtpLHsDKc+gKlCBQ4S7xKHa50auZ1riXsiCCPlZbqOW/0NdrH3LzolGyktv
	 4CLpgC9WQakA/h7m+jFq5xc89ESaSg6QMrMMjqSlTL7Xa/ZsIaPCD+AEKIq/Q4Qw/12Ht
	 3V38vIzW9g/4tLpZX8XRf5s73Ftumll6HBG6DxfaAupXVFzDy5bNAcLqXVpVz4/lTtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yQxUjJZh;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2E95606A324
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 20:31:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2E95606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yQxUjJZh
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3bbfd658606so1060704a91.0
        for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 12:31:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798144315; x=1798749115; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NjZFLDrEyQR6bhePtETK2xkZM+GS4kGtZnybPp9fkwo=;
        b=yQxUjJZhZzMdQC93ONpVnfY5OO/NANjUiAClY/x1l/Uu3/o1jrtz0tL1cWA0cyfAZ4
         F8YrbWR/96qM0r6RbhmvYkIPw33g9uU3qA+Cvt6QRqDC3tQ4F2MRvlwzm2a/bIfFs8kO
         PwX1sf/THsDJzhqcY2TZxY0R2zu+weeStdrAL+u5bGpHMtz9QWW0EnY49NAlnE7Mg+C5
         xfSLEWeWgdcgSf+SFdFgmdWxbP+fz4MGUl3tzzCt9ERPWPvCyJMz3Q9x2NdAEavxfmy1
         yB36Az8NsmUTEN/2TLVX5kABzC8YGlYHVlSLwSFtp9dAilYNQuPjC4wKguD17QVREEXd
         FJwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798144315; x=1798749115;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NjZFLDrEyQR6bhePtETK2xkZM+GS4kGtZnybPp9fkwo=;
        b=joImUoYYNwHkGA89ICjwfK4stqRW2CtnAT6xwjcbaDPfTw+136s1jLuszUbs/n05QL
         O2SL5kWjARHz1BvHbCqo/gjj6xWtJu7EjIeds8jZe3JHzZ2WI2tK6zP0lJAX9nxtigpD
         l3kjylacCaN3ut2uGkh9+NA6LgIHtgmd1CrfkUpzNHC6p07TODj1laKojylRPUfKNGAV
         hK6rMaQ4T2gbsVaxD//4QwbtHchSTYImCk/APhEOIt6uz0027LnRValSnbd1YhMlNvpb
         JTr/hYadFUX/qx10k8a6Kbetv4qv7aWW3V8cyF0zti8frqeyDe+xYj/lXR2vyw1/4hnC
         c0wQ==
X-Forwarded-Encrypted: i=1; AL+hErG4nZJZI24OD0p5yFSYD08w3s0nopEGWn0sCgYEKGT4H1ALRfIx6qb+Udi+bnjVLXvn8RN4iw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGICgNgZunkB7vNX9axWxXVO63GEaP5qa/hn9p/YUUtAzAk/1O1
	zByaJnTy1+lN5fqR+2hVfJPX4TdRAgZrzRYQJUlxWb4aaG2LAi2KX/1Z
X-Gm-Gg: AZFdTZchlxMJTajBluMW/evFwz/G+Lh2DRwiO7qyFPaPKGvL5ak0Cd36jMAF1VwaO+q
	akM5+WnldWQ+RI/NMswbbm/I66/J9vXfKxJ63iH0lcMRLnVhgq7zBU8mK/IOZFufK8cw8EforMi
	Rq+NBFeymXwBQrdJwKMKycmfRiVSta/1+bti+GLnPE7pK8OOgmkXjDCicNjMkCWGhvGJ+7jlqLI
	ouXKXKGOchge05G1FtKeemY2yfRLxG1QTU/gQg0ywVk9Ki2xstqAsDp9PC2GCxDJDDfe4KLBWvc
	n9dNhwMYkL0HDF+EOWEvhyVRmm+qTzlgiQ9fwOSpVDlPLJULuVMwDURhAVJUUtoZUbVediB6MzS
	6f97L+I2xC3loFLv2L1Rw0YsW72Jt+tk3+r5hNnwll9kYe2vcscd9ZxNpwYrhIIrUBQGwySbNw1
	W5nbaGb77onCCvGDuxTvGCZX2zToVYFOuK5SPV0dlVBWubb78sWtcLFuBZeCc7WLzcVcfmqbxnH
	d1bvqSYcHYj1S7/rtggO6anGO/mS9kibSHZ9RbIPtZgBhzvS/p8OGDbQ2qU7cjtTyIyhPa973tV
	mIvrW5d/rTO4zqNbMywj1gtn9+7GFVJCPQ31L2duwr3aoQUUqhbOuBxCiyv0oT9Hr7u5aub8sPe
	rICGObgHPACA8zMZ+NLtM6R/cCDKEBKrEuTILjGtK
X-Received: by 2002:a17:90a:d00d:b0:3bb:96bb:d149 with SMTP id 98e67ed59e1d1-3bbbb7c653dmr8797196a91.37.1798144315312;
        Thu, 24 Dec 2026 12:31:55 -0800 (PST)
Received: from localhost (32.16.125.34.bc.googleusercontent.com. [34.125.16.32])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd376a0c2sm13457009a91.13.2026.12.24.12.31.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 12:31:54 -0800 (PST)
From: Chia-I Wu <olvaffe@gmail.com>
Date: Thu, 24 Dec 2026 12:31:43 -0800
Subject: [PATCH 3/3] remoteproc: qcom_q6v5_pas: decouple has_iommu and
 use_tzmem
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
Message-Id: <20261224-mica-adsp-v1-3-798e8b7f7390@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1888; i=olvaffe@gmail.com;
 h=from:subject:message-id; bh=Z3Ai9yLDhJmIcfoqp8cN516QdzJUUxSDLX3Glpz9gLA=;
 b=owGbwMvMwCV2uuv6dHcvAWnG02pJDNm6jabRDVWKWXxP0iL2VFjPTpnhMcEoU/9OiKhgZsqpr
 6lmM706SlkYxLgYZMUUWXYqff4amFF4+Y5w4zqYOaxMIEMYuDgFYCKxXxkZNiask9JKzNt/+cq3
 PYI/ZE3/cKp88VUQ3T3Dc3/My29OkowMtzm+MYvu8Nd6k7vYd6604Zx2EZZLx7WMDBNFeM3r2hW
 5AA==
X-Developer-Key: i=olvaffe@gmail.com; a=openpgp;
 fpr=8C8F791802BBB330399230F27CB6CD58BE1B6831

rproc->has_iommu forces IOMMU_DOMAIN_UNMANAGED. When there is iommu but
the domain type is IOMMU_DOMAIN_IDENTITY, we want to keep use_tzmem but
clear rproc->has_iommu.

Assisted-by: LLM
Signed-off-by: Chia-I Wu <olvaffe@gmail.com>
---
 drivers/remoteproc/qcom_q6v5_pas.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
index ff2483529d739..eda35ee2ed6dd 100644
--- a/drivers/remoteproc/qcom_q6v5_pas.c
+++ b/drivers/remoteproc/qcom_q6v5_pas.c
@@ -914,6 +914,7 @@ static int qcom_pas_probe(struct platform_device *pdev)
 	struct device_node *node;
 	const char *fw_name, *dtb_fw_name = NULL;
 	const struct rproc_ops *ops = &qcom_pas_ops;
+	bool use_tzmem;
 	int ret;
 
 	desc = of_device_get_match_data(&pdev->dev);
@@ -948,6 +949,18 @@ static int qcom_pas_probe(struct platform_device *pdev)
 	}
 
 	rproc->has_iommu = of_property_present(pdev->dev.of_node, "iommus");
+	use_tzmem = desc->needs_tzmem;
+
+	if (rproc->has_iommu) {
+		const struct iommu_domain *domain =
+			iommu_get_domain_for_dev(&pdev->dev);
+
+		if (domain && domain->type == IOMMU_DOMAIN_IDENTITY)
+			rproc->has_iommu = false;
+
+		use_tzmem = true;
+	}
+
 	rproc->auto_boot = desc->auto_boot;
 	rproc_coredump_set_elf_info(rproc, ELFCLASS32, EM_NONE);
 
@@ -1022,9 +1035,9 @@ static int qcom_pas_probe(struct platform_device *pdev)
 
 	qcom_add_ssr_subdev(rproc, &pas->ssr_subdev, desc->ssr_name);
 
-	pas->pas_ctx->use_tzmem = desc->needs_tzmem || rproc->has_iommu;
+	pas->pas_ctx->use_tzmem = use_tzmem;
 	if (pas->dtb_pas_id)
-		pas->dtb_pas_ctx->use_tzmem = desc->needs_tzmem || rproc->has_iommu;
+		pas->dtb_pas_ctx->use_tzmem = use_tzmem;
 
 	if (desc->early_boot)
 		pas->rproc->state = RPROC_DETACHED;

-- 
2.98.0.rc2.307.g244b56dba8-goog

