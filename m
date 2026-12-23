Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985102;
	b=V8y7MdHu51ZMkQjIw2EXGCDgA/4Sj+kx5GL1H0mdEN53UdbfMi3rYP+WUkCECbr2KS84
	 sX7KCdKc0Jw0LTMyrvji3WQMQsrXst5EzEbh6aLHX8BuswVPkXcvrrtEF3wFlCsU2p0kH
	 f00dH31n6bWePUlbDyEcEkQ8cxLU8Z8tVUaBXNjpi8MZI2LTVXIzk19g/3nSAjnQf1Tm3
	 nDY517+LLrTMYQC0Xb3aqmC+iL4CwEVtB7PA1q9+kO/LfoW4JIHQ/sg5u+Q8ybxi/Z1Pg
	 BnAIjqhFGpUaTYidSzISH9tXcK0Yxg3kMQYjw/Vyktkz76MZzFyGBvhvkXjc2M1wPzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985102;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ptNhobUURb6xxGMCO7bnH4Ic3QwXdfbqAhZlXxYNDHQ=;
	b=LpwF2Zdq2rOaQhQbbtZbWbqF/uNPj1SDikBOW9EsVhYXpYdXcACV/JsD+h4MEiz6iX6t
	 WE8//zi0zk6+dLa4axj3ZcaxyD4WJ9e2EOzt53GM/xubHem1gYWIi+xk/O9tYkwaiHqLg
	 i5Ux7JJkfysdXc5Ks9K66OJVq63kxRj6wJNSCWLv4jlbf618hxjhmI65XM5SxZXNLr6+7
	 HkkyYC+QRQWAtZe+OS3X4UjQlj+mBd1mlwPCwKA9wQi97FBVMws8U1VOMODzcazBMMbmo
	 oL0OMkpY2pTV2StyuUZN7xvbx2Rq9jH0IFQfM+L9okeqTnOouODFPVACDf0ursVvy+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tap51SH9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Tslry/eS";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0AC4606A334
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 00:18:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0AC4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tap51SH9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tslry/eS
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKa8KV3513184
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 00:18:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ptNhobUURb6xxGMCO7bnH4Ic3QwXdfbqAhZlXxYNDHQ=; b=Tap51SH9aHgP/U7D
	f2If3oN8sTSAsNVOdgEoC2jYsK61o1qdcsuQtVbSVY3IC8xRZX3HzBT34eHxaAeP
	vz675u9OmEq/Y+jQYeh8q9WSJ3sWD9OL88ZUxJjfDKuY/FJyJ/Yvli61JJHLgtzP
	6uzoKJJBi01VAZMYg3Dz48x4hPsQ9u7D4z8sJdjaRzpaPdMlYQGKzrYA6NRsNiBI
	cLclrykK7yYSCZldoI5a6rjETqTcE4e/C6jb/qJUgUQTb61XIYnv928julYiiJpE
	/CORmCtoXHQ0L4oJHJb3eyPrG/SzjOKi6CqBc6t76taP5okXHSHZhmaet7oHoeie
	iy//EA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqr30af2j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 00:18:20 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93909014c85so253754585a.0
        for <iommu@lists.linux.dev>; Tue, 22 Dec 2026 16:18:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985099; x=1798589899; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ptNhobUURb6xxGMCO7bnH4Ic3QwXdfbqAhZlXxYNDHQ=;
        b=Tslry/eSL8olYuoKZcrDnnQD8zVuywemojk8PCe/lkkiIdQg0qZ8SbsD1wxOfyaiED
         d+cgWSkrTqZ0XdoQuGfJvjQkP4UC8Go72lrUBJ0hb2VYhTLa3og5rH10vRKgrbpdco28
         B2NzFtYGb1N6lRH0vMgu3jp5AHetSAXHInG6ndN+MNQJ5fnioEcGOQIZylSJuYMU2LvO
         +ow8Qv0F2GBqTiRrJB+xSgV0bsh4VL5Md3XNYK2uQmjTM6hc1k5yNAnnS3WhtZUIETZf
         667CIkkwqhBYCOImqQAv1zSQ/8VsLsNRQYvVFYqkYt63VmrXHGdyNFlMbocktyiG9nSe
         GXOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985099; x=1798589899;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ptNhobUURb6xxGMCO7bnH4Ic3QwXdfbqAhZlXxYNDHQ=;
        b=ABECyVRYKXYQHqZ8vGW+oqEZheltemn1BvSGQEbbP3fHQv9f9RPZDsdf7ai+vMDyd/
         xZE9kID2wslsy3IxkPKljCopNIoZG8sZbjDsfhXYoQ727MOabvMJICHJOP0ILw/uJmGs
         XLK51uEIOyHJb3BZQjRpbiGrXVgfhFnyljHF/BxBokiOBmaDrtir7ig6XiRqZTs2wAa2
         Yf5Ek1T3UhiJRTF7BTW+jv8NEKBJN5KyH/aKnMu9SG+lyG4XzzNEn0xCApAOlA8OTY5R
         pSkMek5oYcd+IY2zamRmUb9jLlAJ+5iKSJ8rUG/d6e8Ollb9zyp3JJZsuQe6gvRv8YlZ
         zrmw==
X-Gm-Message-State: AB4q+uE40AGfxCkhPZaIAtTIF28d4/Qs8Saan9cch+JcB2etL0LVNq8m
	TgOviDJ5ZMloC+v9vh59sk3w6UqMhmca4NTF327tnBBi80eErXsvAKaHCAllHLWdSvwgLe3z3qW
	6UKrs1k+aXxxNixRXe+9QrqbuugNUIGxkQB7/VCIGN+SzISOJimBYmacMxQ==
X-Gm-Gg: AZFdTZfFan3kuPe0z6xhCZ0S8ybVMZbecJJp6I4TwD8LlMy0fMWesqCudIpOlsM7mPT
	GrT7Gsa2Zg01aMkqQJAFpPWnVzCB2CQ485DYPQTd2x0RSW7w/HFJXjExMVO2CMbhsA444L7mlsj
	/qq4ezmegcbhqsXmzqXwiyxeD6cFfmzgjk7IJ/DG19XVATwBMWGlg2QbArCtyUk5f6r+eDznxbc
	+yypWGBktThUlfbL80kwnnW2q1ynoN/1Lk30WE/7Ta1WLmxm2HvXz30sCdfba7oGfvNq84UCPVo
	yyy3M0+70kUbxjMYARdDoEnZHZAB0hoVG4zBg40mTn2rn1gBgo2g05AmopL7gf/UAoynBPAAIXo
	Q8hOqw3lCxXb4RRrSJQvzRJ2cfAigWbqOX4dszzan3XlPkwzLBDxpha+KaKNZk08I8ceOutVUP+
	da4q+mLNY44VcjpB4L70KfhugLUc7JV4UqJjGWxTR9lx1S0G06A4aQwdik3vVQc38aP0WkNR6p
X-Received: by 2002:a05:620a:459e:b0:949:6e15:e1d4 with SMTP id af79cd13be357-9562cca570bmr703079685a.56.1797985098881;
        Tue, 22 Dec 2026 16:18:18 -0800 (PST)
X-Received: by 2002:a05:620a:459e:b0:949:6e15:e1d4 with SMTP id af79cd13be357-9562cca570bmr703072885a.56.1797985098168;
        Tue, 22 Dec 2026 16:18:18 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.18.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:18:15 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:17:10 +0200
Subject: [PATCH v3 16/19] iommu/qcom: add the MSM8974 instances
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
Message-Id: <20261223-msm8974-iommu-upstream-v3-16-4a3c5e71e61f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3456;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=f6wRsAgOaokmuTKIPMnCA6Fr9g+CWLNemn4barWC+CI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxMFznB0OieTK6DWEE2ZgrtBY/DLaJXkkxfql
 8YzZ+RY/CCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysTBQAKCRCLPIo+Aiko
 1XQzB/9hjP04+SJPoLzHBkFHZW02jCIip1rppjEpk9FXX2R+E4XBnOSD61/8jR8z+Jj5cMtU4/F
 1o21wfAw1kiLRXt8ec1J0wG7UuJA6ESLrkU31KWnohcGrnO3oEoLegS9S5PJc62QzJOP/fu4rz6
 1EnchkkvK6VeEwLfmS0eRTqqHsUuoJ0DH5bFtmbG9aEndKTU5hTXlZDohmYHoN/hA2Cnu3UQhlJ
 LoeMfXt51LrGXCy+EXLv05bptdSutsCuUndOIeaC6R1Ib3wnRoexobVEK1nkSfFfbHA5eMJJ5oD
 wtfUkMYcsK/q5x1FXUnFFgRSmyyqx6n3ZMPuQ+7DZ7bgTi8/
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: Yub0Ttj6KwiabRU-pDSR0fm5e5rng7J3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfXz6WhTjAwnONS
 e9yh/WZPWGbsT+YH+ZHHZH+Bb24pFuMCEgUsrYNbb3naxMj4J61/3DP61eESFKW1Bzt5n5fZ0WA
 0YdNX8cbYAZ3yAH3YYjUpOSGn3dUSyc=
X-Proofpoint-GUID: Yub0Ttj6KwiabRU-pDSR0fm5e5rng7J3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX0CkO4grTATi/
 fN36sIGufWSf5qCFuBerXXbQJ3Yp6bZdexOmEYUTq87W3zKrg2GS3EcR2b1nnFS8DZUDNM74cVS
 C3ivV9COAUDMDTH6oqJwerTpUev8f8voemnQQTy8yzuO+HRQ0I0jk64M8992K9hojiRIpWxhyu+
 36+twQBbemQljms3ZD44f1LuQvA+hSt0CRSaYPPsury67HE2DV/Wyjb48ZvFZk0w9o0J7HwjCMF
 cs9Eb2W9I64pUL2FVixBGeIkmW3AATtA9TFCGy2RtBQHQlZWIRVG0/4hIu8gmZBwwtkExNRmMsv
 94Gvw5NSxJcrz+vfeSDwFspmUNZAbiSrA29gWvOKN0nTV8Dav4Uoh6UMlbKQ2WaSxC7RTQRoUzv
 c/ngHNJbYgIj961mhKoQJK6VRxUreY+sTt44C5/kTFemN0uJTirP84wMDnxfUHwjn/WaGaAU5bg
 hHZ8ZpoAiTN8d4bHbwQ==
X-Authority-Analysis: v=2.4 cv=CLu/zhrD c=1 sm=1 tr=0 ts=6b2b134c cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=GQMCkeVGtYzpGRvxMagA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 malwarescore=0 suspectscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230000

All the infrastructure for driving the MSM8974 IOMMUs is in place, but
no instance uses it yet, so the display and video codec blocks still
cannot be put behind their IOMMUs.

Add the per-instance configurations for the display and Venus IOMMUs.
The camera (VFE) and JPEG instances are left out until their users can
be tested. MDP and Venus are TZ-secured (SCM secure IDs 1 and 0), so
only their context banks are programmed, like on MSM8916. Both use the
short-descriptor pagetable format with the AFE quirk, terminate faulting
transactions rather than stalling them and halt the micro-MMU while
their context banks are programmed, as downstream does on MSM8974 v2.

Verified on the APQ8074 dragonboard: MDP5 scanout works through the MDP
IOMMU.

Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 70 +++++++++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 09742d3e3afc..c724262d769d 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -1175,9 +1175,79 @@ static const struct dev_pm_ops qcom_iommu_pm_ops = {
 				pm_runtime_force_resume)
 };
 
+static const struct qcom_iommu_bfb_reg msm8974_mdp_bfb[] = {
+	{ 0x04c, 0xffffffff },
+	{ 0x050, 0x00000000 },
+	{ 0x514, 0x00000004 },
+	{ 0x540, 0x00000010 },
+	{ 0x56c, 0x00000000 },
+	{ 0x0ac, 0x00006800 },
+	{ 0x15c, 0x00006221 },
+	{ 0x20c, 0x00016231 },
+	{ 0x314, 0x00000000 },
+	{ 0x394, 0x00000034 },
+	{ 0x414, 0x00000074 },
+	{ 0x008, 0x00000000 },
+	{ 0x00c, 0x00000000 },
+	{ 0x010, 0x00000000 },
+	{ 0x014, 0x00000000 },
+	{ 0x018, 0x00000000 },
+	{ 0x01c, 0x00000000 },
+	{ 0x020, 0x00000000 },
+};
+
+static const struct qcom_iommu_cfg msm8974_mdp_cfg = {
+	.halt = true,
+	.no_stall = true,
+	.fmt = ARM_V7S,
+	.no_afe = true,
+	.ctx_restore = true,
+	.bfb = msm8974_mdp_bfb,
+	.num_bfb = ARRAY_SIZE(msm8974_mdp_bfb),
+};
+
+static const struct qcom_iommu_bfb_reg msm8974_venus_bfb[] = {
+	{ 0x04c, 0xffffffff },
+	{ 0x050, 0xffffffff },
+	{ 0x514, 0x00000004 },
+	{ 0x540, 0x00000008 },
+	{ 0x56c, 0x00000000 },
+	{ 0x0ac, 0x00013205 },
+	{ 0x15c, 0x00004000 },
+	{ 0x20c, 0x00014020 },
+	{ 0x314, 0x00000000 },
+	{ 0x394, 0x00000094 },
+	{ 0x414, 0x00000114 },
+	{ 0x008, 0x00000000 },
+	{ 0x00c, 0x00000000 },
+	{ 0x010, 0x00000000 },
+	{ 0x014, 0x00000000 },
+	{ 0x018, 0x00000000 },
+	{ 0x01c, 0x00000000 },
+	{ 0x020, 0x00000000 },
+	{ 0x024, 0x00000000 },
+	{ 0x028, 0x00000000 },
+	{ 0x02c, 0x00000000 },
+	{ 0x030, 0x00000000 },
+	{ 0x034, 0x00000000 },
+	{ 0x038, 0x00000000 },
+};
+
+static const struct qcom_iommu_cfg msm8974_venus_cfg = {
+	.halt = true,
+	.no_stall = true,
+	.fmt = ARM_V7S,
+	.no_afe = true,
+	.ctx_restore = true,
+	.bfb = msm8974_venus_bfb,
+	.num_bfb = ARRAY_SIZE(msm8974_venus_bfb),
+};
+
 static const struct of_device_id qcom_iommu_of_match[] = {
 	{ .compatible = "qcom,msm-iommu-v1" },
 	{ .compatible = "qcom,msm-iommu-v2" },
+	{ .compatible = "qcom,msm8974-mdp-iommu", .data = &msm8974_mdp_cfg },
+	{ .compatible = "qcom,msm8974-venus-iommu", .data = &msm8974_venus_cfg },
 	{ /* sentinel */ }
 };
 

-- 
2.47.3

