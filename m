Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798507925;
	b=fBBJj1rNX9Tozp7p2PHSumUvvBgsPbCzZDAOMiegiP6ZNPhw5aI3vhnTU61APo75rtv/
	 lluFQhO7fevUnUuTF7r8EkpStNuwETxJ+KTWq7G0XCir3SBlpbpOlesi4pK8TnIHWXqqS
	 QNQ1kzSzaSX4HVjiK/xLuX2KFFwhoBkPC+8krzZwZIVdR0O0+K6hr2OToimXIbYgr2zDT
	 +xUUALLR7C3iQvNqImiCYe+Qd1xIpedxSX2eJNbpw/ol21MPuOJdeZe403bEKW3rEqekH
	 lnAIb4W8O954s7lxJn6FoZGeN1eTVah1JDJhDXpKXQkX1Wp09YBBrBGUo+VlYAEaamQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798507925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=kkLV1iVtx66/Xf4V8YMzgwRtt0w3C/NVnYXrj/hDwFw=;
	b=lTWph4bQajAl1NEDcePcMxJUyoBs+NX80UihmNWDRBq4ovj/WRyj+pMimYGhcDbtzhYW
	 nTxF1jXtEr6S1z+wUOY4kNJ1FJKwquIHoWepVkx7ED8PmhzNjbsfmOf58N2SeJwk/3DbD
	 ApP5whOt05RFM35HhAn1bxpK13qZ2+E7OnQNRROGu6wZC+ALeVuDG1AfdIUYp/804rKHm
	 X26UhZfocIFnl8V584JDjt6vMCHoQ75zqZhHJjMoLZO+45AT1qgp3yFCtnky9NCc0qdTu
	 4wuYuAoZXyKEKJ7PjbZZljZwFuSZNqUGpb5Z1e9KH3miqCGTFyQIysKAbwyW90XMdOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jtJ3CYMd;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C0FB606A684
	for <iommu@lists.linux.dev>; Tue, 29 Dec 2026 01:32:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C0FB606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jtJ3CYMd
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b9515fb1b8so3537847a91.3
        for <iommu@lists.linux.dev>; Mon, 28 Dec 2026 17:32:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798507924; x=1799112724; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kkLV1iVtx66/Xf4V8YMzgwRtt0w3C/NVnYXrj/hDwFw=;
        b=jtJ3CYMdwOmQfvGTkVsbAFqsUogh3GM0lbU8QxxT8e2EJnmmmiwHrVUXWrZJvSDH0m
         sY5BK50roR8qYqwLHAUx6Okfz1JkcCAg8tFGXQq9FMEXEUTImZ9/Mskov46yfZ+39Qmd
         WpV3z5uATJKzbjOoDjDK6ck3aEDHsRMjV4pZlfsq8+v0i5ivllto8Ke3jiHm8Xb5rAez
         2IKv0En2wCv3fyoxdPCGyGh6Zrgp1ZjHelwwer6w/y/YQYUy/g2QmTFRmHWJkNUNOHum
         GJuTyvwPQCUv1dY8pVQEEP68AKfObbyc4Lr+nTftxDObROrnwf4yHY0xs7elxm6a8HnR
         HGIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798507924; x=1799112724;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kkLV1iVtx66/Xf4V8YMzgwRtt0w3C/NVnYXrj/hDwFw=;
        b=yabv0othUoTLa3BdLL8A5bvL1zaPpQlH/41ltOtT32J72RDGa9Il1PAuOYPNJeWxMp
         t+d93Pr+wPdddHos7UAdgu3zbbMO7VS/XKOsTcwspCRDz2pYjO6LpL0IfhFTJNOZB7k5
         cvMv6858HVKP4xXtDRK+xlS1L6mok1B+LytS/zv2LkCnQrqB/z3/CIoNwK8WQdB+sHDu
         WaFxyhL3qewhJXPGnl1qDnwdVZChROfXQMnUQzlWI6lBb6L0mK8TOrtYlJwMg7lzqh5x
         HzON3ltLwptHBJIM5EUxi6kWcdta9ewzvVjJZhQGYdSqUGnu9C8JP8eIMN7r3NJsf557
         V7tA==
X-Forwarded-Encrypted: i=1; AL+hErHxsGgdy8w/JCN3WctvZDy6XFHknxXeRMm7RqzGcQqKcJbL3J6ELq4JFjLoA+tBAT5d0RHjNA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEMmFyAHJM+qHvv3xFCg0rD5qmLtrdOPI/6bS99urqI5A1KeaWH
	Js6P45+ZpXjKtoCL2Y0LIrFEsSQQAGs4k7qbXFGhWLzQ997LMwAyfLQA
X-Gm-Gg: AZFdTZcTnoXiiZ9tFc6gupYOWHf+hoXKo40Dwclz8A4VNeiT9FemEtJwMPtMJ7PBSQu
	l32oi3/jfU6NmVbpjdG0xgL+x/M9e+btHwLMIoLgLTXejsgJnssU2HyT1itMwJmW9EgJLrXxI2M
	YscDGjsr9pkN3tgpnC+n9w9tBB6d+Eb5hYHaRaAnVljPTYcbaRdIBqJBlzjPi1s6HkSscf3CpIf
	KU6ykSaPA6SggSlfjT6ZBuuGuRgmqWGAz1QeGXS7dI1GxGWl9VuhxsdZUOO3XUAnkpkhkUr+jeC
	xIIwY6cbWTfybNvxkeOQTB2KFGNeEnIp5S/9td+WKw702lxo/GCeGYwP3zGKLnDX05kHXXz35DH
	KIfDTnMIoTnexWXx4lu2meXAa7I4JthoGBrtS9ynU+XHR+r2oMY3AaMskDf8h3MYxVS18Se05g9
	Ia08lP24CS9FCQP6w0rHAAqNqls9fBERLQdGfCd3Ns7UoUuxtHuU6B1Rg2YZHeKGxmfZxdOWESy
	7uRNgkpeK/8Fh8PmTACyHCuyskD26iSLUjAymWeUYi7xHCJ5roITN6b7TE6/wAQfA1vmiD3K78f
	rEcp3mK8l+K0xlW3e+3faLfGWXIrzdkgpE6WDWwqOELF/PmUUAqPfJIq6EHGYCWTtrEQekFMkfC
	BMOwV5j/3mBUiwD73a0BIl6jisg3eyAeCMAiYGNvK
X-Received: by 2002:a17:90b:5109:b0:3b3:c04e:4b61 with SMTP id 98e67ed59e1d1-3bbbb7c5becmr17001731a91.47.1798507924351;
        Mon, 28 Dec 2026 17:32:04 -0800 (PST)
Received: from localhost (32.16.125.34.bc.googleusercontent.com. [34.125.16.32])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6fb3441asm45264810a91.5.2026.12.28.17.32.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:32:03 -0800 (PST)
From: Chia-I Wu <olvaffe@gmail.com>
Date: Mon, 28 Dec 2026 17:31:40 -0800
Subject: [PATCH v2 2/5] iommu/arm-smmu-qcom: use identity mapping for X1E
 Q6V5 in EL2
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
Message-Id: <20261228-mica-adsp-v2-2-4605bb83dce9@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1653; i=olvaffe@gmail.com;
 h=from:subject:message-id; bh=mXynNJqGm0W9qK85W7tcnMGxF6M2TTUMRGYrKSCAutI=;
 b=owGbwMvMwCV2uuv6dHcvAWnG02pJDNnGvH2npjcqlGlaZLUd/OttsjL+5s9zx8OfMf2Jl5dnX
 Mcb/HVyRykLgxgXg6yYIstOpc9fAzMKL98RblwHM4eVCWQIAxenAEzEx4uRYXfDYq6jU0+ukVxl
 Ou2I9qol/c3yBt55Wc1yXTGZyyf4rGdkeDLZ5vn1dRsX7pZYG37Kf/uvU6G2B0Ik5hd+dxHc8G1
 eOjsA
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

