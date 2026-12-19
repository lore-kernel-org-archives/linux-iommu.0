Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680960;
	b=MH86bwUSh0zNEfzH1UfGOBEe2tgrbpV+AOpITlRhT45vGGrVAui/RhsYPnC4CwbhssN6
	 2UoIZMcPp4rexOabytS6dqqr2Tsb8lnIHFoILhWPEYNfc1GajHdEbhpd9ShvJFRT3gwtz
	 0vJs54CzfLvIbypk9q0KMaqGfDdFe5LeuvVanxFbERimmv9VVoVCSh0gH5X50qMSUxEuj
	 9mwRkJ5tlRuVouD+HW7+KrnRhaZl4OpkTHu+hK6dD5IGGB+kpBYN1n1kLjVapLEPzI4AY
	 PxPUb5uJbYmNVMtog3hHToqs3iyUoI1qZSnvXAarngPIT6xUFxypCBul6nBey0LfWog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680960;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vNcmxbJdReg36IX9PI18HwA8chjzTigqs+7aaWYgSeQ=;
	b=kDOpjQD/ORbi6LxHAghv0gNVxNrPIlkQEfQeAs7ap2TJDmrvECh7loboVBAKadMlWL6u
	 1R8m6TNyW3Kg6Z8rBsde0OJ+0CMmgN6CGBqFgAMpZXoyiR8uHNfBfqkr4naA18c9llQur
	 VAsKkfNRRqoFKbd5FNfWDQS9RAaByKaZB6DYhRfQkTI+XiwuqrVTnh6z5KhcmXWBcBBmf
	 NLgEM3S0s172kI156Ap7ne31KZaI1lpLezfQeiKTff9nXpmpIXowEXpgwuzUUA0b0Hgdh
	 QntqfJZpUwAVJ+r8eNKgn8CBxTz1esPVZcCgYgGqDxUHjRSzKCGHXA3QwQxPDf0nWaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O0fifZC+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="fqXkI6w/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D4ED606A334
	for <iommu@lists.linux.dev>; Sat, 19 Dec 2026 11:49:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D4ED606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O0fifZC+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fqXkI6w/
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6u78R3004811
	for <iommu@lists.linux.dev>; Sat, 19 Dec 2026 11:49:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vNcmxbJdReg36IX9PI18HwA8chjzTigqs+7aaWYgSeQ=; b=O0fifZC++krO028T
	js55Ovd03QPl83ZJMsiq7r7e9TJ6cSSyiUmVrWq3xcw+o1/Q8tGJ+dUMWZvXxcpU
	05qxt3cuoNZsj0YojK5kvkk3qZhykpbgQMMjAXjPZwmVIu4fOGojG9Yfo74XumTc
	IEDBSRBG7PQulO6tf8LsVMMYVeFkxJB8Bga1N2ilck4iAu3Cx/YFeDKR/6WcbOzr
	vyQE15nqwa6eKZf5FTZ9rXCoOqq3MjYcOwOeaVBgCZaGyjMM2MqTP2TSNheCtMod
	zsiM86XZ1GTKES9T6Fh6gJcC1GHTz1lTNv+QfDWX6ns3PV1MiT9BG0BWXNIbBEzC
	Ip8wgg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk79rm3k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Sat, 19 Dec 2026 11:49:18 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b075c37d7so676487985a.2
        for <iommu@lists.linux.dev>; Sat, 19 Dec 2026 03:49:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680958; x=1798285758; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vNcmxbJdReg36IX9PI18HwA8chjzTigqs+7aaWYgSeQ=;
        b=fqXkI6w/YdhIzDAexrXF3QB4e4pxoe3xmaezjqmFr2cc0SeofggFAgWWIr58VMPF6f
         zUF7N8Ws1cQP7HfERgEPGa74nKDOXptGgvO77AByWZw6VtV4OrGViSazq0X/SmGjew63
         166p5T5pLfBvef97DqePSsVURTNPEKkgoNBV8kQEt02s2UaUjXmUbajBvNMPEGWXetr+
         REEtlHovPxBqY38I0pmTWaW4YDa61Ue8HcNoGnm+BfwE43QCwqZopMf3oFbVhXtLzXqk
         epflMXLZzE4ZkgRuhonfKsq52t+LlwOfr0o/pTuonATovHsNSBiWiHNuzDatzJm9Q5nC
         GzKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680958; x=1798285758;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vNcmxbJdReg36IX9PI18HwA8chjzTigqs+7aaWYgSeQ=;
        b=WMdXtAE2yaJ2W++QRPczNOYQdIi3xi+LVplyhwc8NztdjfkQW+w4DvGbBZRA86ZHos
         UDP08rJFtw3K7RZM3UeOylcanL2/R7q/slLruVOG6kNNUwO0bvlyV7YTrFhB27uxri8m
         +JbOANKQSA4zCg/MPLo2CsR3Ysk43ZI8YK80/dCqh7xZDHpqYSDU9BZ8aXRRpjuqaLnx
         WRd7O6Z7jEAHoc/NWx9F3UeGYEDQBjeB50rLV1FwYZvJAcVQ2+HaQ2VjiE0FxAE2gIEh
         OXwAl1YB3jfMLzXkQxQ5VLmfGhHAWAFO+Vus/VWtbe/IcoxqSEuqaCKeNvUI1skZnib8
         ELfg==
X-Gm-Message-State: AB4q+uEkPI8gmD9qGvGUXRJYENc4rRNUNZCE8Hd5DCcIFgzIbawMCFex
	hDJhUxXG0o77HffTPcZslcUkZ2MXiVswHsukZF54/Jhd+2pb3dZAvSd3tP+/mnQlgkXsB0UGkir
	CfXlZC/T2RDeDUdocWbYqM5r6hqrrguKxuaYZcgjE4+RF9tKcnmUr4wDBAQ==
X-Gm-Gg: AZFdTZevd6z3KbH7ENU7nLd3U9DePmY5Lfxs3PSkxUqgwJ8C2MGvbqMSRR64j3S+C4U
	NH1YYMhNi5Pf+eBaI6L9MKOHYPOQaitrLVpeFHsq/asqhzaSGxAit7ErrYYrJW7y1nCP7rLD2gI
	vFbitAobJnOOEwuIQezmJR+vaBbjgLFC0fLLnOFb3r2eRNiWXTXXYzFPiM3pa32/G0e8+MVUlBE
	Aft4/2CrNhFAeBSSWwZrbEVAdiD6PtnuZksL7oI2nbjHkLfKDTla7KIBU08uPJ2K1rmA2UEE3ZQ
	xqUwt2pJ2a+Y2Ragqk87RjqI8YerknuXHb4eC0n8SjAFfTehVgmlRDRgv9NPV8lL/2N+R+KwGTz
	A5kYLYTsLvQVDThMa6Tv/KGkAh79d/0vIgijsU0SBMXA3wn0rZ/eIeTRBJPzrKCn/s4/rjHvm9H
	QUhXH1Kyepod/BTYJfV5VQTrd6FatF0P/5Ev3PRRGpPWMkC2TWMFePHiJKZKY2/cLdqmpDDi2x
X-Received: by 2002:a05:620a:458d:b0:945:d852:1618 with SMTP id af79cd13be357-951ddf9395fmr250131185a.70.1797680957931;
        Sat, 19 Dec 2026 03:49:17 -0800 (PST)
X-Received: by 2002:a05:620a:458d:b0:945:d852:1618 with SMTP id af79cd13be357-951ddf9395fmr250127285a.70.1797680957421;
        Sat, 19 Dec 2026 03:49:17 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:16 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:48:52 +0200
Subject: [PATCH v2 05/18] iommu/qcom: don't touch suspended context banks
 from the shared IRQ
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
Message-Id: <20261219-msm8974-iommu-upstream-v2-5-12882002dc07@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2142;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=5VWqUzKKsoPa7CmoPdVNt4rZITetu+uqHvViGSYc47Y=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJm8pfKy+ZONz08YMiMURg12x9iElbeDoQc5/l
 djDmaHl2kCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZvKQAKCRCLPIo+Aiko
 1WiTB/4/aezRdPtBYaZQMB0c0Ap2LhEj3Ym4ab1EwHTEF1MfLdqqnuAU8Bwd59i8tgHyuanwF7n
 gz3TCOD4Zq8LLSxzpcawOGY2RbPHPGF2W566ZvTGiAi9p0qsBgldSFY1l3lbMS3I2r0J67KIHrY
 bsZK91CNf1XARjWJ+hMxFEUa5PT/Ms0jQy0sX7RtnPRpFagDudlIKnjI8YYtSMMxlOcQEKWIVFP
 G6PeCn58Eys7UBStzsbGOlSPMUcdW2RL2VSj+JqdjxkbKarZNN3z0lsvvQX9HgVGvTT95rRSNqT
 LPrebWSbrs4NszNXXqJzr5V0rtGovpjr7iqjbKN/YKY/tdk4
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX5NaMp1hkmChN
 EYPJIfU7kkJmAUgXcYLr8klytDWk/KDaiRhFYU8PU8zSXeerHqo8b2lyUfQo0a+Ndr6X3E2rXbx
 CzDykZYlWngWIknx8LIZ+uRHqPsA9ms=
X-Proofpoint-GUID: brmCIp-N2BGyL7As9i4iBxmnmldOupkk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX5Z9ON1YVmU7P
 yWvvbr3LGp2cQKExZKgiJhuESsXwecd21/XPeaGxBZk/wz5PPzw1gf20YbkYWXX5hGaJXwDlazq
 +gWG9dAJsO0fx3Vw0E/NE3wsC73Hm5BlEN5dw3E1ZKe3rY7g+M98vN1fMq3YsRD3bdN/QNyJUOw
 cAfF5CSlu5L86oNaATPfeMYeI+mLk6p6K3dZQmzJMhiBOiWm967ays37gOdDA8CEfqNvoLqqHIU
 EaZYKzYTB5WoENOGZ25XMS6WPJ/rNeCECopRuSaFnP6vIPDMKqzEVceF1dlfjcr3+iFR5f/XspJ
 a5SLFOJmWcMmZpmGhrH1rtImScU99/Sew+4voEcf+9F3PsYbgSRNWNbZbZYny2z9hY0u4bEDn2n
 QrIs2iYAZF/CpVPAL5w7FEfawKdZ0c23bj5mcHNJniHpIbCNMfeu/1hHFDS70WsYcyhTd4iFDCl
 Gr5W0Du9smPrjQHvnnQ==
X-Authority-Analysis: v=2.4 cv=ULJIjyfy c=1 sm=1 tr=0 ts=6b266f3e cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=Y49DhxChu-t1-W4O9gYA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: brmCIp-N2BGyL7As9i4iBxmnmldOupkk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046

The context fault interrupt is requested with IRQF_SHARED, so the
handler can run because of another device on the same line while the
IOMMU is runtime suspended. It then reads the FSR with the clocks off
and possibly the power domain collapsed, which on Qualcomm platforms
ends in a bus error rather than a harmless read. Nothing orders the
handler against runtime suspend either, so a running handler can also
have the clocks pulled from under it.

Only access the registers while holding a runtime PM reference taken
with pm_runtime_get_if_active(). A suspended IOMMU can't have raised the
interrupt, and holding the reference keeps it from suspending until the
handler is done.

Fixes: 0ae349a0f33f ("iommu/qcom: Add qcom_iommu")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index a54765620d23..8a2f803dc075 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -191,13 +191,18 @@ static const struct iommu_flush_ops qcom_flush_ops = {
 static irqreturn_t qcom_iommu_fault(int irq, void *dev)
 {
 	struct qcom_iommu_ctx *ctx = dev;
+	struct device *iommu_dev = ctx->dev->parent;
+	irqreturn_t ret = IRQ_NONE;
 	u32 fsr, fsynr;
 	u64 iova;
 
+	if (pm_runtime_get_if_active(iommu_dev) <= 0)
+		return IRQ_NONE;
+
 	fsr = iommu_readl(ctx, ARM_SMMU_CB_FSR);
 
 	if (!(fsr & ARM_SMMU_CB_FSR_FAULT))
-		return IRQ_NONE;
+		goto out_put;
 
 	fsynr = iommu_readl(ctx, ARM_SMMU_CB_FSYNR0);
 	iova = iommu_readq(ctx, ARM_SMMU_CB_FAR);
@@ -213,7 +218,12 @@ static irqreturn_t qcom_iommu_fault(int irq, void *dev)
 	iommu_writel(ctx, ARM_SMMU_CB_FSR, fsr);
 	iommu_writel(ctx, ARM_SMMU_CB_RESUME, ARM_SMMU_RESUME_TERMINATE);
 
-	return IRQ_HANDLED;
+	ret = IRQ_HANDLED;
+
+out_put:
+	pm_runtime_put(iommu_dev);
+
+	return ret;
 }
 
 static int qcom_iommu_init_domain(struct iommu_domain *domain,

-- 
2.47.3

