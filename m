Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680964;
	b=0OBJ0YkAuuwxRD6zQKpWZPTqzQ9GymnwwIgOUDgS2eYVjR7WR6AftvRjd8wfRfZ9lv3c
	 cBC5xxdXKAwLia/+ZavH2jBhNyGv6P517MJEFVqKdzQul5BlJCzwdG6eHW/b7hvbEwopS
	 spePIPBVzAkMky/lgVSD3ILjVdHZM9ixgs9BcVt1UZahEYWWVb5dUome+ALBgFmz8yLjQ
	 IbzYVEXwqLbIUnta7bxgEOM+y1uBW1E0RShIrJCUkpSnZ8RO/+R1KdjdNiSmonirggezS
	 hUTYkt4rRIsRcqt5TNMgwY56XKNVIJxW04J62hdVHfwYPw3LCWB+z/OzEgZMydgTsVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680964;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9I9sWMH1Px3GeYIT2K1YQMxAl2wAJe5JNIoXRkRWQ7c=;
	b=TY15gmgR94GQ7suXTa4/elCmL848MDYYb+aR9SL/Bsfgo38sVGAeIQQeO9AFJCQXqDju
	 7Pg12FbJlBX+sJmmU41G+Djecte1qTn0R9XOvoxLXJYdG6hyaA1ciYKS6cd9OTg1MJPjr
	 MfL8A+ALB9qNZlT3ERDYzD6kApLij6h/Qzlw4WtKWm1Kth3/9Z9+AVVHhJghMlIL+kam4
	 OH0GEVEnk+kTnEtAYctr3uUnkyn9J5Ml3cfIh6VfPE+JMygMeqtNgMNXBrk/bTI3XfseK
	 XlF1lqumXZZHUyGKlMwUYw8s1Ox8nt6ogR3ODq4eR2UCHLes6BwyAndCRiz5QtAKelg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EGqmShMl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BG4qdR4V;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4824F606A334
	for <iommu@lists.linux.dev>; Sat, 19 Dec 2026 11:49:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4824F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EGqmShMl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BG4qdR4V
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6vt0N2722310
	for <iommu@lists.linux.dev>; Sat, 19 Dec 2026 11:49:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9I9sWMH1Px3GeYIT2K1YQMxAl2wAJe5JNIoXRkRWQ7c=; b=EGqmShMlh7XIcAJC
	qHxPlmF6NedP//KKH4o5DsT0Usn02Pf8VUqRsUdGMpDEHbBG0CRGMaK4/b3YWIRA
	bzxpbmRTgwdFvSUAc5swZN1UiF2p4Fwu2Q0xPr0kYXEK+32nE896EFqWIBdR7D6r
	+N7A+dyM9M31EbMcdBgeCZWhiPAoZXcpPlIxWKWLUTISQTdinCkUgSkNrYnotZiG
	FXPngAW4ChNatewmgkaZTq8qPZqxJYPl14XPcWtgBY9TE7RoRhOP83MehQX1EqJ7
	moGa6Tp9QEXYS5RBJvRdzqWXAKeoGTlNewSZV2uhQaan+Q7ltaq2a4IrfrWTL9at
	Fy+slA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnjpf8qnx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Sat, 19 Dec 2026 11:49:23 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-949b0d322fbso454992085a.3
        for <iommu@lists.linux.dev>; Sat, 19 Dec 2026 03:49:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680962; x=1798285762; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9I9sWMH1Px3GeYIT2K1YQMxAl2wAJe5JNIoXRkRWQ7c=;
        b=BG4qdR4VjdTikb4zecdN0ky6G2uJbYD+uOl6x+YHCNbHsn2oP0r+XH7R9NOrAOkKL2
         Gzp9uBDAZTAIVHjhO/3Bwl2aMHWmBm7jLPNKZ2txd6DLOXL6q1x/Rjd+C+n9CdVOIf33
         i4tR3t0QbMchAFIRffzeWPvKF14slr7XepF6Q27Gb5qo9QgeZEGldFIHJ4dl1/VzdqMM
         k1E3TQOe3JIrBZhs/kctVegkFs+Yv9ZBLJYn4v86aHp4abTCnc/ko6ibSbQQ9dMUkbOq
         tRWrGH+tGYCRJGxP8hlfH5Qhdf3nuIp5J/duSwYU/E2CGnMLpuaPvBm/8V99R1/7/l+Z
         0XDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680962; x=1798285762;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9I9sWMH1Px3GeYIT2K1YQMxAl2wAJe5JNIoXRkRWQ7c=;
        b=ixzVhf0IqoCqOQ8Sugw+q9eYHRbNZyHGb0gg7DuSiTJeWaOsnMe7euE8wj1Z9W0f/q
         UijxI8U2DSSX6AYXSj8KgTgMEORstFgu98lT4BjpTfHVxujR61J8neMvOsMSlWQxmOse
         bDuGOl22125GAppmASYoMyEZocU9yNEaQq2MnXrR+ceAft0tg6ZyAH3dFfX5rMyarsB4
         d7EaQJDTjj7gTLZl1Np+OitMaRE15iK8DNZ0E/4fwgI17FpuG3jkHhYhmq1Zj9sVNuSf
         Z3Gy5Gij2l6UBOjq6/qep579gEG012z2ryqdqD1BZw129Aos4qBY2MtxUk9mPiRwX1zp
         nPFA==
X-Gm-Message-State: AB4q+uEDRGkiTdvy9jvyMPShhkjIyjw8NNdApQ/Z6LzyN9Qdd3p5RNct
	9MvhJPnCBXriZM4joCAQG5FVzJaK3t7gOBR84u4/RDsBLxLVOJG99RgMiwK6gC7CXr1kvOyeiE/
	7PxTEvyCVF3N2eKK2yJMhTk4/FkRPeP9a/jFaBWgjJOwSXmVr+zuB1j5hcw==
X-Gm-Gg: AZFdTZfeAbgkhz9A9HCxmh2kWlOZ4njx8wuY5cMZJp0M94XCuVmlc4fPWhwFvTxolin
	RT0KMhL1EMGvXsld2xo1cdooIcZA7OEHtunl8uRXNCcKe2Q38qzNyxLluVfvUKCn3qAFAXvUBHt
	XJqYfGW+UPmFXc6toVyPWm07l38q7XIydtnqvKNe0HYe7kalSNUdPHgBvVTFnJhtvYlJvrFXCoJ
	mmMwKtE/qYY7XP/OFsdw2IrYKJr+1lQhKAf9tqL1TF+DCZe2EGe6twYVyrCCljK2WnqQeZCcDbP
	eU9+zQe8MBr9k6LxBxR+ewNXOQomGok6aZod59eMHzaGQpeuDvY9cWdJpJQvtQBpNnJEV6vaGHG
	JPU7QxsRtUCJHGEmzYuiTLHlnRcMniuX0S8IFBhtN/0SuNPBIZr+/pSH/RzmGbyCoiyMB5rPc/w
	7Da0C0IFWbTGqy3grxKcd/DTfX3Yk35Y+dlAEn7IrncdOHP2ER13RBAZTBXh9MwY/G+OTPJi4f
X-Received: by 2002:a05:620a:4444:b0:94c:a194:bf1 with SMTP id af79cd13be357-9520abe4dcfmr182712185a.23.1797680962469;
        Sat, 19 Dec 2026 03:49:22 -0800 (PST)
X-Received: by 2002:a05:620a:4444:b0:94c:a194:bf1 with SMTP id af79cd13be357-9520abe4dcfmr182708285a.23.1797680961902;
        Sat, 19 Dec 2026 03:49:21 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:19 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:48:54 +0200
Subject: [PATCH v2 07/18] iommu/qcom: extract context bank programming into
 a helper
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
Message-Id: <20261219-msm8974-iommu-upstream-v2-7-12882002dc07@oss.qualcomm.com>
References: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
In-Reply-To: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4309;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ZGElO7PEYO8bMWOXBzhPCzXjZ2LHGJmZNOVM8SA75Ms=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJm8qH+91zIO9DZUpoTkfIJsoix4knZtzaAplk
 t8bRE7v+wyJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZvKgAKCRCLPIo+Aiko
 1XXOCACWaXA46ekl/k3u2mp76TGXY4v5wiNjcySL1yi43tjHsDDhoDJ//rk17kdixLX1MawQjTC
 mmdrioBfIIWtqt/biEBcdoU85mqID/SOgkH4paWFor5I/T59wDagE5w5GdCzzpVPa+GTi5xe9p8
 U6lAQio/QxafHE3F6jCogLAmfhCEGps61irj0dx+Q3myZ06SxjlcfsAxFvtJKLwmrPOtUo5FNjZ
 2CP/Jmx75KpJMd2acQl6dvP/dC2tZjDbsBad84vkOuoIrPrpN8cf0Sd6uZSgAU06iEb8V8zc+vZ
 nyW2dBrJMToo2UVrLK6rVNlB42hCTbN3VIJK7bJMUrMERxJ6
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: 0RDq-xM0A1IU-p6QY1FnEUjshhFrytpj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX5GSjFJk6qXS3
 O/36RQMnUN189CHr0E25OrhTzbxaZ0QtucpROZg2O6xJbDu7sXIHHI+pxLaYUUQfTiqZ8unuJIt
 UZ2pBS4vc6clsfKuSDotN+uKN/DteAs=
X-Proofpoint-GUID: 0RDq-xM0A1IU-p6QY1FnEUjshhFrytpj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX1Ggic5cMVzlI
 iayrisVCJoQ37lXqhVH9m/J4y+32xm5SNRq+WmtHma9MY1POUp39C6bCLBs4qP3N9pbFyl56ceH
 gw/2lgz2dPAIxrgHsAwoJPROypzcoYkddpQBkSNRGK8AAlhQHnHz1e0HYUjHDWOCZs8LK0LvN1y
 s1SztfUHNMANVfGmvYT61WM9dPKbPEmBGcxie9SaE2nWhpHuczrR/sRDp+9ZlAXwEs4QVJ5kRvW
 nXaJqzVwEyFnBvW5LGPqvCIfcAb1HRR8+LbYCXkp0UTCZszhwhxfOorz6HMyjxsCrSJ2S3wF73u
 v7cWyACn/fCiGtALUgxvJp+RE9mROJLPEuQgHBsw5zi1jcpTW1RsvzuLdp2NRS9OTxhhYFS+eaf
 C47Kd4wJscJSkQQdCDAYViwtG1erzYIEI0k7Ccf1AAtlACwMYajt2d1PbvjodVA92MHViWNYYix
 qpncHwGyzszDtAz61ww==
X-Authority-Analysis: v=2.4 cv=J/o/fwnS c=1 sm=1 tr=0 ts=6b266f43 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=GTiPovFEgKA3HYAQ8hUA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 lowpriorityscore=0 impostorscore=0 adultscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046

qcom_iommu_init_domain() programs the context bank registers inline,
with values computed on the spot, so no record of the programmed state
is kept. The MSM8974 QSMMU instances about to be supported sit in MMSS
GDSCs and lose the context bank state whenever the power domain
collapses, which requires the driver to reprogram the banks at runtime
resume.

Stash the computed register values in struct qcom_iommu_ctx and move
the programming sequence into a new qcom_iommu_program_ctx() helper
that can later be replayed from the resume path. No functional change.

Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 66 ++++++++++++++++++++-------------
 1 file changed, 40 insertions(+), 26 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 745750856ae8..2baca66ffc20 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -62,6 +62,11 @@ struct qcom_iommu_ctx {
 	bool			 secured_ctx;
 	u8			 asid;      /* asid and ctx bank # are 1:1 */
 	struct iommu_domain	*domain;
+	/* programmed context bank state */
+	u64			 ttbr0;
+	u32			 tcr[2];
+	u32			 mair[2];
+	u32			 sctlr;
 };
 
 struct qcom_iommu_domain {
@@ -226,6 +231,32 @@ static irqreturn_t qcom_iommu_fault(int irq, void *dev)
 	return ret;
 }
 
+static void qcom_iommu_program_ctx(struct qcom_iommu_dev *qcom_iommu,
+				   struct qcom_iommu_ctx *ctx)
+{
+	/* Disable context bank before programming */
+	iommu_writel(ctx, ARM_SMMU_CB_SCTLR, 0);
+
+	/* Clear context bank fault address fault status registers */
+	iommu_writel(ctx, ARM_SMMU_CB_FAR, 0);
+	iommu_writel(ctx, ARM_SMMU_CB_FSR, ARM_SMMU_CB_FSR_FAULT);
+
+	/* TTBRs */
+	iommu_writeq(ctx, ARM_SMMU_CB_TTBR0, ctx->ttbr0);
+	iommu_writeq(ctx, ARM_SMMU_CB_TTBR1, 0);
+
+	/* TCR */
+	iommu_writel(ctx, ARM_SMMU_CB_TCR2, ctx->tcr[1]);
+	iommu_writel(ctx, ARM_SMMU_CB_TCR, ctx->tcr[0]);
+
+	/* MAIRs (stage-1 only) */
+	iommu_writel(ctx, ARM_SMMU_CB_S1_MAIR0, ctx->mair[0]);
+	iommu_writel(ctx, ARM_SMMU_CB_S1_MAIR1, ctx->mair[1]);
+
+	/* SCTLR */
+	iommu_writel(ctx, ARM_SMMU_CB_SCTLR, ctx->sctlr);
+}
+
 static int qcom_iommu_init_domain(struct iommu_domain *domain,
 				  struct qcom_iommu_dev *qcom_iommu,
 				  struct device *dev)
@@ -280,32 +311,13 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 			continue;
 		}
 
-		/* Disable context bank before programming */
-		iommu_writel(ctx, ARM_SMMU_CB_SCTLR, 0);
+		ctx->ttbr0 = pgtbl_cfg.arm_lpae_s1_cfg.ttbr |
+			     FIELD_PREP(ARM_SMMU_TTBRn_ASID, ctx->asid);
+		ctx->tcr[0] = arm_smmu_lpae_tcr(&pgtbl_cfg) | ARM_SMMU_TCR_EAE;
+		ctx->tcr[1] = arm_smmu_lpae_tcr2(&pgtbl_cfg);
+		ctx->mair[0] = pgtbl_cfg.arm_lpae_s1_cfg.mair;
+		ctx->mair[1] = pgtbl_cfg.arm_lpae_s1_cfg.mair >> 32;
 
-		/* Clear context bank fault address fault status registers */
-		iommu_writel(ctx, ARM_SMMU_CB_FAR, 0);
-		iommu_writel(ctx, ARM_SMMU_CB_FSR, ARM_SMMU_CB_FSR_FAULT);
-
-		/* TTBRs */
-		iommu_writeq(ctx, ARM_SMMU_CB_TTBR0,
-				pgtbl_cfg.arm_lpae_s1_cfg.ttbr |
-				FIELD_PREP(ARM_SMMU_TTBRn_ASID, ctx->asid));
-		iommu_writeq(ctx, ARM_SMMU_CB_TTBR1, 0);
-
-		/* TCR */
-		iommu_writel(ctx, ARM_SMMU_CB_TCR2,
-				arm_smmu_lpae_tcr2(&pgtbl_cfg));
-		iommu_writel(ctx, ARM_SMMU_CB_TCR,
-			     arm_smmu_lpae_tcr(&pgtbl_cfg) | ARM_SMMU_TCR_EAE);
-
-		/* MAIRs (stage-1 only) */
-		iommu_writel(ctx, ARM_SMMU_CB_S1_MAIR0,
-				pgtbl_cfg.arm_lpae_s1_cfg.mair);
-		iommu_writel(ctx, ARM_SMMU_CB_S1_MAIR1,
-				pgtbl_cfg.arm_lpae_s1_cfg.mair >> 32);
-
-		/* SCTLR */
 		reg = ARM_SMMU_SCTLR_CFIE | ARM_SMMU_SCTLR_CFRE |
 		      ARM_SMMU_SCTLR_AFE | ARM_SMMU_SCTLR_TRE |
 		      ARM_SMMU_SCTLR_M | ARM_SMMU_SCTLR_S1_ASIDPNE |
@@ -314,7 +326,9 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 		if (IS_ENABLED(CONFIG_CPU_BIG_ENDIAN))
 			reg |= ARM_SMMU_SCTLR_E;
 
-		iommu_writel(ctx, ARM_SMMU_CB_SCTLR, reg);
+		ctx->sctlr = reg;
+
+		qcom_iommu_program_ctx(qcom_iommu, ctx);
 
 		ctx->domain = domain;
 	}

-- 
2.47.3

