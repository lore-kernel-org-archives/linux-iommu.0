Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985111;
	b=sxdE2ZCN/gEhfUdVHQb38y/nnDQZ6XKh+Xe6gSkLgf6DslHNvuEQJfDPDXgs2aUT9vVO
	 25MXw5O40voSE0qo/pQOlI8HEG/woLUWa64OdV00RHbFICTh7ksix09N9IsUPXIBj4opS
	 mA65JT9icsFnmO9rDtWuWiNuvXVIJQp4SsCxuF447hbKW5cNrCFddks4J145xBcMYBu1m
	 q/akEF/NK4ReIXNOT6eFmgptELR9swrR5i2o0TaSADtSLgW6mIw+h9ci6NeWqzQGCNUjv
	 H6XYg2VSKk/QOhG4u0Ot+CGPM33pEizspRsWi1/uBAbJesVPebllMxN6E/88sRnmBkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985111;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=h7iS9JBj703d1Xk1PW9qhCMZjQ9fm6lqOTLVCbLXmOc=;
	b=3pOyT97qblV2YaKSpfXHKFIPsB0N2CNvSv1uBy1oSS1eRi2147Xdk59NSw+XO1e1nanl
	 m4Qy4g57g2m0wYcLolexZ9x8hvflqrxkJL4fxSx8G9Az6QCmEAV28tnizEiMcwnfXnjzw
	 HEMNnwGpcwJxn83Za8AgZXkNjuuhYqNVQIwXe93zDoMFw9EHIzzDdJNe1o6h/IwDnsckS
	 OM6r7yBEYivcCfAC0aEaWBG4QurPNQfvZXNB73NF4Yeea3IbQBm/pgQD8fOKyMgtEWDtj
	 EAn2nqPv0J3P9n4Mz7vzwBCkjM1SiWqpEsbZNGobhO8ltu6unhFgaNwR1RiyFdKndAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LcSLDHhn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="T/7YBvHL";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64C65606A336
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 00:18:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64C65606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LcSLDHhn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T/7YBvHL
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKaLUC3718932
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 00:18:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	h7iS9JBj703d1Xk1PW9qhCMZjQ9fm6lqOTLVCbLXmOc=; b=LcSLDHhnaMBgfEa8
	SZbxySl7DnAJICRZi4Ro1BL/gOV4RNsr0f2s73xQJUfFpZi1M8VQe5XjNu+FbLBK
	516UbtPVKU9dsUQMM5MTvLnKtGILowKUoIpk4xeUDVmrIRMUzMxOOGvhb40O8t+/
	ufPD1Y6nHK8Ajq8DPuKY8eY15rp8UXB7jS1H8pe8y7awkq3Lmn7HBy0CuEqL/TVs
	jpCfVZmFuOczLH7vraMgiLji4smwYsYypXJe3PiSNZsyXYk9/mgzIYWREeUvrdnD
	TO91hs4N3kHKQDkI/RkjaMwsJBYPOooJJ4iX8ePchAzIZ+8qS/5db0V4ogAWpWyu
	6cXTzQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpc42tq3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 00:18:30 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b0b5cdadfso287911185a.1
        for <iommu@lists.linux.dev>; Tue, 22 Dec 2026 16:18:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985110; x=1798589910; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h7iS9JBj703d1Xk1PW9qhCMZjQ9fm6lqOTLVCbLXmOc=;
        b=T/7YBvHLzUCpkOBA8UpFWrTsCpaVFRH1b0wxKOfnfeJvz4YGfn17H34HV1D1b7K2o5
         CSdbzl2qJraYIXKQ+NqTG6YV9gPCE4+vq9fHlMS6JrXmZ3COjS5o4i5iGhYqq5p/n0bV
         g1nYF+5P4KAh9hgbAqqjEEvVO6zjQ/BFRLe8ZfexHdgtjPZ3w2VB2tt087YPzRbQJrIy
         UPRa75fNy7yvbj3AN/gp62E2mqSpB8KKa9+yY3YzhwjNsOePAP/D4uc0SUgvd8bg9hTx
         tyNLgCSH0irJpgWPoI1n9sJogOYyByR7JStXqTRjH1fxKcIwLPred3t4nLFyngneG7tE
         WUHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985110; x=1798589910;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h7iS9JBj703d1Xk1PW9qhCMZjQ9fm6lqOTLVCbLXmOc=;
        b=c/5CXm/1Csfi02nut3EV8DSfKnY0KPps9o6319sRrKy+J2wwrBupo5n40KBw6T4xkU
         cWtHunfIIndcKVE7O4AnFZh9HfLkv6S1L7YlQayEnpDtEaB4aXty/w5mBWBL8C05fy6C
         ejGHqYDgEWOHqW6KAXxJP9i+zuwvE8ZxJjoBS3V2//8xIJmw4ENB8KnTAyioJ9pJrOEE
         tOTS5NDFwMiNvmX/IZEXuogW/LuoGSdSelETpQRbFXaTwsxx+66/PnQoYepYzDFYkGOZ
         y3czmI9in4do6VAdZtRM8PjccGLWUmL8jbKiVDgCBNILAnZXDVrvxTGrQBXF9VVrL1g5
         66Zw==
X-Gm-Message-State: AB4q+uFqxYO0P2H+tvvaL4OvqbeIukmf+yp0FqzBUq5tUO+MFE65/zKQ
	U5nGEiqzgjFRNHkzZX+MGEr5EZTcJP3X6yx0TQvud7iW03+fShRZeUnq4t8ha2htQVqlL6xgx28
	g4XdVKCXbl8rip1tv2oaZLgSqtOaIQOtQC7KcRfQVjgslZzxji06h9z+FOA==
X-Gm-Gg: AZFdTZd91+OyMA3N5/afAWrM4wXLUfxAjvXu10qYeFxEr/z4gay7iZImjsrDhvZREcS
	W2j2BtGSUaWyyb+gZGFuc2Vu1iZN3oJ59udO8tqkHI+OaxoANBWIwtJ7dzjLlyXg8Y/VPJtJ3MV
	S1cu/lCWlQ+daV5+vy/HgkV37Ba4yG6XiwjIERlwpyBwefOLSBDN1HdQZ/XhgoYXexvw5I3CrJO
	E+nyck1CPZJq0CA/p/C6RnoPWSHPNIUgzyxWEkbTe7286GYeYNqg3JJFygpl2yHI53+Kg2hHwKS
	nZumDXLU7SZr9BQ4WNmkgzY5H0howIEWmIhcACfsm5WHvLuQARD2RSOHpJ3abuf5GFYrZNrS30F
	MREKoJ5EjdSWL1QsXe3+seYDHjhaaZABgIYLAtAaJAjWnQBSVUF+tp6Kkhx32iGbkwdJjvpB7B5
	qXYmJJdk36cBlFR49rGVsyzdvZCIgBXtpDewk43frhpnSOGVt6A3+RG9tPy63/Merr1T+DUTmv
X-Received: by 2002:a05:620a:28d4:b0:953:7f8f:94c6 with SMTP id af79cd13be357-955a15b8af8mr901278285a.13.1797985109556;
        Tue, 22 Dec 2026 16:18:29 -0800 (PST)
X-Received: by 2002:a05:620a:28d4:b0:953:7f8f:94c6 with SMTP id af79cd13be357-955a15b8af8mr901273185a.13.1797985109023;
        Tue, 22 Dec 2026 16:18:29 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.18.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:18:26 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:17:13 +0200
Subject: [PATCH v3 19/19] ARM: dts: qcom: msm8974: add the IOMMUs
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
Message-Id: <20261223-msm8974-iommu-upstream-v3-19-4a3c5e71e61f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3922;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=RS26wH/cTtet5PWraTdbTnOFnS0yNR6n13kYbT+TtiQ=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxMHRPNtkYs+BhiPMXZG6ZniijMZp/WGN2u/O
 ivitroZG+CJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysTBwAKCRCLPIo+Aiko
 1b4HB/97BRfWEf85pJTU4FPGEqmn8KjV8WsUGP2Zqg+n7oVApMTc0K6FsI2XRZ50bSOGfd7X7AQ
 3A68YELNQOKpha9yPg2dugIBboZj+lARYApXcipEbq/tZfGYsqZRl9/2C32F7b5UWR7Ik/HdVsI
 Hf5BUK47v9qXjokbxxM+t+NzgggoN98M6tk27DNeQZbV4mNvFCXcwzgxAVdgCymVzmemYdHHfcd
 XICf1zFkcpS6ixXhmyj5i5KuHoW4rLOCj+Y5qIOmQaeslUV5TgFPwmC746QrQgLw61fsvXWipqm
 v6A0vxuupipAcsc5OW6ghr5rYjDxp9wRRvH9m/LIwtuhai+Y
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: nHs2yUcrgmW2g4cNu4xTO4l8l0q0OtNa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX/P6cDYxb0zZW
 G8WwVM/bccd1ZgsVNsF+275vjOOJUhnQ+JZhAkCI4rBicSi4hZ8aTQiIkEmDHuReDqMgljgmGcM
 m4V3NynXBXI1eDUiNoPsMhAqWpwMonSDVB53mtxjaWec4RLKK4z86kHzk7EHbDZP3/2wVnj8jLq
 z9tm9JmDAC2yZG2zfwfNZ+6r6O6OvEWJQdZwn/heMlPsbudIam8MCp4uBhNiq24FOe/0quHO0HU
 6+kb/zwkG6x5A3YScz55P9T7GfprErPBmnf0iTHXP8Yxm0ERziC6yD9sWcWJEVpCBNBhafr2Sev
 EkfCTbXUyxf6B5HnlcM+fXYZyTeFyR1SgYSraMD6jYwYs7qMBahLVidJ5qle4lee1uzSdIAQP2w
 8+rFOBahlr+tFhv3SEL99a4UoQsrkpqxxp5CwoP50SBooX99f2y437YHAszKtwHdeu3dzA4u0w4
 iYIUrL/SrrjgsRkGw4A==
X-Proofpoint-ORIG-GUID: nHs2yUcrgmW2g4cNu4xTO4l8l0q0OtNa
X-Authority-Analysis: v=2.4 cv=Sd5i5fRu c=1 sm=1 tr=0 ts=6b2b1356 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=5oyyMpkzxQLgYe2Amf8A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX8D3Xcuy/VKwl
 MIjT/xsEKKLA9GGwCMo+oqWVUdLtnfZihSdCVHlSetQBDLecZVmYXqdW2qGFhgMlZOFe3zY/dGp
 WpEea+C94gbvOYv7JagQEqx6k+SzbZ0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 bulkscore=0 adultscore=0 lowpriorityscore=0
 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230000

Since the switch to DRM_GPUVM the drm/msm driver can't work without the
IOMMU, breaking display and GPU support on MSM8974 (and MSM8226).

Describe the IOMMU instances and point the GPU and the MDP at theirs.
The display and Venus IOMMUs are TZ-secured and follow the MSM8916
qcom_iommu convention: ranges points at the context bank array
(base + 0x8000) so that context node offsets equal the context bank
indices. The GPU SMMU is OS-managed and is described as an arm-smmu
instance.

Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 74 +++++++++++++++++++++++++++++++-
 1 file changed, 73 insertions(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
index e405cf754c57..6b50782b22d6 100644
--- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
+++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
@@ -1969,6 +1969,8 @@ mdp: display-controller@fd900000 {
 				interconnects = <&mmssnoc MNOC_MAS_MDP_PORT0 &bimc BIMC_SLV_EBI_CH0>;
 				interconnect-names = "mdp0-mem";
 
+				iommus = <&mdp_iommu 0>;
+
 				ports {
 					#address-cells = <1>;
 					#size-cells = <0>;
@@ -2136,6 +2138,28 @@ mdss_dsi1_phy: phy@fd923000 {
 			};
 		};
 
+		mdp_iommu: iommu@fd928000 {
+			compatible = "qcom,msm8974-mdp-iommu";
+			reg = <0xfd928000 0x2600>;
+			#address-cells = <1>;
+			#size-cells = <1>;
+			#iommu-cells = <1>;
+			ranges = <0 0xfd930000 0x1000>;
+
+			clocks = <&mmcc MDSS_AHB_CLK>,
+				 <&mmcc MDSS_AXI_CLK>;
+			clock-names = "iface", "bus";
+			power-domains = <&mmcc MDSS_GDSC>;
+			qcom,iommu-secure-id = <1>;
+
+			/* MDP_0 */
+			iommu-ctx@0 {
+				compatible = "qcom,msm-iommu-v1-ns";
+				reg = <0x0 0x1000>;
+				interrupts = <GIC_SPI 47 IRQ_TYPE_LEVEL_HIGH>;
+			};
+		};
+
 		cci: cci@fda0c000 {
 			compatible = "qcom,msm8974-cci";
 			#address-cells = <1>;
@@ -2191,7 +2215,7 @@ gpu: gpu@fdb00000 {
 					<&ocmemnoc OCMEM_VNOC_MAS_GFX3D &ocmemnoc OCMEM_SLV_OCMEM>;
 			interconnect-names = "gfx-mem", "ocmem";
 
-			// iommus = <&gpu_iommu 0>;
+			iommus = <&gpu_iommu 0>;
 
 			status = "disabled";
 
@@ -2212,6 +2236,54 @@ opp-27000000 {
 			};
 		};
 
+		gpu_iommu: iommu@fdb10000 {
+			compatible = "qcom,msm8974-gpu-smmu", "arm,smmu-v1";
+			reg = <0xfdb10000 0x10000>;
+			#iommu-cells = <1>;
+			#global-interrupts = <2>;
+			/* context faults are signalled on context interrupt 1 only */
+			interrupts = <GIC_SPI 229 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 231 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 241 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 241 IRQ_TYPE_LEVEL_HIGH>;
+
+			clocks = <&mmcc OXILICX_AHB_CLK>,
+				 <&mmcc OXILICX_AXI_CLK>,
+				 <&mmcc OXILI_GFX3D_CLK>;
+			clock-names = "iface", "bus", "tbu";
+			power-domains = <&mmcc OXILICX_GDSC>;
+		};
+
+		venus_iommu: iommu@fdc84000 {
+			compatible = "qcom,msm8974-venus-iommu";
+			reg = <0xfdc84000 0x2600>;
+			#address-cells = <1>;
+			#size-cells = <1>;
+			#iommu-cells = <1>;
+			ranges = <0 0xfdc8c000 0x3000>;
+
+			clocks = <&mmcc VENUS0_AHB_CLK>,
+				 <&mmcc VENUS0_AXI_CLK>,
+				 <&mmcc VENUS0_VCODEC0_CLK>;
+			clock-names = "iface", "bus", "tbu";
+			power-domains = <&mmcc VENUS0_GDSC>;
+			qcom,iommu-secure-id = <0>;
+
+			/* VENUS_NS */
+			iommu-ctx@0 {
+				compatible = "qcom,msm-iommu-v1-ns";
+				reg = <0x0 0x1000>;
+				interrupts = <GIC_SPI 42 IRQ_TYPE_LEVEL_HIGH>;
+			};
+
+			/* VENUS_FW */
+			iommu-ctx@2000 {
+				compatible = "qcom,msm-iommu-v1-sec";
+				reg = <0x2000 0x1000>;
+				interrupts = <GIC_SPI 42 IRQ_TYPE_LEVEL_HIGH>;
+			};
+		};
+
 		sram@fdd00000 {
 			compatible = "qcom,msm8974-ocmem";
 			reg = <0xfdd00000 0x2000>,

-- 
2.47.3

