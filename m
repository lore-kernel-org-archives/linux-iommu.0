Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985093;
	b=Nf6cIs/CvhP5THXC0s+LeesSzMWjnxJqU5+plsufx4e9Q/1UCEBWG55OMWPgQz4itQ2W
	 34RykKPIQzZd6o+MhkW8dnoPkH+5plP4b1viyPu2hhJ0q21cdnMmSiU4aTbFYEjeBlXvs
	 Va/21/CMRxL0qLwxucVBOhsTE0mEBWdXe9IeceD3wxKXDU5+DAOKSJLCqRePwu+VtONxE
	 6aU8qR+9gZpC++vbT8FXNjM1gyOPYD2fL7I7FoqWml5XCyoG0Qufu5VqWajXQQ8nopSE5
	 NmPjB661+Gqfyf66Ng5hBCrixwSnhHKvOVz/huxUnJmD0VwLs5IA4Xm3FYUs+eRgF+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985093;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=GdItxLZiT+3TZOjdY2TcYKq8cyNObVtdU9Su1yDVgaQ=;
	b=OarVY2bYNF2I4wWniGfYs1PXh0gfGpPm88X/4K5r0S0VrzAQCOv8kiGwq+AdgtEKdCGF
	 Vs7Di3WcyhwhXEpuxsS5xm15s/WG/LogtJaHaOjKHSeNHPAUVK2JDsw7uAI0oY5hfQXcO
	 9jHyVUR9ulT3nZpe+haRHOl8MkBcbK+v8g2JVQC2n6E2ydxb3vH6riGg/H2GLJFO592ot
	 WSXdwDMC/QqfsMj6y5D9Ctg3zIJ22OMNdLgibQf3MJ1QYg4M33Hout6U00Y6J1CEMuI/3
	 ZdbrRbyi2Pt/8l99me6XJ6V/8fRgnoHumVOnEHQOkHxm0iwkyJ8mRKlldHflmBESF2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RobAygSb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b5OrLBd2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4413606A337
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 00:18:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4413606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RobAygSb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b5OrLBd2
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKaIqq1308950
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 00:18:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GdItxLZiT+3TZOjdY2TcYKq8cyNObVtdU9Su1yDVgaQ=; b=RobAygSb8DzljPGH
	s9FT8FWq0A0jodd2+M+xw/vARTysKXRrwpY3c877SuWdj22CCj6b8eaM9shCGWPF
	SDDh3FDsEFoGunxAglep6CgilUNdJY+59/vOg8yczCE1L2DkMnAIfxcjpKCjgukt
	5sGTiFuEQzHbVd4Ch3lsoeGJfavn7foCkLihXPgLFz6NYtcxopBC4ic5NXHe75gD
	hdkI2hLMns/8WjHT6GLv7iEimJq4rngla0NlORLk4/kNEPbEGRN34MzMehlHzXPt
	wXovhA0Bg8cVk5EJ6L80z+mVpcZhfUGSlcgHZq4beM/LnvxE0BKKGRjrTMlT5CQw
	MnUXKg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqm1tkfjn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 00:18:11 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94c91069873so239499585a.2
        for <iommu@lists.linux.dev>; Tue, 22 Dec 2026 16:18:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985091; x=1798589891; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GdItxLZiT+3TZOjdY2TcYKq8cyNObVtdU9Su1yDVgaQ=;
        b=b5OrLBd2LHt03nOyY3unLHle/HaRELfQ6TUEY5Q9nS0IIPKvbsoa/huIhkqTCAzWVs
         PX4qMHlRRUBs9CtwQYHb0KuEcY6bjeyQsiw8HYwUqJdn19xvUeSoWLx0DTUWf6k4UIbc
         +kE2bx2jMkxCx4dAn981iWs83+nQcUsQlvduA56cPNs9NDQGFvrSTW6fHa4EUvJO2NXw
         nNW3/jtk8VfANwokDvdzZXD6z4RGZQUy9PG4/jbN0UVWM1mUpmwthZtEmHqCJhdWckiK
         zzGBAn4SBIahwqNp4cWYLKnZoy9HdZj+39coy5Adp9uIhvtBcFiWVu7+Gk97Qn/8qO8D
         rVpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985091; x=1798589891;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GdItxLZiT+3TZOjdY2TcYKq8cyNObVtdU9Su1yDVgaQ=;
        b=NgOyc7jMzy59FcoUgtvysPlbJrjPuK5XkKfYsvcvpmcPKHbV0Zp/SaeunEfXv+qHAY
         eGNbLa7YJt9yBKxft3boz8mFFB2LhzTDiyPeA7DGfi2nCZ9UmvsG5VD1GQqtHqZ7WU08
         T8CIgJDrVenMPz/LeNnwjCRquQlNI9Mac1P6gq6HxDE+8FS2YUn7YVGpeYEiPIL6kRDW
         pga0ThFwLkTlxYqLbg0l0avQQAKnoeUgu7yNXsMUhRALqy/PfL8GCiAVbK5Z+/ol92TL
         FDqrtls/IQRGpHXXPcvdZvqhNCT5cXnZ4Wg1BvQCqZpkV5BF+KBHVx1252NIVRSo8FLD
         18PQ==
X-Gm-Message-State: AB4q+uE54POyU57BFin4kxA/hOfbbLqKXzn7MX3nGeqedIeNql3pnyIv
	/Lu//UHWCQHZGcuh+YE/cipvIxez3/eBG6bEThH1QzS5n041/InGQIE7AhdMS58AkFvSBQX0u92
	9OrC5zroxHmJHL5UQIw6B/hZ1IZfvYgP1HdZ4OUlEZrGQx0dTTSgCovJsHA==
X-Gm-Gg: AZFdTZdGoAWk5Q7cSxU/XfdzctgfJQqzhPpGXOgoqbFUKS0AXvxr9twBcJ4brU6Tc6K
	VZDxQqlyN+yeh1hWKFAcRgnFFXDXE2TDDLLCasZw4YI/6Po/POSpfGM0IyrFBzYSUlaLJ7FA9oB
	NjbKLSxd3woMeXyogs9pBTHtjXLm+/ww/gE5kmgeY7Ub1ydxk1GBpSD9MQ5J07u/a3RwzwmDKz2
	+EX9glkjKCZUkRgWpneuSnqzAIZFu4M9ZwgofpB+/nD8UNDoSWRFT2AgsWVk+mv0JOXdaIrgea3
	qq+SP31junFrO7cK/lzbiZvrFNN8wc/I+PRYmak25SyH/yB59ooajJsphKZ/kjLU0MayKaSapUG
	Uq9x65QMZRmesl42D68cRof1yeOUpj3JBCbA/4Tf/oXG6igNgUU1dyw/QLHEVYOfnZxa+nbTA4c
	6zlH29xfvM/xoT8e932OIAtHBRV/Owb9grhYb3QqVCl2giBrDc+7XAPc8LciScTWZRKWia87vC
X-Received: by 2002:a05:620a:40cf:b0:949:7502:697 with SMTP id af79cd13be357-9562d1827f7mr716922485a.63.1797985090586;
        Tue, 22 Dec 2026 16:18:10 -0800 (PST)
X-Received: by 2002:a05:620a:40cf:b0:949:7502:697 with SMTP id af79cd13be357-9562d1827f7mr716918085a.63.1797985090064;
        Tue, 22 Dec 2026 16:18:10 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.18.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:18:07 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:17:08 +0200
Subject: [PATCH v3 14/19] iommu/qcom: allow faulting transactions to
 terminate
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
Message-Id: <20261223-msm8974-iommu-upstream-v3-14-4a3c5e71e61f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2254;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ZjgsZMLFfAJ4pgfwF44SfuM1k/7Apfvf1OCPCljgMPg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxMEdMLQsKBDLYVdImz3kDphHinJD9OdFEWAC
 ca7GVMx5KiJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysTBAAKCRCLPIo+Aiko
 1ZSgB/94zVNJB/iIoSKWQh1rAsGPg8YEofJnERmIxD6d/anKs+hsQh+LYU4OstQielBN3MLwG3b
 /Jhq10GiwUl5wnZ6h9KLXeUkNBYFHT7TvnHZZ6jLPaoCKJEZLB7FikUlDxMLc/984KpCdDJQbwv
 prQ/wqv3DJHYHVrebp08oSbMxJotPgItFraQCJ8bJHxNwhBMRVYu3brwYoEhoksfYfnertJSLrF
 Z+1K9/HKrQHRP2WaGJML3UFcwQWPiVh4QUkiee7pdMm3ax2oAeYfv6mLQB2zmbi5UhFFKn5iPJq
 GFjprr4l+5LOjjvTax11/S2hupaI759z9I881dtoYv4CSnE6
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfXxdhbB7kmzhsG
 P8KZRMpdClYDCHT8QZp9fTFM0lFwlfNYjypJdb8kj3rYyzXXmUNoVe18WzGfT3f6T8WkiFLkX4a
 P00gcGPnLvGQ3CXccPwRfVjdNb5v7is=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfXzH9f+VYey6zl
 xbLBnEGbTp+hqrz/GQkZxklFJyoMZOu2wsAjFmhMwOlYLA2QKKMjCP2KgV+ZmTldA24dmQATIKm
 5cHWddlCUcjpbouzRgJ+EOn5ncTZd2SIj4vJ235fXP9/53MEhA5Hv5Gl4+2aR6aw085hb4sJbx6
 t42jqndEdl/9dZcMiNCc4tjfcHoZcRAKjEBzDJEfvm/aauoIkcozx7V6kcDCiON5JNfTBAWtDCu
 95uwU1HZFyizDHipydIy4t9NSnNVtBCR0EqMmHu8w+4Oc7ffvs+9/kgn2EUR8QC1fbzv57yPt3v
 1BYcPzeDCGy1LptjT2tBYdK68w7+RJUTbdM6KtgTAwNs5rSMlEFTiK/QgV5GeDRkUogqi2uGjGB
 itgOMCWwRfJ97l8TrvkR88FuAQAjIbCelinJCrESHwaFqRNMlnYtrDxyePEnxjSAIsg86xCJCML
 4OXh9+zaGpIi5amtkKQ==
X-Authority-Analysis: v=2.4 cv=FpuQbGrq c=1 sm=1 tr=0 ts=6b2b1343 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=HrhGixQSWnQlPW_KxSEA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: uWlV_2VFJuD2q9b3Z440RMdnwFgA45f0
X-Proofpoint-ORIG-GUID: uWlV_2VFJuD2q9b3Z440RMdnwFgA45f0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 adultscore=0 malwarescore=0
 spamscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230000

Context banks are programmed with SCTLR.CFCFG, which selects the stall
model: rather than terminating, a faulting transaction is held pending a
write to CB_RESUME. Held transactions stop the micro-MMU draining, and
anything that waits for the front-end to quiesce - the halt handshake, and
TLBSYNC - waits on exactly that.

Not every instance wants the stall model, and some cannot tolerate it.
Add a per-instance no_stall flag that clears CFCFG so faults terminate
instead. CFRE and CFIE are untouched, so faults are still reported
through the existing interrupt handler; only the stall goes away.
Writing CB_RESUME without a stalled transaction is not allowed, so make
the handler write it only if FSR.SS reports one.

No instance sets the flag yet.

Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index af4159ff0d99..011d9ce408aa 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -61,6 +61,8 @@ struct qcom_iommu_cfg {
 	bool				 ctx_restore;
 	/* the micro-MMU must be halted while its registers are programmed */
 	bool				 halt;
+	/* faulting transactions must terminate rather than stall */
+	bool				 no_stall;
 };
 
 struct qcom_iommu_dev {
@@ -252,7 +254,8 @@ static irqreturn_t qcom_iommu_handle_fault(struct qcom_iommu_ctx *ctx)
 	}
 
 	iommu_writel(ctx, ARM_SMMU_CB_FSR, fsr);
-	iommu_writel(ctx, ARM_SMMU_CB_RESUME, ARM_SMMU_RESUME_TERMINATE);
+	if (fsr & ARM_SMMU_CB_FSR_SS)
+		iommu_writel(ctx, ARM_SMMU_CB_RESUME, ARM_SMMU_RESUME_TERMINATE);
 
 	return IRQ_HANDLED;
 }
@@ -447,6 +450,9 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 		if (qcom_iommu->cfg && qcom_iommu->cfg->no_afe)
 			reg &= ~ARM_SMMU_SCTLR_AFE;
 
+		if (qcom_iommu->cfg && qcom_iommu->cfg->no_stall)
+			reg &= ~ARM_SMMU_SCTLR_CFCFG;
+
 		ctx->sctlr = reg;
 
 		qcom_iommu_program_ctx(qcom_iommu, ctx);

-- 
2.47.3

