Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985096;
	b=RCnzmHGu+X+PKtbuQZWRNgobk8vVKlU174ZwxR1g+8kKjXRN8YiH1GeRvNdkrJk80+rd
	 rPbQbwHbpzDnNOqfz9sTX5FQLRt8lPrCxPhi3rpWj2iNbOOTDGnDkTaTqBKWKqLvN7PXF
	 /5NZAhvnug9ZheSgW07hs+baMEK+0vk+J0jK9K8g0tPv7cT3gGkcIRNdkm3orypzTc1nE
	 gDjru1Y288XkCHUSYSrPJKrfeYwff25KTdxsmmfqYKC+CrIFNYAOMMDQvOL2ERGGOcMr3
	 owJ22Sds+AyNAMkzqKcA2wzZJyHR5An9eQrmGt8UOD+/QpeZfusYxf+zW0vzX5W5RpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985096;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZVoHd89hjBwc52FQ06LqMc7l/49asUmfqsvlEwh1SHA=;
	b=c6tgVTXq94VgQp6fxSHpDL0odE099YHWg0jDz+bqcIEs5+obe75iqQBqn4mtKM6QzzL7
	 EJmuzb9mXkdEUjt0norUz5cCWeHx7LZkffyyFsU7jLixVdVlhqgwtApzUtcWlyUTHMDxd
	 Iw0/0FxHmZEI4m5wn9Rr5h+yJ/T9FDkZjT+dyZT2JKuBt9J7vB1Ns86gDkJXmscQKcZCc
	 9amd/9IY/X8eLqEKcKx3zubWXihnCuNlh7Tq7GY3015glOa37uxFD7UzZHZ5hpCWfao9t
	 QB/WoXz8DiWAuFS6PQaTI8lNn6MbovUaSfoeXrTZLa54i7drnh7Xejxxyr83y+LsvcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BRa4L+s3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XCvN1BVi;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56661606A337
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 00:18:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56661606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BRa4L+s3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XCvN1BVi
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKaO8u666431
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 00:18:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZVoHd89hjBwc52FQ06LqMc7l/49asUmfqsvlEwh1SHA=; b=BRa4L+s3kQVIUpeX
	NX7yCG3iJKEig7/T4h9jzG0Aju/tqhtAKqUs1a+ipIqXdOI7YKrySf4DrtDJ38Am
	DtZNpGrpShtpq47+CwuB/guefnXLA201V8IKxzys0aaY8RngpoXDxI/T4DywDSU6
	DFDFSmjEe8GPSm965qowwmfSQb5LmokWdhcgbWCu70v2t+/iT2zmNLx6kvv/f9Tz
	eLAsn37T5nMzUxXRYnIsnG2Hb8QJ1HUlEiVmHtMB3DRSsbQLgQKcgx53xOBZzBZo
	pvBoMT5HCCJuzIT/adBFgXU2WCOB+A/fD0h8VPuqTrs5CBpsLh+tmf6aaBABhFXH
	meK9fw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpww2rgy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 00:18:15 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9545d18b186so350379685a.2
        for <iommu@lists.linux.dev>; Tue, 22 Dec 2026 16:18:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985095; x=1798589895; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZVoHd89hjBwc52FQ06LqMc7l/49asUmfqsvlEwh1SHA=;
        b=XCvN1BViSHayh/XhuhrDatIpP/xYyPgpFabv545/6iSUl5Sjw2HWQzKDtbEa1mPAdP
         qE/dHV1H2QA+T3nMpxNaIojKijyhIXnBmdtgO83VdziljDTYq5LUGcolXD5dpPx5hSta
         aZNL31stHWnxmpXqM5EuLBIc3W2vcBd/02Mt7zqGjQY8dkTGHJMRvjFyFiE06jQfCkA8
         Uat1VVKNB2RcdK/BD4q2mGNEKVxYW50BaTR0BAwjrpcGDEAYKfCwp+9+XLqihGTXo/bq
         qMASnGXK6X/a9jEW4QL/vDgT/j9YKOjm7J3grul1RTMbHU7Oaww6rbou3Q4dKbRsND3G
         8r/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985095; x=1798589895;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZVoHd89hjBwc52FQ06LqMc7l/49asUmfqsvlEwh1SHA=;
        b=HfJpYrqIU0O7eu5d6TTBn+Yp7nStKVXjf5vP+STrE+nSZuQ3oGL0Mb6iw3LodN+FSn
         M1EqmslsRsfigBd+mYXkQMzjvqeuuF8AimWMiAaRrvotjItPVIKyf2SNiXWNy463oTw+
         tVGn4qEznt7lnmBEGI+nHrcRAYLP8aE7dXwbAhny8wRl+Pf5+C7nv3ehXxQSxJBnMmHT
         rHC0htQNUGoCS94txhCFXPPUleWBBfEWPz1vFuJHVMrGyVCmyOp6+hEhaBgZFC9f5dlZ
         vhPOSVmDOLvJ+FIWXCgbm1Jk5MrxLdDo7nXc37TgE07laN7JKe9WKW3vBuZwK9opFtNd
         0S9g==
X-Gm-Message-State: AB4q+uGUXWKYiyLpmksS12m7rzgw59zEq/3kSzRxSTGjCoz3ZH7FTS9s
	dDsCDeAtf5FCSwCS4o5DhPOPZTAqni14hHd3+Cebi0PC4hND/iiyOBUiPBDA/kRrgGpfjUnx+NL
	7OHZcG+gF57CTjWDz6pc1Q6fDBqk1lGjYl8AKy6Zd6c9A2FtDGNA6NCFuMQ==
X-Gm-Gg: AZFdTZe7AA5ZOM42oXdvKEN6aPYucnMmAayJHPxiuok6yVhCeasO7BOmmLMJYrdmPxh
	migk9UdREwQCSipmjCk8KsYsPKrnA17QUfTaqWKlgAfDpc58h1w1imr9OgrA/gK7gVvIlgcncJn
	CEGxH46Jxkx6jklbrrJMUsUdCINBpY0CmwNKQFi/tAfK3ddrUguAxRnMpAGSLqhetQBszpG2m1S
	VZ3lpARCGbG+rWtUcKd0hoL2CB5CZXEOTNYzsqUPwPtaLuu00v3vQTkq5aUwNIO0UN9XUhdVimO
	4S5zl7nZumr5rrZp7oeyjsPxcEf8kpxcmZDqT7tisPgcz/ZJBqurPpcmiH6X+gU++lHYkrSyqBv
	z8YlbsX63chljZOXvoTCxppDDHJdSP+f+BAxHYhpG1uD4GX4D1J0T2Gvap5NPUAD13JR3gbABMI
	E4Ngb8Q58u+jhivcCc+E7qjOYl70S0u3/janfEnqFRfEL4BSZHjI9PFxKo/JNlcdQgKDxyeWSi
X-Received: by 2002:a05:620a:371a:b0:952:cfc4:e527 with SMTP id af79cd13be357-9562b937556mr724404485a.61.1797985094810;
        Tue, 22 Dec 2026 16:18:14 -0800 (PST)
X-Received: by 2002:a05:620a:371a:b0:952:cfc4:e527 with SMTP id af79cd13be357-9562b937556mr724398785a.61.1797985094283;
        Tue, 22 Dec 2026 16:18:14 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.18.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:18:11 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:17:09 +0200
Subject: [PATCH v3 15/19] iommu/qcom: program BFP (prefetch) settings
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261223-msm8974-iommu-upstream-v3-15-4a3c5e71e61f@oss.qualcomm.com>
References: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
In-Reply-To: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Alex Williamson <alex@shazbot.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Luca Weiss <luca.weiss@fairphone.com>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        =?utf-8?q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2350;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=mtqBXV3p/lfjkpsYPpPNzfOWiBDjNWJMSElUgDOjeJg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxMFia5BM4Y9ZF2BkPl0dqQamKmA1QWHutZEr
 w1neq33W2CJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysTBQAKCRCLPIo+Aiko
 1RkUB/4lgnAzMyei7GAHQqTChVGHAZtUvVh5mA1DDgNdHZ29kpWdKJu9OAGthsZvdpNik7EPA/o
 g7Nxva5+xaCUhZEjRNTl9bCaAgG+x/Y23I2RjzJ1pwXyc+bZM/6bfaMOkEKEobB8llWSVUU85Vl
 O2gYrEN8L9F/KaufS7EV+6DqN8lsSTwdZxwPcWsdWEaf4Y5sxONxugCYkQE8tjmj/e3vhhWXVGF
 tjIomNbYzCpSejZofPw/tbzYFxMr3P8gALx+sDLfi0xjUq+uZr8n05UADT/Gk4IxUix/NIUFVSx
 CY0KvWoKy9yFsskoKnpKMK/FVvdgurZKt1bOUQQ3E4haD3mO
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=PZxqFShd c=1 sm=1 tr=0 ts=6b2b1347 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=EvwcIIbpTKIbZiPouOIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: QfVfOMSNtrglAbt-i26TC2PXj6OxzxjT
X-Proofpoint-ORIG-GUID: QfVfOMSNtrglAbt-i26TC2PXj6OxzxjT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfXxBSuQrdOzoiM
 RviXa7mUhAXXCcQVM6HIPNP0N9pkvjgLPdleH9gxf8nmk3NsyT/tM4xoy0sjrLunEhHtIo9f/lN
 qpcUUMaSC9HN97ul5DTtGy3nykbRseE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX0iP2uNn2r1J9
 FSqyHGcy185qwk34ahUA7/28yt1DGWi+IGFqZGJ7sC5qc9M/zK8hlStktp+PbSoP8t7jyU/vD54
 tz2sEmdJiHvw6JJmEEEbvBDZbAoYoumYG5VEpCwj5ZP/CVQlsBnR8qK8jJPlMjpMIFhsJ2mHABw
 WE88k3c/IHY8yq6hYNT/9zShJbRX8Rfb+KpDkd1dTAyCrl8ZqZLR2gt/jMV9LmWNpapMV6jssTF
 3DFi9PIDPiN61zx56BewiBzQQEsl0pbiFTp+gxRj+j5BHgRUEBbkIWDUHAPsAZZiTuZlL31D4TR
 mqd8QQJq+cUzdLyVVosvQGXL6wtpMYVWwos/b1KDs8/NqH6OG9ScMVNrUUoZLQ4PbSE+WoF876+
 KKLByRRt+4QjwUgZPuLBSdwcxU+twpI/8wvwrRNbQXEH1ZVg7tIZT9Ua9XkGUyv27YHPOP8svU1
 jJu7ceu5Qu50OzBYm5A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230000

MSM8974 QSMMU instances require additional programming of the prefetch
settings in the instance-specific space, with the tables being specific
to a particular instance (rather than the SoC). Implement support for
programming BFB tables.

Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 011d9ce408aa..09742d3e3afc 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -52,6 +52,11 @@ enum qcom_iommu_clk {
 
 struct qcom_iommu_ctx;
 
+struct qcom_iommu_bfb_reg {
+	u32			 offset;
+	u32			 value;
+};
+
 /* Per-instance configuration, absent on msm8916-style instances */
 struct qcom_iommu_cfg {
 	enum io_pgtable_fmt		 fmt;
@@ -63,6 +68,8 @@ struct qcom_iommu_cfg {
 	bool				 halt;
 	/* faulting transactions must terminate rather than stall */
 	bool				 no_stall;
+	const struct qcom_iommu_bfb_reg	*bfb;
+	unsigned int			 num_bfb;
 };
 
 struct qcom_iommu_dev {
@@ -274,6 +281,25 @@ static irqreturn_t qcom_iommu_fault(int irq, void *dev)
 	return ret;
 }
 
+static void qcom_iommu_bfb_setup(struct qcom_iommu_dev *qcom_iommu)
+{
+	const struct qcom_iommu_cfg *cfg = qcom_iommu->cfg;
+	unsigned int i;
+
+	if (!cfg)
+		return;
+
+	/* The BFB registers sit in the implementation-defined space */
+	for (i = 0; i < cfg->num_bfb; i++) {
+		if (WARN_ON_ONCE(cfg->bfb[i].offset >= SZ_4K))
+			continue;
+
+		writel_relaxed(cfg->bfb[i].value,
+			       qcom_iommu->global_base + QCOM_IOMMU_IMPL_DEF +
+			       cfg->bfb[i].offset);
+	}
+}
+
 /*
  * Halting the micro-MMU quiesces the translation front-end: it stops new
  * client transactions being accepted and waits for the outstanding ones to
@@ -1109,6 +1135,8 @@ static int __maybe_unused qcom_iommu_resume(struct device *dev)
 		}
 	}
 
+	qcom_iommu_bfb_setup(qcom_iommu);
+
 	if (qcom_iommu->cfg && qcom_iommu->cfg->ctx_restore) {
 		/* Restore context banks lost over power collapse */
 		mutex_lock(&qcom_iommu->cb_lock);

-- 
2.47.3

