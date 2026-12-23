Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985089;
	b=ZdUE1HCH6ALeRPjlZkcnIDJkkP26wopf8OAc2OeoQQJ/1C4F7NgNa7Mqy3HhNNhwXtiU
	 pvw8RewxW87jjtJx+5fVaR5ti3q0sA5o1IIrZLjPvHckAQGHLCcX39roUkrq+QLQHaxTz
	 5Tr6eTPJIoKEdlR2kO8pB2fWN9Wia27Dwl+8okSXFQZfvE+c1Y40G1JKr2TI7IdYKwtc3
	 mr6nS5SMHViuxeS3tW/7Nr4sVVDkM3I8VZwB8IoBffQx0RdkXX/q0/JE9FzWRBbWJGVrs
	 tLLhDDDOnX6MANr4A8bWEXOHYXwKJmN/8q2rVKN8N+a8Btki+hJrxREYx36pdouPBPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985089;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=iCrMMBxBcL1P1pQSG6SJaZo8D6q+rZqqMeOQPBA1ok4=;
	b=tqlmA9Ka8Y32Tq1haKrRGAT86vlMcnTVVOG70HD6wjPBiOE+WExrVNyQzIA8gDgQYrpP
	 WnhydECWnUWK+agfqnVnIxsm7JR6rZr1HI2yo7YQ7G6Qiq2hsVHIJyPx9UoQq3MUbNhIn
	 SpuvsiTlP9X90S4AGhPiw93HfgI3Xw98Jxt2TrXrq2u+if0QNBR4vMRU8uJj1UeA+3Lw3
	 7oMiqvJKauus7XzFtMQ2suF8lsx3+5NaP+h4afLA4WsDMZwXJtKkTVfs1KEu3O4n/azLz
	 pfuZkC/x16qqWEcmbEw83wee3n8pZs/5ju6mz1+ESBprvtyldlZNCGdiaxcSMnQlVGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SXJUD+zC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FKCXRutP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FB54606A338
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 00:18:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FB54606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SXJUD+zC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FKCXRutP
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKZuU63512993
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 00:18:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iCrMMBxBcL1P1pQSG6SJaZo8D6q+rZqqMeOQPBA1ok4=; b=SXJUD+zCpUcQaW8o
	7iAOC4AK4S6dNCmZJZ62gpSFEQeQIYadJDxxjtEaXyieyO1LvPEMku9bnxEirdp0
	EXun5OL4BVxOYop6qLy96OZlRDoQb4dJIn3VSjzgqhkvLFFaQXTCbp/mAv6Z1fR8
	eT+9ByxbIGMXqNCHyH6P7OQH7QxrY5L1p14CCnKkUaPPlH4yYNn3m/MldneP8WMw
	tS9n0rIU3Nu0a/4Kh+q4nBxNJtsAaZhg8L+UbavjQ0/n5znakPXBWyq5bKezdLrG
	l5ImkFhJo70yepNP47RSP8QUsN5GQ8JMDTGlXqjQbpTRA6BS3k5gXLi56dGEr+vH
	FriGHA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqr30af1d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 00:18:07 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b075c37d7so290461285a.2
        for <iommu@lists.linux.dev>; Tue, 22 Dec 2026 16:18:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985087; x=1798589887; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iCrMMBxBcL1P1pQSG6SJaZo8D6q+rZqqMeOQPBA1ok4=;
        b=FKCXRutPXfgm1quFI1ExcL9AbeQc5/qwGl3PqRWsAgMaKHf6RhhkIV+xomCaURjBvo
         TUwM0nlrmWTkzWSyxOVHev1HZvVoVvKBWX52j2i0wCnQiy8+awjzIG22P6gdXYf9qVsv
         ed2uvvnQsk9YCsWuCXnA2H99vNVFM0iL9+YGoHm+5F0+UQTLYngCsI5HDXTvo0EdaY3L
         XYCRsYBcy6BqWJeY7RXr3aoN7QQNi2HVqSE4zcvA86ItJhNOO8vC2uVU1JOGD+kVyH5G
         anhnzznd837FWxApzgbXkFouQm0MFZt8Nw7O+sI2AhvXcJDagu1RaFx9MofhfQCWICoW
         gkBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985087; x=1798589887;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iCrMMBxBcL1P1pQSG6SJaZo8D6q+rZqqMeOQPBA1ok4=;
        b=X2rjFGPdXH4y6cytlE1y3WLAQecqP/4z4UHoLCk80Hx0tLYgqvKo8LNFropHDly96J
         S9VEyw00jKe8wIHPZ2I9xVbBAtHWvv0jwTtMq7KYSMFHCqD/Bgh1KugqQgK0+NmHi9+2
         xpEiIKdKG7nMVEBLLlBolowfbzJTrEdVPBe62OAQVz7dXsMtHN8dDwqpy+hhliWMLaqo
         IS7Qqwrlq95HTxwTdbnCKiBnk426UTb8ZJho/SaveVdl4zPbQ+ezhXduGYYj02FsLtgg
         2cpVXZeV8E5FBDPO7noT43gvQGG4YihcG/tJADKLr2PlA1o+5qjbcUwygP6g4+rhHLcW
         EOvw==
X-Gm-Message-State: AB4q+uGUCMGzl6tESlSRH6JPlQHiIzBOrCc8qGuUaAu9JcLdrdcA3pEv
	uPoLdBnlJK0iqxK9UrbzmhGCao47OAbuxoLPhH+QsXl4WZO/+fK8T+Nr7sQOX21pfAg/W4o5x2X
	zbIxXXqjP5d+UcdxQ+tUwtU/HanesMdfaY/kkR8+k3r8vQInAgyf9Jplwmg==
X-Gm-Gg: AZFdTZcub4kPoF2l6Yj6khs7WwTXRlxLaOy9BcX5id5Zr0ipph4zAI/xSnfbSPg64mx
	Za+oAZEoH3G/DM7gZSjhvSR5GM7Tb6oadJbrgBydCeNs0bnIAFr8pOxckC/dKSbzCb5wJfpR+zK
	6ZepR7AM3cvuwDbmhHNSFQNoV0JKA6jNrHvduePqEMVsg4mbvFTrKzNJpCczepIj3MCdA5yxvB1
	2khV0gZukCxIUJdKgkjlcHZ1WitlJlGFhyQ7ABgwG2TDhGcHQNXII/SVW5lPg74ZIcR1cyTP57q
	1eSVquYxnd+P3jLcpq+i3i6+HeTDl3KHSzJ3r3hhfk3xz30QIvl3sKcoQN1yXebGeWSs7qjqxAx
	LyZ/8hyVn2Yi7a81mvYpdtk2XjRAIN7uDC+p9ZmKs0y3C0HkkVsbw2lw2+M6xHFOU+O8p26g3ax
	T8O+Qeks4SQ/5LQAUGYM0TrUcsfN7jqga9Jo3HLhtJKyosa5nLHhWAHB3jVcOMLGrDj6Pcm3I+
X-Received: by 2002:a05:620a:454f:b0:953:2649:e4b2 with SMTP id af79cd13be357-9562c6c762dmr681497285a.32.1797985086484;
        Tue, 22 Dec 2026 16:18:06 -0800 (PST)
X-Received: by 2002:a05:620a:454f:b0:953:2649:e4b2 with SMTP id af79cd13be357-9562c6c762dmr681491085a.32.1797985085982;
        Tue, 22 Dec 2026 16:18:05 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.18.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:18:04 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:17:07 +0200
Subject: [PATCH v3 13/19] iommu/qcom: halt the micro-MMU while programming
 context banks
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
Message-Id: <20261223-msm8974-iommu-upstream-v3-13-4a3c5e71e61f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4591;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Km6Nar7eM+GrB84KSGFD6AIgVfpiYz0I+adKcwhtl2A=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxMD6701BTqePlWYKxGkp7IkoqXI5Z54QdHCg
 EKccyBBRHGJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysTAwAKCRCLPIo+Aiko
 1b2vB/4xIk8jS06VUvRi3KTHQ6WFClWIZ+YQ1pWyaJP/11nIDtkLvzpPY/GvtlZOZohu7Jt6G9O
 08o0uMtf/eDoQqrVACQPy4E9s4kcylBFs0ExJd7hz4uuGCeMJwGekXZSLGyMPS4OjmIJ/YHZTFi
 BgnszByCZRqvg127LIuZIBwmtHwW0mY4UOHlB8uNzU/QlMHVISUtjiEO1qzZvMmWoSV+gYq36O0
 UqpjnkMj177X7sUUi2rUsN7LYHjsBfqkvltA0R8+p7Se21hTS6jqEUNergZjukyVjlyCGJ7P/Z4
 WGvQm8+OiIif/+SjQmR25kijrR1qlkp/lmKzfhoWpiFO8naT
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: vC5Rn2pxXm6KA8xD1uZjIrENJV_jEfYF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX6tNVwf1LUOBf
 554YHK+7TZDjRrYmO/b1WJNo2v95UqiPe5/5Qr/hn4VE8FgLFu6ybGkL++apLQxNzrgdk2Ph7fs
 rGJK84Unu4DzWqNNsn6vngxl1je6GTU=
X-Proofpoint-GUID: vC5Rn2pxXm6KA8xD1uZjIrENJV_jEfYF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX7N3vwEkYecR/
 gAwvaRAXGwFdIDFkE/i2ExyBb0bAf/infAqjAX6tWdF8CVq/DfjhetbH3GpdLyEJZj1JC+llklG
 BIxPLwk/+8rha6OrZM2CKu4lnNhZP1vgZHIpmaZsOlV+BFbPYnowteNB0BpLqdkAVDSGdbIQigb
 e2bZo/vafvLfi1RRoJcPaN7UFhtIQNbXQpq1r9M8h06Ga53OVUYPtqXieKFcbnzk+9UoM/nAgEo
 vv7Pr0RKi7CGoi2ls/nEr/sB7ScpYQ9QIksl0zfpkIV7Pi/M5K6EOfwouFqYIuPOHAxQV1EYAZl
 m65DJJD9ctfk7H5LLTlYkS3qatf/riL4MRM5ZSFr7NYkRPexihRD1HekC9CSEdxuPnbIOJMkZ6y
 vdvRNoH3lmvDq6zcOBYdCNEt4nfjINkFHSJu4IcT/DWdS4WB32C/WSn2swdMhAZg9+n20mJlLS5
 DsHofsa75BKT4IuP/1Q==
X-Authority-Analysis: v=2.4 cv=CLu/zhrD c=1 sm=1 tr=0 ts=6b2b133f cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=3K1L26fHcIV91VHLagoA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 malwarescore=0 suspectscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230000

The context bank registers are reprogrammed underneath a live translation
front-end. This happens at attach time, again on every runtime resume
for instances that have to replay their context bank state after power
collapse, and SCTLR is cleared again at detach time. Rewriting SCTLR,
TTBR0, TCR and the MAIRs while the micro-MMU keeps accepting client
transactions races the in-flight traffic against the new configuration.

The hardware provides a handshake for exactly this: setting HALT_REQ in
MICRO_MMU_CTRL, at the start of the implementation-defined register
space, stops new transactions from being accepted and reports IDLE once
the outstanding ones have retired. Downstream drives it through a
qcom,iommu-enable-halt property.

Add the handshake, under a per-instance flag as the handshake is not
wanted on every instance, and bound the wait rather than spinning
forever, so that an unresponsive front-end degrades to a diagnostic
instead of a hang. MICRO_MMU_CTRL is shared by all context banks of the
instance; the context bank programming is already serialised, so take
the handshake under the same lock.

Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 52 +++++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 2bcb5fb8839e..af4159ff0d99 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -35,6 +35,14 @@
 
 #define SMMU_INTR_SEL_NS     0x2000
 
+/* The implementation-defined space sits two 4K pages above GR0 */
+#define QCOM_IOMMU_IMPL_DEF		0x2000
+
+/* Micro-MMU control, at the start of the implementation-defined space */
+#define QCOM_IOMMU_MICRO_MMU_CTRL	(QCOM_IOMMU_IMPL_DEF + 0x000)
+#define MICRO_MMU_CTRL_HALT_REQ		BIT(2)
+#define MICRO_MMU_CTRL_IDLE		BIT(3)
+
 enum qcom_iommu_clk {
 	CLK_IFACE,
 	CLK_BUS,
@@ -51,6 +59,8 @@ struct qcom_iommu_cfg {
 	bool				 no_afe;
 	/* context banks lose their state over GDSC power collapse */
 	bool				 ctx_restore;
+	/* the micro-MMU must be halted while its registers are programmed */
+	bool				 halt;
 };
 
 struct qcom_iommu_dev {
@@ -261,11 +271,49 @@ static irqreturn_t qcom_iommu_fault(int irq, void *dev)
 	return ret;
 }
 
+/*
+ * Halting the micro-MMU quiesces the translation front-end: it stops new
+ * client transactions being accepted and waits for the outstanding ones to
+ * retire, so that the context bank registers can be reprogrammed without
+ * in-flight traffic racing the change.
+ */
+static void qcom_iommu_halt(struct qcom_iommu_dev *qcom_iommu)
+{
+	void __iomem *reg;
+	u32 val;
+
+	if (!qcom_iommu->cfg || !qcom_iommu->cfg->halt)
+		return;
+
+	lockdep_assert_held(&qcom_iommu->cb_lock);
+
+	reg = qcom_iommu->global_base + QCOM_IOMMU_MICRO_MMU_CTRL;
+
+	writel_relaxed(readl_relaxed(reg) | MICRO_MMU_CTRL_HALT_REQ, reg);
+
+	if (readl_poll_timeout(reg, val, val & MICRO_MMU_CTRL_IDLE, 10, 100000))
+		dev_err(qcom_iommu->dev, "timeout waiting for micro-MMU halt\n");
+}
+
+static void qcom_iommu_unhalt(struct qcom_iommu_dev *qcom_iommu)
+{
+	void __iomem *reg;
+
+	if (!qcom_iommu->cfg || !qcom_iommu->cfg->halt)
+		return;
+
+	reg = qcom_iommu->global_base + QCOM_IOMMU_MICRO_MMU_CTRL;
+
+	writel_relaxed(readl_relaxed(reg) & ~MICRO_MMU_CTRL_HALT_REQ, reg);
+}
+
 static void qcom_iommu_program_ctx(struct qcom_iommu_dev *qcom_iommu,
 				   struct qcom_iommu_ctx *ctx)
 {
 	lockdep_assert_held(&qcom_iommu->cb_lock);
 
+	qcom_iommu_halt(qcom_iommu);
+
 	/* Disable context bank before programming */
 	iommu_writel(ctx, ARM_SMMU_CB_SCTLR, 0);
 
@@ -304,6 +352,8 @@ static void qcom_iommu_program_ctx(struct qcom_iommu_dev *qcom_iommu,
 	iommu_writel(ctx, ARM_SMMU_CB_SCTLR, ctx->sctlr);
 	/* Translation has to be enabled before the master resumes */
 	mb();
+
+	qcom_iommu_unhalt(qcom_iommu);
 }
 
 static int qcom_iommu_init_domain(struct iommu_domain *domain,
@@ -510,7 +560,9 @@ static int qcom_iommu_identity_attach(struct iommu_domain *identity_domain,
 
 		/* Disable the context bank: */
 		mutex_lock(&qcom_iommu->cb_lock);
+		qcom_iommu_halt(qcom_iommu);
 		iommu_writel(ctx, ARM_SMMU_CB_SCTLR, 0);
+		qcom_iommu_unhalt(qcom_iommu);
 		WRITE_ONCE(ctx->domain, NULL);
 		mutex_unlock(&qcom_iommu->cb_lock);
 

-- 
2.47.3

