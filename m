Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798507929;
	b=LwQi5azQJdcIBL7S0gcWEqomczxy8UcNrtcBExhI9qh4vHj9byU7RiJqcBFp44ZUeamT
	 /MgUPoYtsuObuP9+ibOjkhkUjFuvJmgmjslVdzWxzsxmrPMtWfTfqWIRkafq53rCH6iNy
	 Ku6o3ULtgEe7R+g6ZS5Tc+jKQe56Vkd7n5PRwwLtxuabfsHrSgPXwdFe2KkZnYRdsHph+
	 W/CAqxWmlAPYCasDr8pRe8Xb8iFtJiTVZyrfbnoVKPIeMTXvc106kLlQdgbbSzve4D09v
	 bFO4zIsWu24my9gxAzpeRDdjBb+Ny+NpE90oNUxOHldFGH+901gVPXiEySZ+i4TNZwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798507929;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=qO0KLDmWYoLku+EMyFSJxSpP+DyMgIly20ZsndMFuF4=;
	b=jg7LU1VwXIfUQ+Pz5i48wSsFGgj9npXJK9ETsr/16okfP2FU0mTOGnTszG6uKjoqlm52
	 kaugTFhUT3ggOGfwcoDebvsgg7maW4ciJNHMclKuqnsXJVqsgiRTQSDIYOdrRy7i9EcK7
	 35pwLo1dpQfFyFkpsGUZeF2s3e8a0Xwq4lQ1s82ta/fnvqda3qWupRficMcbBOGB2ybPq
	 RNCm2Qw/xIjXRiyO/Y1b7WNmL8hAl/aGqk6jguQDHDRzDqcKKro7aca5oPGP2UWP41rLu
	 mdZqL7Y9qJ7ofnuIB45DLJ31dHF8oF72Ef9KWLQDnAgetfB6D2A6YIJfUmO/TzwbtcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lte2Z54p;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B63E606A68A
	for <iommu@lists.linux.dev>; Tue, 29 Dec 2026 01:32:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B63E606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lte2Z54p
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8f22cb83019so2725694b3a.0
        for <iommu@lists.linux.dev>; Mon, 28 Dec 2026 17:32:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798507927; x=1799112727; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qO0KLDmWYoLku+EMyFSJxSpP+DyMgIly20ZsndMFuF4=;
        b=Lte2Z54pclwwJkUy9JSmeFIwjTfVdcnY49rEEmJgVdgejcIVMTVIiwxWFPVqMh7gx9
         uG74pjXAy4xZ0CiTULRzg4J4YIVsGMykYc6euJV9G2Y8aXKUy658gFUUhs+ec9D+5CEg
         0oV11jdLSSQruimt2qjDACdekCVQe8DxL9oFU2qOYhQhAU5sneHEqNJ597JFOoNTFoaQ
         34fZ8H18xzEApgs5hSRKTAbii7XNIPZj3k0cL2z6/OAqqzV91Rvk9aoKRv1f9Iqpoanp
         E/+Qjh7xJwjfXbrE01sxRMLG6VbxAZMvLKZKSiofGOXjbRGMRb9hJel95M8hueKmBrbe
         TSbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798507927; x=1799112727;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qO0KLDmWYoLku+EMyFSJxSpP+DyMgIly20ZsndMFuF4=;
        b=LpshLAaBPksRKTsMdIUtBLIHTM9mDtTKDbpmbXsdN5Zd9uTx352rs7G15kJSLYdZ7w
         6PdPI3gXESzWmDgCADQGYBE9AYnnmiDrAnjf0O9XvbzOwbmBB2PUV+GIJv0F9U3vkQVJ
         fKerqRtlZrhqYfyEMF5EQ9KIqSHBgKVco3EevD3ZH/uDaUBo2R7RtwqJpWe6pPgHJI7y
         Kjbbzzkjr0RyVmgJFMyOEBmSKcVFwEgkEERHs2tWqxAk5SF7mecorqD+0bRn49h4NiNg
         3zhqq1ChJgfkVU5PCNYdLe51b97zuhAixl8HqAFb3b8KnEThJNwGaFrxNwGI2oQdD65N
         gRBw==
X-Forwarded-Encrypted: i=1; AL+hErF6dFLcth0V+HYXRceXalMo73cbZD0PUvwb43VPV9suP97XduMOgNvoxWI32VjzP5eHssUTYw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFP+EJ/Qq2o+QtAmLvvDu3vNt/HmMrnGCBJbTBFfhojXWngTcuV
	aeB6nLK0VyqvCk2XKA2UMUG8v6I02DKGLB2Nf4TYDBh2I56G5WK01XdF
X-Gm-Gg: AZFdTZdDAIFz9KWEQ01eWOzzakmbvIrWCDuYcEMoQsxZ3U565SqhGViQhl4aDIBj6kd
	c+31OlLPLNGDaJRs/HDtVvDjQCIjCtuIpp0bKIuryDRBDQICX9dI7O5PDg75thvM6WrLc0pf+BQ
	71py/pCuDrNEN8WJDNEzbUHaBEHO22mNXX4/Q3sv2ciu83XxC0/3pWY1BGsUdWPTLMoPVMT4j+X
	wP84o4CcO1IidEX26cfPweba6cTcR59xFqpXMHiE44mwLIw54mp0ehJfE7zo4g2WMkMzq7l7G54
	VILyBWJkKz1ZLZu49TH51fTVFMRrWI5yDwuMUbLiUMHkyi4lFm1Qjqsrn0Opq5F0gbEA4/QlV9j
	5LVy9NowBfz8fj2w5HnZkAGjHPSvoAtaM512pDKV0DxstxepkRExDZC23OJFNM+oJytXzJWdvIv
	Xf/FiB2/LEuS4k2ZmYp3rfPn5pnPM+hCl47Cy0s+/TiqlpBsSQXr4OAm6bqtdVutO8Efc9lamwu
	zVeOQL9u3voOQa0aigvwqmaCKTcG8vwf/giUchv+G86lA0J4E21tvo9jMzp8AUry1rr8eEIAIok
	4iIY9gzyB669uSYTcodRwH+zKHYhZj0xZpqwIi8kkompwazZ5x0cLVJQWA93H1EdIBPHlOFkrGw
	gmUBfAkJ2J86YLPmqb6hQIooUCKcN6neKUGA1Xzh2
X-Received: by 2002:a05:6a00:9084:b0:8ef:1a72:f737 with SMTP id d2e1a72fcca58-8f274db100amr15085656b3a.54.1798507927066;
        Mon, 28 Dec 2026 17:32:07 -0800 (PST)
Received: from localhost (32.16.125.34.bc.googleusercontent.com. [34.125.16.32])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cba8sm21647584b3a.35.2026.12.28.17.32.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:32:06 -0800 (PST)
From: Chia-I Wu <olvaffe@gmail.com>
Date: Mon, 28 Dec 2026 17:31:42 -0800
Subject: [PATCH v2 4/5] remoteproc: qcom_q6v5_pas: fail early without
 get_rsc_table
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
Message-Id: <20261228-mica-adsp-v2-4-4605bb83dce9@gmail.com>
References: <20261228-mica-adsp-v2-0-4605bb83dce9@gmail.com>
In-Reply-To: <20261228-mica-adsp-v2-0-4605bb83dce9@gmail.com>
To: Sumit Garg <sumit.garg@oss.qualcomm.com>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Srinivas Kandagatla <srini@kernel.org>, 
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, dri-devel@lists.freedesktop.org, 
 linux-remoteproc@vger.kernel.org, Chia-I Wu <olvaffe@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1812; i=olvaffe@gmail.com;
 h=from:subject:message-id; bh=ydMuu/toVjPU9OZ3qu408Mit7uoP2WHEJ/hDYsMLarQ=;
 b=owGbwMvMwCV2uuv6dHcvAWnG02pJDNnGvP3Xs9J+cr3qOKn3S61040OW1kdynZtleA7PYrnnV
 HtVRmRLRykLgxgXg6yYIstOpc9fAzMKL98RblwHM4eVCWQIAxenAEzk2jRGhgkOB1YlTMzY8MJx
 ofjmfdySSo9dD55lz/jnmhd5UHrGKSGGP3w5k98p+TBnOiam6h4VdPvNlbzrqcq8pdc45zFvsZn
 fygYA
X-Developer-Key: i=olvaffe@gmail.com; a=openpgp;
 fpr=8C8F791802BBB330399230F27CB6CD58BE1B6831

When rproc->has_iommu is true, qcom_pas_parse_firmware requires PAS
get_rsc_table. Fail early when get_rsc_table is unavailable.

Assisted-by: LLM
Signed-off-by: Chia-I Wu <olvaffe@gmail.com>
---
 drivers/remoteproc/qcom_q6v5_pas.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
index ff2483529d739..50c454ba466f5 100644
--- a/drivers/remoteproc/qcom_q6v5_pas.c
+++ b/drivers/remoteproc/qcom_q6v5_pas.c
@@ -914,6 +914,7 @@ static int qcom_pas_probe(struct platform_device *pdev)
 	struct device_node *node;
 	const char *fw_name, *dtb_fw_name = NULL;
 	const struct rproc_ops *ops = &qcom_pas_ops;
+	bool use_tzmem;
 	int ret;
 
 	desc = of_device_get_match_data(&pdev->dev);
@@ -948,6 +949,17 @@ static int qcom_pas_probe(struct platform_device *pdev)
 	}
 
 	rproc->has_iommu = of_property_present(pdev->dev.of_node, "iommus");
+	use_tzmem = desc->needs_tzmem;
+
+	if (rproc->has_iommu) {
+		if (!qcom_pas_is_get_rsc_table_available()) {
+			dev_err(&pdev->dev, "PAS get_rsc_table required\n");
+			return -EOPNOTSUPP;
+		}
+
+		use_tzmem = true;
+	}
+
 	rproc->auto_boot = desc->auto_boot;
 	rproc_coredump_set_elf_info(rproc, ELFCLASS32, EM_NONE);
 
@@ -1022,9 +1034,9 @@ static int qcom_pas_probe(struct platform_device *pdev)
 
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

