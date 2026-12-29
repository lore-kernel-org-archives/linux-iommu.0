Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798507927;
	b=lYPdI8TN6mLmoOBOhC+VgCkus+GdQKSZJlvivl9ET64xiMBNR3wiC1P1Bixg12sMm6p/
	 AJMi/bP4n1pG1jXJpS9Wr7rV6VASntHVwlCOIeYD+M6R8bbcMJXGWWg8UlRzm/aGowh8G
	 YG821ViKsjhc365EKR7EzV0fzBiBu84G3Y5/Oa3P/ovD9YLyliOmw8lyHVCSC7RcDsnVr
	 5EvIPxgkKVfmV2OFZCOBxNIrNzo56ko1VN3rCpd+oJcruTGwQmUPTS4yi/d5ACLqNClzb
	 qemit5oIcj2Id/972hsqCSaqka5xdMtl2bb26tU1zS3RKyq73H691ZTm8zbA8n9L80A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798507927;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=p0IQtVJJvTCicEWvxWH/aUV2yf8HpSbR0OmoODEkvE4=;
	b=2EygvYwbxQF8A8BF43WX8ExLRsAMaZVPNgxWAfpTJPX2a2/BpJ2lT7qpJBA6y286rPaU
	 nX42AYHlfs9w4MQV2eUdyJ28T745PAGsjwZY9X7AGtMDNTIDEw+02Zzafwlt+xvWGPX1N
	 UwEZ7vlvwms8Is/tVqXG8QnRSG3W1V3UWtJOshTlwmyW23c5S5g9kovRs8UbTQQdRDmNw
	 Nc1ao7Z86hE5AGW0L9Nzio67nGAA2+gfBm+tM0dsfsoiJPr4xhcaKdb6bQ4NJuWw9SKxI
	 4LTLkPP/OErJyvfkJImLDjDyhR9Jpvs9QXcJIsoY1piRZlOIdfOJhSSGBG5vmxltcKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qn9zUVuG;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE486606A687
	for <iommu@lists.linux.dev>; Tue, 29 Dec 2026 01:32:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE486606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qn9zUVuG
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3bc45398fbdso1695998a91.3
        for <iommu@lists.linux.dev>; Mon, 28 Dec 2026 17:32:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798507926; x=1799112726; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p0IQtVJJvTCicEWvxWH/aUV2yf8HpSbR0OmoODEkvE4=;
        b=qn9zUVuGuyPksp7dFjTW3L24QjKLffHLmwWdbsk5svmQKxsKVBVRS2TjgXdSOLZOYp
         v0/O6akjY8MCvermLnu0RsyArpFSAdqnyCmzsew4F15IyD4QKA+4VebJBFcxGa9M0sVm
         UKuVGbGSSTuMcg9J885mBopXCLiArYRLnU4dxwL5SV6QRoZpHhEp0D0Fl6He1Fu9TFZ0
         WgF9kxf4mK1IxQoUU+Bd65THiLQPMeAIWizhG81UosZYs8rvKtkcTHw2/TQpwmLOHBFf
         OQeKYVWbITqVKb2Wn5M0sDaZS7zpIm3mQT0EbxYcdTsQbzNEtChjSrBRv9ika6m5Qpao
         lirQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798507926; x=1799112726;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p0IQtVJJvTCicEWvxWH/aUV2yf8HpSbR0OmoODEkvE4=;
        b=xIAX58P/khsfrbPmmB6PxRXtJWTbUJRHcK3zquZn2geOX7sNrg5mu/G6E7MX+TV72x
         f7B2dsGovSdp7kiVnnpEeqy6au9FG0mLTHTYBQOR1SQqndhdwcTF6j61myvOBXSG4kLH
         cFtIKkLwJvZohLXu8o4PSPMHWmlMde9D7dKV3IDvzeQTw/vZNnfiiW548/CSokxqtFmD
         iQm9li3sVtA2LCvYGv3lR9Hx5HcP2Rr5InVbzvSPtcLEeJJJzF8LNT5BAdCaSm5h6IPc
         2OvD8TpRZgCd5dA59j9bsXuXkiEgHOeYA7otX4W/pix3ATWsEW78Axa0nL/65WE9/fx5
         Uj9Q==
X-Forwarded-Encrypted: i=1; AL+hErHSGruc8oP47m23VZrQzP+P7J3eLQFfBZ+4AKRPd9eQo/j6esm7AMbi+DsRGUoh1YBGsltDeg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFDGdQqmpXM1CQtc7QGiyMRICcBHKITGlTI3kQPt2YbLgc+MfQM
	JAEPG4bXzuyFa2qqPJawFoGPoiNoJYf4VMsSu9Jg2LDnUd5G2YwZzUOm
X-Gm-Gg: AZFdTZcZdoGh4V90K5oGDe2YHUndXrQUlC3IL0GD6xtrhtkgPIUqFsdIflC18L7QBMv
	n6jxEkW20eBOO9pcqBgRQtmweMhDZqziJykg36GugWc/2nK9QP7AHurhYaBYBn/8xawKP7mPyQ1
	cVEclGeuxRrmEzqzwgugF2xUR5HRb3A+ZYA0Ai0+YhKQ0F7Wuwz0L2y/f3cUJ/EFZQIFCUjklWj
	0QxXqmJKvhVR4XxE2C8kkpB9VCWFcB4j5nymWCksuUUynTo1HJmevNwHIoXYYiSaVOLMoYEf1BS
	FKS6IojK1x5MJJyMCI0duvf9VcHXlmLcZHth0JzLsZ8hUpN9LapuIAcZdSkQO72BvwrJcCCOzf7
	sz23JzOxu4H4jC/H4ORzx6zYg027RxboGak2zeT82Rl/fNS4nYRGN3Y1LG7/wNzNWL/xMsGTJW8
	66djsAweT3sSRTajtdZp+mUZ0OiaMHsaZ1vK4yJlKGW+1W2aXBvNGrHujQfC0P7hcTVrzCW/M1+
	MFYURj+5Pd1f4xWOC9ZXHzQD8SAMgBOt9xAkAWmF8JWZYqOpXXa8kAnOZi6u2sgQRZieqvjE19v
	Piu5t0yNhUkmxTbL2MB/1vNDsf8UZL9r17bV9x3r+iJgUzZTCzdFzL4Gmyjv0CsJCcZYuNCYuG4
	PTlC3snw+VuDtfCyHmQB382ewanrA1Dbn5SpdhTMx
X-Received: by 2002:a17:90a:a115:b0:3b9:b6a7:5e93 with SMTP id 98e67ed59e1d1-3bbbb8e34a0mr12578371a91.59.1798507926091;
        Mon, 28 Dec 2026 17:32:06 -0800 (PST)
Received: from localhost (32.16.125.34.bc.googleusercontent.com. [34.125.16.32])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7aa48546sm24930622a91.0.2026.12.28.17.32.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:32:05 -0800 (PST)
From: Chia-I Wu <olvaffe@gmail.com>
Date: Mon, 28 Dec 2026 17:31:41 -0800
Subject: [PATCH v2 3/5] misc: fastrpc: skip remote heap with iommu
 passthrough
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
Message-Id: <20261228-mica-adsp-v2-3-4605bb83dce9@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1384; i=olvaffe@gmail.com;
 h=from:subject:message-id; bh=EwhX6AbSkwP8Gzx/R/qQG6xo7pFLTwgCd1u34xm3enU=;
 b=owGbwMvMwCV2uuv6dHcvAWnG02pJDNnGvP2v8h7op3/7PrUi7PPTskklZo7vGPcFv6iJnlAQ0
 Lk2cWJORykLgxgXg6yYIstOpc9fAzMKL98RblwHM4eVCWQIAxenAEwkVpiRYdO2ZVZ9e5a6ZS+M
 YN/226B+s5yIOQ+nv8zC79wvuOv/xTAy/Llk1/G5iSEvKLQm7BLb6l86viL/Op+K+cvccTx2xkm
 dEwA=
X-Developer-Key: i=olvaffe@gmail.com; a=openpgp;
 fpr=8C8F791802BBB330399230F27CB6CD58BE1B6831

Commit 5bdab8e3f7651 ("misc: fastrpc: map ADSP remote heap into
remoteproc IOMMU domain") maps remote heap into remoteproc iommu domain.
When the domain is IOMMU_DOMAIN_IDENTITY, iommu_map is unnecessary and
fails with -EINVAL. Skip iommu_map/iommu_unmap instead.

Assisted-by: LLM
Signed-off-by: Chia-I Wu <olvaffe@gmail.com>
---
 drivers/misc/fastrpc.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index 283521a70ecfa..f2d450e03c7e6 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -2694,6 +2694,11 @@ static int fastrpc_remote_heap_map(struct device *rdev,
 		return -ENODEV;
 	}
 
+	if (domain->type == IOMMU_DOMAIN_IDENTITY) {
+		put_device(&rproc_pdev->dev);
+		return 0;
+	}
+
 	ret = iommu_map(domain, addr, addr, size, IOMMU_READ | IOMMU_WRITE, GFP_KERNEL);
 	if (ret)
 		dev_err(rdev, "failed to map remote heap phys=0x%llx size=0x%llx err=%d\n",
@@ -2731,6 +2736,11 @@ static void fastrpc_remote_heap_unmap(struct rpmsg_device *rpdev,
 		return;
 	}
 
+	if (domain->type == IOMMU_DOMAIN_IDENTITY) {
+		put_device(&rproc_pdev->dev);
+		return;
+	}
+
 	unmapped = iommu_unmap(domain, addr, size);
 	if (unmapped != size)
 		dev_warn(&rpdev->dev, "partial/failed heap unmap: requested=0x%llx unmapped=0x%zx\n",

-- 
2.98.0.rc2.307.g244b56dba8-goog

