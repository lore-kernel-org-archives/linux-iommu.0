Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985077;
	b=JjL4hqyUhYYW+LQAaWeBioqg36/ACBvAn+CErazmO7dYQ5/N7jWKg8hzTqYZGCJnrKKu
	 qMI2rCSsYGXflzHlM9nJqcA2ZfpO4CECbXg+WywXs1Rh/XU9b/PGBqQZNv4SGDWLP95QZ
	 /ThSWj/COyxf2Ml6ndYtiG9kzAOryxsMC2qTdXRKg8j7Yhh7/Bul4gc+o88poC6j9P8i0
	 e2I1sMsyOJBy9SsYCVmhkwCAJ67zXRnsDjyDpXzlmzAEyXCWrgKQfT36b3/o64fWrB83C
	 tzVqMf+M0ua4MSA0wiK/1jl6cViQt5TuHoG9uVuMb0aIDI7khSJLv5t0EiBI1ovja3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985077;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=rWg2B8fLzHWUdyaSNN6BggzfIGX9qJfpsuNUBaLCfQ4=;
	b=wY1mwMXpctnBXjyJONz9P+GgWfWCmKzy5Yrhlq/pmr7fR75fBs01WO61dFlv9o5QhFho
	 pezRTtGS8BF1XS/YsPjLQrRCN7OSlGXKF8v0RnITaD0D1/UsSVBiMg9k94Kf81c72HpcG
	 6aFGhMpetn/Mk1wMNMcYB9M25nLoKcFlrUIELA8qV3wKQA5na71IzYUS1/60i16AeSLmD
	 DS8zEMjUuJitgkiw+/0cKt5C11loUi9N3W6p7lKYWpsJfkdRkyHxOIl1SFSPCgPDf3+4M
	 0ZJRwS4WT4of+a7AvhX/+Kx0Po8onzEqTmGqi845b1HS4vmRW9XbdBayABWdG3ZP95A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hw0I8I5g;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A6oh02pR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 742B0606A333
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 00:17:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 742B0606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hw0I8I5g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A6oh02pR
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKa0pq3566364
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 00:17:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rWg2B8fLzHWUdyaSNN6BggzfIGX9qJfpsuNUBaLCfQ4=; b=hw0I8I5gMC9qoVQq
	rGL4Rqkc3KHic5USa3ngMlmmz1FKUKj+YyH89lwT07CY7VJY4dPQAzoXQLCCdIr/
	NPfFhjDwTDG37fOQAh7bvwJ145rufr0rGp4o640EWAVjkwzJRA/LwclQRKeHLdCQ
	Yn4VduYR1jGka+9VuOqLrwR7VwlO/KhbPpqmtyDeji+aQoOHH8bPwM7jjhQm4Hcf
	OG5C7dNK8VU+7/2D5tf6IZ42rfe83M/1cdCs9o9CEDJ8brqsN1e7oT2bOWKopX4G
	5Ye/TBX0WrxrPCVk+k+o6KLt4uC0cpRhfxSNyVOtIjcJ2Cjma766cx+ftkm1/T/x
	8xYiiQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujj1ryy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 00:17:55 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f32050e72so83827785a.1
        for <iommu@lists.linux.dev>; Tue, 22 Dec 2026 16:17:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985075; x=1798589875; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rWg2B8fLzHWUdyaSNN6BggzfIGX9qJfpsuNUBaLCfQ4=;
        b=A6oh02pRGVytCXQV5SAAdJRThGpwPsn5twg5w69Vduk+70O5lx19ebV+bc9/2xkeuI
         uRnphubzt0ay+UjSaVlerhHEdyXAqyJwliuaZXiAuICtfkAmpv2WkxyEWCNS9BcsR7QZ
         zK95LeAqIuxP+WmaaNwIKPaKhrR1IJM+uub2KV+Aip91bvSP/+HHD2dRmbVCWze0M+O3
         7EkyYHOG/xCGyGso65MEraBdhrIgmLfdJq0KkHv3NR+OBPOAX6amqedpsSb4w8DZD9ym
         VE3Hm661enCYShrDUQptCvrbkl7w2tSGeMydcf+i/IMnfU6HWUJmogUpB5s4ckdDur5B
         whWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985075; x=1798589875;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rWg2B8fLzHWUdyaSNN6BggzfIGX9qJfpsuNUBaLCfQ4=;
        b=XBA0hmZl2P7LAdMDz/+vIzUavgh6WC48m9QKdjq4Eq2z+a9jjD0YN1MtryLC3SDrdZ
         plyF23PrBTEUTz9+4ita3bEvjtPAdXpXL12YgpByjSELUJ9DzOUvEn6tfr0/nOz5MtKy
         3BQdXwbAKbk5j4azb0kCy2gSDfkFLkr12jei72CLzoo1xX/lmweW48Zxc7t4oWcbqL1O
         wyC6Qtca8ODggwPI0OYFr5Jyx98m51gUQyJQV62tWJYKin+noQaDXEjhsyruWk1ce9fS
         Zk5gW+0R34530aLv3xMkeC3TlfiItiRsmw3DBDMAoR5yXtMq+GrrGvekTHfaT2JBrg8U
         5YYQ==
X-Gm-Message-State: AB4q+uE6gFztYNWNrPVZKMnqoADWfCccDc08Io+szthA4OcaQSu5sw2S
	zDzUzh9+B//FAMkIVBUiZVy0cZNVNQXHfqgmCqjzI8xSv+Ad69oZUIsCwRsplvuOhmsYAjsGomh
	5gUYg8yfkhODxgeIB03UqEb8Usi1vz/PoWse9lS6ZER0yVv4pXE6ybDV8Bw==
X-Gm-Gg: AZFdTZcqZveA1uwlz+bwIBrmxssp1ZoWhYJg/T6FOiu/aywPAZ+u5RqZ3DNz5tDcHgu
	qhy3e86/6qrqCEmRR9NXf29DxToHmcV8kKvQoDg1sCygHT/wO6ky9wBg1ozRyV10UHF+6p9ZuKt
	IKuH9rUFiwo3hFFRvwnhmhFlsdcv5tOut9P3O+gX1HvnU7V3sUBaQiZROFNSUNKYrerw702zQ6V
	bpGs4myxV0rcmaXslF2VCC1Z9Iy2fszQGb+vxHqGAeP+MHoPnK1PaKZmbQh5FOSmrGDtEXM4Fpu
	mjQPZxJoo2Tp3KBhmEgRDmg8Y2aCg05buI51IQzEkjO1iXE7J6heP+UT6CvGPV1yQx33ba5ClPb
	9MU37W5naKx0vYSaLc7CcXUNVZ4OFpeJRirHqQtgNIPRl/y8gF07gjHimGsbyjye5gRKDzO5Qga
	5FaELMdWzDhseE3MCvQQeauN7EDMMy4vavVwyweN+SzkspHEWdGRsb3RkV0qJQT26jigKu7laU
X-Received: by 2002:a05:620a:1a0e:b0:94c:a0c9:3bbd with SMTP id af79cd13be357-9562c1f0593mr712523485a.56.1797985074727;
        Tue, 22 Dec 2026 16:17:54 -0800 (PST)
X-Received: by 2002:a05:620a:1a0e:b0:94c:a0c9:3bbd with SMTP id af79cd13be357-9562c1f0593mr712519585a.56.1797985074156;
        Tue, 22 Dec 2026 16:17:54 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.17.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:17:51 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:17:03 +0200
Subject: [PATCH v3 09/19] iommu/qcom: support the short-descriptor
 pagetable format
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
Message-Id: <20261223-msm8974-iommu-upstream-v3-9-4a3c5e71e61f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6806;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ClkxKCaaEFbO9C4Qsb2lxhh44wBhjr0zw59G4Dqq/YY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxMBCzRz9XvImPT9rW0lJft/feyYF3GQKu+SW
 vwpJ14ltTuJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysTAQAKCRCLPIo+Aiko
 1QrMB/4n49MLFnitDAG+9LLlzlZXIUtt+l/UpKQJ+Y+LQYaXqVbREnqPKQ3PeWrXzLRkzxXf4QZ
 mhszO5vpFD4Np2PsCMLDdw/hl8/5si/ywM7lKWHr52AlUa1jFwupYzH4awirA8pHtIebRRKjhBl
 UWtCLinj3pdiTflxmBOz0CgiRYQSkBiO5+42myZb5li4G+QJzqWEm4IzGukoiV/HOnpoAOT4zSW
 kLyR5gQNH5q+Nk7So7w9lspeh6CAwqitf7HK12ReMzv2rEfW7jVf+QNpmgRF7IIjpTc0wVQfKn+
 vN/Dzam4EDaK7m5GJvtJK5hyoCZm5IiWawHIrRwtnH8XdkwO
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=O5OsLx9W c=1 sm=1 tr=0 ts=6b2b1333 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=aiaqajgxMVtR3Km9lW4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: udS7JP0femxtF-CVktkEKCH30haHwpFy
X-Proofpoint-ORIG-GUID: udS7JP0femxtF-CVktkEKCH30haHwpFy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX9LYXEqvrLYcl
 JM0W9Sd7kEq0ZSGQscei4jKoY2p5j6ibgVftARghck9WQE/f6agrZceubaKlo+epA0IVJouYu1q
 Uwfj/W9FffZd9f9OFZZo49A+G3JUijk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX/iqzqGnn/P5b
 12gnSPXqBwHdChpVedRHAoGkeRcRSVlpqB3NCC0cy3vV6oADD2A0atZAKRqCN/NHlOegOWetGn9
 DbkjneNkJ0bmO/L4PbWHZ9nzcfW6Sbd8XJ8J9pGPyf0zn5puf2lsnC08e2c3pyh7nmwCIxgK5uH
 KnAXG0hUqLELczG8p7fLB7Li/A7GKoFRQdFqcV+FQdPrU0vGITxUWefI5jLf6MNQU0hrKl1h7LV
 og6M3DdMHq7EBNVRiQWpfxfP3U15ku5lOA/hvkWVqLld6GIBw18eGq0A6DnsUfVOQIjLahlQ0iI
 v+uXllbyVEOZK6bZTT4BALhD3mGHHRTGFglsMENAW+lOMlAWY9Q5BiStm1fVMdv2owaEPuVu+mH
 WCBqBW98guIVfFPIO6qtMwMxapCp14LVBBL6kyx2PpKp4vjFrLWhV1e0OczJKvDSJwbFy53YHCZ
 rMdWrt0sw8nAvOTlTbQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 suspectscore=0 spamscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230000

The MSM8974-generation QSMMU table walker raises an access flag fault
on every access, even though the AF bit is set in the descriptors. The
LPAE tables this driver hardcodes always have the access flag checked
(SCTLR.AFE has no effect with TTBCR.EAE set), so the display and GPU
instances on the APQ8074 dragonboard fault on their first fetch. Only
the short-descriptor format allows the check to be turned off. The
downstream kernel only ever used the short-descriptor format on
MSM8974; its LPAE support was reserved for the newer APQ8084 IP / TZ
revision.

Introduce a per-instance configuration structure, selected through the
of_device_id match data, carrying a pagetable format field. For the
ARM_V7S format, program the ASID through CONTEXTIDR instead of the TTBR0
ASID field, write the TTBRs as the 32-bit registers they are in this
format, reuse the MAIR register offsets for PRRR/NMRR and restrict the
output address size to 32 bits. Program TCR before the TTBRs, as
arm-smmu does, so that TTBCR.EAE already selects the right TTBR format.
No instance sets a configuration yet.

Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/Kconfig               |  1 +
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 61 +++++++++++++++++++++++++--------
 2 files changed, 47 insertions(+), 15 deletions(-)

diff --git a/drivers/iommu/arm/Kconfig b/drivers/iommu/arm/Kconfig
index 9a7bebe16f39..97d230fcabf8 100644
--- a/drivers/iommu/arm/Kconfig
+++ b/drivers/iommu/arm/Kconfig
@@ -141,6 +141,7 @@ config QCOM_IOMMU
 	select QCOM_SCM
 	select IOMMU_API
 	select IOMMU_IO_PGTABLE_LPAE
+	select IOMMU_IO_PGTABLE_ARMV7S
 	select ARM_DMA_USE_IOMMU
 	help
 	  Support for IOMMU on certain Qualcomm SoCs.
diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 571e92f5de83..0e71b8693919 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -44,10 +44,16 @@ enum qcom_iommu_clk {
 
 struct qcom_iommu_ctx;
 
+/* Per-instance configuration, absent on msm8916-style instances */
+struct qcom_iommu_cfg {
+	enum io_pgtable_fmt		 fmt;
+};
+
 struct qcom_iommu_dev {
 	/* IOMMU core code handle */
 	struct iommu_device	 iommu;
 	struct device		*dev;
+	const struct qcom_iommu_cfg *cfg;
 	struct clk_bulk_data clks[CLK_NUM];
 	void __iomem		*local_base;
 	u32			 sec_id;
@@ -58,6 +64,11 @@ struct qcom_iommu_dev {
 	struct qcom_iommu_ctx	*ctxs[];   /* indexed by asid */
 };
 
+static enum io_pgtable_fmt qcom_iommu_pgtbl_fmt(struct qcom_iommu_dev *qcom_iommu)
+{
+	return qcom_iommu->cfg ? qcom_iommu->cfg->fmt : ARM_32_LPAE_S1;
+}
+
 struct qcom_iommu_ctx {
 	struct device		*dev;
 	void __iomem		*base;
@@ -70,6 +81,7 @@ struct qcom_iommu_ctx {
 	u64			 ttbr0;
 	u32			 tcr[2];
 	u32			 mair[2];
+	u32			 contextidr;
 	u32			 sctlr;
 };
 
@@ -249,13 +261,19 @@ static void qcom_iommu_program_ctx(struct qcom_iommu_dev *qcom_iommu,
 	iommu_writel(ctx, ARM_SMMU_CB_FAR, 0);
 	iommu_writel(ctx, ARM_SMMU_CB_FSR, ARM_SMMU_CB_FSR_FAULT);
 
-	/* TTBRs */
-	iommu_writeq(ctx, ARM_SMMU_CB_TTBR0, ctx->ttbr0);
-	iommu_writeq(ctx, ARM_SMMU_CB_TTBR1, 0);
-
-	/* TCR */
-	iommu_writel(ctx, ARM_SMMU_CB_TCR2, ctx->tcr[1]);
-	iommu_writel(ctx, ARM_SMMU_CB_TCR, ctx->tcr[0]);
+	/* TCR first: TTBCR.EAE selects the format of the TTBRs */
+	if (qcom_iommu_pgtbl_fmt(qcom_iommu) == ARM_V7S) {
+		/* The v7s ASID lives in CONTEXTIDR instead of TTBR0 */
+		iommu_writel(ctx, ARM_SMMU_CB_CONTEXTIDR, ctx->contextidr);
+		iommu_writel(ctx, ARM_SMMU_CB_TCR, ctx->tcr[0]);
+		iommu_writel(ctx, ARM_SMMU_CB_TTBR0, ctx->ttbr0);
+		iommu_writel(ctx, ARM_SMMU_CB_TTBR1, 0);
+	} else {
+		iommu_writel(ctx, ARM_SMMU_CB_TCR2, ctx->tcr[1]);
+		iommu_writel(ctx, ARM_SMMU_CB_TCR, ctx->tcr[0]);
+		iommu_writeq(ctx, ARM_SMMU_CB_TTBR0, ctx->ttbr0);
+		iommu_writeq(ctx, ARM_SMMU_CB_TTBR1, 0);
+	}
 
 	/* MAIRs (stage-1 only) */
 	iommu_writel(ctx, ARM_SMMU_CB_S1_MAIR0, ctx->mair[0]);
@@ -273,6 +291,7 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 	struct iommu_fwspec *fwspec = dev_iommu_fwspec_get(dev);
 	struct io_pgtable_ops *pgtbl_ops;
 	struct io_pgtable_cfg pgtbl_cfg;
+	enum io_pgtable_fmt fmt;
 	int i, ret = 0;
 	u32 reg;
 
@@ -280,10 +299,12 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 	if (qcom_domain->iommu)
 		goto out_unlock;
 
+	fmt = qcom_iommu_pgtbl_fmt(qcom_iommu);
+
 	pgtbl_cfg = (struct io_pgtable_cfg) {
 		.pgsize_bitmap	= domain->pgsize_bitmap,
 		.ias		= 32,
-		.oas		= 40,
+		.oas		= fmt == ARM_V7S ? 32 : 40,
 		.tlb		= &qcom_flush_ops,
 		.iommu_dev	= qcom_iommu->dev,
 	};
@@ -305,7 +326,7 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 	qcom_domain->iommu = qcom_iommu;
 	qcom_domain->fwspec = fwspec;
 
-	pgtbl_ops = alloc_io_pgtable_ops(ARM_32_LPAE_S1, &pgtbl_cfg, qcom_domain);
+	pgtbl_ops = alloc_io_pgtable_ops(fmt, &pgtbl_cfg, qcom_domain);
 	if (!pgtbl_ops) {
 		dev_err(qcom_iommu->dev, "failed to allocate pagetable ops\n");
 		ret = -ENOMEM;
@@ -324,12 +345,21 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 			continue;
 		}
 
-		ctx->ttbr0 = pgtbl_cfg.arm_lpae_s1_cfg.ttbr |
-			     FIELD_PREP(ARM_SMMU_TTBRn_ASID, ctx->asid);
-		ctx->tcr[0] = arm_smmu_lpae_tcr(&pgtbl_cfg) | ARM_SMMU_TCR_EAE;
-		ctx->tcr[1] = arm_smmu_lpae_tcr2(&pgtbl_cfg);
-		ctx->mair[0] = pgtbl_cfg.arm_lpae_s1_cfg.mair;
-		ctx->mair[1] = pgtbl_cfg.arm_lpae_s1_cfg.mair >> 32;
+		if (fmt == ARM_V7S) {
+			ctx->ttbr0 = pgtbl_cfg.arm_v7s_cfg.ttbr;
+			ctx->tcr[0] = pgtbl_cfg.arm_v7s_cfg.tcr;
+			/* PRRR/NMRR share the MAIR0/MAIR1 offsets */
+			ctx->mair[0] = pgtbl_cfg.arm_v7s_cfg.prrr;
+			ctx->mair[1] = pgtbl_cfg.arm_v7s_cfg.nmrr;
+			ctx->contextidr = ctx->asid;
+		} else {
+			ctx->ttbr0 = pgtbl_cfg.arm_lpae_s1_cfg.ttbr |
+				     FIELD_PREP(ARM_SMMU_TTBRn_ASID, ctx->asid);
+			ctx->tcr[0] = arm_smmu_lpae_tcr(&pgtbl_cfg) | ARM_SMMU_TCR_EAE;
+			ctx->tcr[1] = arm_smmu_lpae_tcr2(&pgtbl_cfg);
+			ctx->mair[0] = pgtbl_cfg.arm_lpae_s1_cfg.mair;
+			ctx->mair[1] = pgtbl_cfg.arm_lpae_s1_cfg.mair >> 32;
+		}
 
 		reg = ARM_SMMU_SCTLR_CFIE | ARM_SMMU_SCTLR_CFRE |
 		      ARM_SMMU_SCTLR_AFE | ARM_SMMU_SCTLR_TRE |
@@ -860,6 +890,7 @@ static int qcom_iommu_device_probe(struct platform_device *pdev)
 	qcom_iommu->max_asid = max_asid;
 	spin_lock_init(&qcom_iommu->pm_lock);
 	qcom_iommu->dev = dev;
+	qcom_iommu->cfg = of_device_get_match_data(dev);
 
 	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
 	if (res) {

-- 
2.47.3

