Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798451986;
	b=HFWdp4OB1/aliLIzv3OQV/geain1CVjQhBPeCURJY+eaUPyW7AU/bJbC9DGECttpolDZ
	 +UMOCQDvjdCruD84IhkcYfBwXwR8QcDsNWh1pY2JIFUgt/on1w9USIdH2OgEpGTNeAdME
	 3nqS0zw8+r2RDExrTk0WCGaYQmakVb7O+o8wOS2nDJq8M4hFsV8fBUDg7qZo6pxJOS12M
	 gnU59ix+Byt9VGjPviCnbgVefL0f++LMNfo/iovyIYPcaSQHXdAEXJBxuLWcIFaxZdqFy
	 6EdPx+D0KCa4qXewsdao3zg1j79zzPLrFKQD4lBiM7qtEMgDHVRznW80swwnO4rhsdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798451986;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=rAOt5Rnrr+7MTQw5OYyanZDMxT0lRnYdhZtKYVoiZ2k=;
	b=n1ZO6YUNz2J93O0RMJGv/kw2rI+hlmxQCRuq6dqlNtE+IJDmhCvKQ5lxwSxxQclENnj+
	 MRuPtEqcqAFjTlyflTimyMutXut2bFAUm8T1JFxWYUk3wmTW7cQ7rWKWulWMOMr2qs2/Z
	 FGITLOWARRmHha/uBlwbRfygmxHbD52re3C8eVoi9lKHA4m6DVFTObMbfTYPym7tro20i
	 tSzNTL/Nfhm/S33t83L8/s/JLvYkvYYDdHyyuEbt5pgpbytFTNQw0MxCS9xE44m7B/mYE
	 f1ClDr2YRZw2cXSjMqGJ/wjgSCHODrR27l9oJNSaeU5Cg1kxnSLopZycUFVZGf8sCMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eBVJh9uX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C3z0f3u5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 403EB606A683
	for <iommu@lists.linux.dev>; Mon, 28 Dec 2026 09:59:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 403EB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eBVJh9uX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C3z0f3u5
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS8BZJX198814
	for <iommu@lists.linux.dev>; Mon, 28 Dec 2026 09:59:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=rAOt5Rnrr+7MTQw5OYyanZ
	DMxT0lRnYdhZtKYVoiZ2k=; b=eBVJh9uXFETYJ8B3m5fkHYwwAjk65yLbkDuByX
	1yJZZz1gW7ImTA/NqCA35tiOTqGqhPbVzwJp55KBgKenRwfYTFsZDEZkAGqyCGZE
	5dXbwBZ07Ba1w2/8NzwaRA/vVTlCuzNGNvd3Fh+aBcYcFeK30Zh9pRklfXZUQNnp
	37V2cDRnXns+64YSlmO0f+bOwUPZVTVuhw2wdO1uJeAYfaFvwOIbsIONRj/UWLIK
	jH2xfDvadcZ0LiWKQanvB2UBR1gFky9qcVyCJ40HSLI5dS2B922umRb1jnLgWdFV
	8TiMemnNFojr3xUbHjD24gi2kLM/NQETtwmfF/gq6nJOwNEg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jum1rra7g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Mon, 28 Dec 2026 09:59:44 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso7281530eec.1
        for <iommu@lists.linux.dev>; Mon, 28 Dec 2026 01:59:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798451984; x=1799056784; darn=lists.linux.dev;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rAOt5Rnrr+7MTQw5OYyanZDMxT0lRnYdhZtKYVoiZ2k=;
        b=C3z0f3u5V3Wuv3CxGCFu20owrSOd2f0BJj60sR+Dt4Rz0CL0oM3sNvRUanGVEs+p/g
         PTy2D4+3G7SIcJW7B4yEXdaLmdZr+MHtIB7kimEcRoU/MiP8S7omkTLGEFNk4OIExBe3
         8zcydl/D8bhn9GRcedKlBhH+3Q5kRSGMcYCVqP8TJo5mHFIHtZ5VijVVrh9W24xrDY58
         oi0ebgVy+FzET17kS/LzafPcfzmuJMzu9CWCB6nvwaEu0RJJmrENLsH9FHWglnsxLRE+
         73QbjHwGi7LPRGSrZJW5dSUgDfWpGc1cby3/LaoUFxfP1DR9BRCl+rMFYFLJzDOP0n//
         VPiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798451984; x=1799056784;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=rAOt5Rnrr+7MTQw5OYyanZDMxT0lRnYdhZtKYVoiZ2k=;
        b=dRN0rfItnX7GYtVC/DEsLmFSgR9zYbKXyiSPGIkDzY/yEJCswiPVCIX/A5cweZTJeN
         3oe4fxAmi9L9CJ6rQAwtk19QPf2mhniygMoHjC8q0FEmtyCEx1dK821/UTL/4Mue1f3j
         y/1RH3hM6D483l9tmW3XbfQI4GJSai+0JZuUfTzp3M+TeopM4WZv2/AU0U6M1uWWWEva
         7swPzdoQSuyd42b9bhxLYKB4a+ldzW2N2jDMuS/oaVCyO/GuyLxKoEkf5aQk78c+Qu8K
         yvy1mu7MDGsDephi7XFrUjehWVo8XKKpw2lye0P1NdlwoLhGRcUXlJYJFvPVoMzYmsCq
         lzOQ==
X-Gm-Message-State: AB4q+uFrvPe/uh3gR9eflKZZfRbivhVXPcFN9AB5WEnRjq97oyCTmUzy
	ekFT/gLfXL3ylcl8zn+auDAHj8Hy+iLy8H1ZXqLOBD7wAawfT8C2GWFmT04D/xKhEy4KCJJPSM9
	DvR1ScVeUanHVqE349+42vQY1eFjKg86O87Nuq36N3zQ3DEA27Mj/6f4qcA==
X-Gm-Gg: AZFdTZdVhnTd7fQvdezBBQ1mlbp43BT8tx7G29isKb5IC4zWSCQgId8QysJyFL1UHc3
	lhJsG30vgnrTGVhxxue1UKO3CZFVTpiplqr+vaLw8ICMPynu3AH230yemGG2FLJmNYleqyp2eyK
	s3rrKEVtGwCt47QOwBVIDVUvtHzDk7WrxL4BofcuBA5qFUYUeslYSeYCI6D9r1Du8L6CF4yM3c2
	NJ51Qxao1L83IYtapUJYXGXGvih20pbH2d0W6kIDvRUTwDa82cg/2WaUMQV1WAd9w6m9APmH4ZH
	o0Q8V8GPICdm0Fd60WcQQrTvJyFhkk6xRTpSzne1Vy3pjTov79WXg6Dx4PB+TWnqgY0pxerracV
	/aOY9hQwA+m65RseB8NJ01xnyGcaFB4as4niv3mJVKb2sQLgxvva5+37bbcBWNpuiaf68KU7mZb
	O0fS0V4OT/iRW6Jomq8KlovphQd86C
X-Received: by 2002:a05:7300:8c2c:b0:38a:c617:8fdc with SMTP id 5a478bee46e88-38b142f9cd2mr27904322eec.0.1798451983627;
        Mon, 28 Dec 2026 01:59:43 -0800 (PST)
X-Received: by 2002:a05:7300:8c2c:b0:38a:c617:8fdc with SMTP id 5a478bee46e88-38b142f9cd2mr27904293eec.0.1798451983073;
        Mon, 28 Dec 2026 01:59:43 -0800 (PST)
Received: from yijiyang-gv.ap.qualcomm.com (sp5.qualcomm.com. [199.106.103.55])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm44043639eec.11.2026.12.28.01.59.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 01:59:42 -0800 (PST)
From: Yijie Yang <yijie.yang@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 17:59:22 +0800
Subject: [PATCH v2] iommu/qcom: program the context banks on every attach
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
Message-Id: <20261228-qcom-iommu-reattach-v2-1-4bd39b1de94d@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAPoyMmsC/32O0Q6DIAxFf8XwPAwScXNP+4/Fh4LdYFGYgMbF+
 O8D9740aXJvb0+7kYDeYCDXYiMeFxOMs0nwU0GUBvtEavqkCWe8qTiv6aTcSI0bx5l6hBhBado
 KUNAIBux8IWnz7fFh1oN67346zPKFKmZUTkgISKUHq3S2BmPnlVpcYx5qE6Lzn+OnpcqQ/+eXi
 qaSrBatalQj+psLoZxmGFJ4LFMj3b7vXyyO5YfsAAAA
X-Change-ID: 20261224-qcom-iommu-reattach-95aca650a078
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Joerg Roedel <jroedel@suse.de>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        Yijie Yang <yijie.yang@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798451978; l=4211;
 i=yijie.yang@oss.qualcomm.com; s=20240408; h=from:subject:message-id;
 bh=lab6YyaYuEHxoJOVP7WKgNYJezxr2nqpLHe4DZ1Cthk=;
 b=GpoF9uncuUly36LxgFca5h6OP/EJOu4EHA0+SnhJmFjuLYgwwGz5QGNNaycHG01juL23qHblx
 WsL793rS82fB8Jv/jdDVQYPdLE9HMIhInHIH+Ck+bZSj/ZcyJpgxfNE
X-Developer-Key: i=yijie.yang@oss.qualcomm.com; a=ed25519;
 pk=XvMv0rxjrXLYFdBXoFjTdOdAwDT5SPbQ5uAKGESDihk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzOCBTYWx0ZWRfX+mW9Za81/p64
 MlZ9zK0yPX0mGgG+Bj5WueMaH8FLM21DB6PXTmShqAwA1TlfdDXWKJSh0Z+rYzQmdy2oK3Eeyoc
 Q5zuRSiMDMGyeqM94XAn3HqvG4egtHXAUj3KWL+aNZngCJY6osITqBgGU+rgzs3NgAX0u4mg1w4
 5PXoVByfwWOxxH4E76VlaVjMFAz2FwPEoUpYs30s9toisoVkJ4KlupYlA22SCzW2KWk5pwKHbIQ
 /xZ9HlHxMoUu8CllGE/lDDF0FbwiM/q/sLK8R2wThb47CJ/GsxkuKAZWi5AE5Np/SWNHh/pZ8IY
 fLX2aVup5ZiBQDc2AmZRM9eVg/u0dgImAWKc+P/4YtcGBrAigEBj6HKj8V2kRtBG+EsrBWyKF9D
 /nv8P5pZjsunVsKDSrjJv0Kr1sFGXQ/Q8FcF3OxszEpivyHhPxovi6pYCft4M92jRz/UA6NZHpT
 UCSjEiD9xgK00NmaV4A==
X-Proofpoint-ORIG-GUID: RQFofdvskm2ngLNHELteAssIj8ga0lwR
X-Proofpoint-GUID: RQFofdvskm2ngLNHELteAssIj8ga0lwR
X-Authority-Analysis: v=2.4 cv=c4Q+0h9l c=1 sm=1 tr=0 ts=6b323310 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=aFP7GWwWHmmEnuEyIeo+8g==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=iizx2KXcjYw1-ovLOTgA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzOCBTYWx0ZWRfX2qqM9TzTX8fD
 Ah/yloP7r3xtWp5B+QrsECvVOI+Zh9FnZIn1K6Uv2bm6l+Ug0oEucT1QRdxEFjVvRXYVRlM0Qqw
 eOLBuLrLiyvjPU/3OFPdzYmAxmXflMI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612280038

qcom_iommu_init_domain() returns early once a domain has been set up,
which also skips programming the context banks and updating
ctx->domain. When a device returns to a paging domain it used before,
for example to its DMA default domain after iommu_detach_device() of an
unmanaged domain, its context banks keep translating through the page
tables of the previous domain, and faults are reported to that domain,
even after it has been freed. If the identity domain was attached in
between, translation stays disabled.

Allocate the page tables only on the first attach, and program the
context banks of the attaching device every time. Keep the early return
for a domain set up for another device or IOMMU instance.

The previous domain uses the same ASIDs, so invalidate the TLB before
turning translation on. Set ctx->domain before translation is
turned on as well, since a fault can be raised from then on. Do not free
the page tables if programming the context banks again fails, as the
domain is still in use.

Fixes: 0ae349a0f33f ("iommu/qcom: Add qcom_iommu")
Signed-off-by: Yijie Yang <yijie.yang@oss.qualcomm.com>
---
Program the context banks whenever a device attaches, not only the first
time a domain is set up.
---
Changes in v2:
- Keep the page tables and the domain's IOMMU when programming the context
  banks again fails (Sashiko)
- Invalidate the TLB on every attach, before translation is turned on
- Set ctx->domain before translation is turned on
- Write pgtbl_ops only on the first attach (Sashiko)
- Describe the identity domain case in the commit message
- Link to v1: https://patch.msgid.link/20261224-qcom-iommu-reattach-v1-1-1b0459c6c65d@oss.qualcomm.com
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 28 ++++++++++++++++++++++------
 1 file changed, 22 insertions(+), 6 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 7ecbf659c626..e194bca6c657 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -223,12 +223,20 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 	struct iommu_fwspec *fwspec = dev_iommu_fwspec_get(dev);
 	struct io_pgtable_ops *pgtbl_ops;
 	struct io_pgtable_cfg pgtbl_cfg;
+	bool new_domain;
 	int i, ret = 0;
 	u32 reg;
 
 	mutex_lock(&qcom_domain->init_mutex);
-	if (qcom_domain->iommu)
-		goto out_unlock;
+	new_domain = !qcom_domain->iommu;
+	if (!new_domain) {
+		if (qcom_domain->iommu != qcom_iommu ||
+		    qcom_domain->fwspec != fwspec)
+			goto out_unlock;
+
+		pgtbl_cfg = io_pgtable_ops_to_pgtable(qcom_domain->pgtbl_ops)->cfg;
+		goto program_ctx;
+	}
 
 	pgtbl_cfg = (struct io_pgtable_cfg) {
 		.pgsize_bitmap	= domain->pgsize_bitmap,
@@ -251,6 +259,7 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 	domain->geometry.aperture_end = (1ULL << pgtbl_cfg.ias) - 1;
 	domain->geometry.force_aperture = true;
 
+program_ctx:
 	for (i = 0; i < fwspec->num_ids; i++) {
 		struct qcom_iommu_ctx *ctx = to_ctx(qcom_domain, fwspec->ids[i]);
 
@@ -303,20 +312,27 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 		if (IS_ENABLED(CONFIG_CPU_BIG_ENDIAN))
 			reg |= ARM_SMMU_SCTLR_E;
 
-		iommu_writel(ctx, ARM_SMMU_CB_SCTLR, reg);
+		/* The previous domain used the same ASIDs */
+		qcom_iommu_tlb_inv_context(qcom_domain);
 
+		/* A fault can be raised as soon as translation is on */
 		ctx->domain = domain;
+
+		iommu_writel(ctx, ARM_SMMU_CB_SCTLR, reg);
 	}
 
 	/* Publish page table ops for map/unmap */
-	qcom_domain->pgtbl_ops = pgtbl_ops;
+	if (new_domain)
+		qcom_domain->pgtbl_ops = pgtbl_ops;
 
 	mutex_unlock(&qcom_domain->init_mutex);
 
 	return 0;
 out_clear_iommu:
-	free_io_pgtable_ops(pgtbl_ops);
-	qcom_domain->iommu = NULL;
+	if (new_domain) {
+		free_io_pgtable_ops(pgtbl_ops);
+		qcom_domain->iommu = NULL;
+	}
 out_unlock:
 	mutex_unlock(&qcom_domain->init_mutex);
 	return ret;

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261224-qcom-iommu-reattach-95aca650a078

Best regards,
--  
Yijie Yang <yijie.yang@oss.qualcomm.com>

