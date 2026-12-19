Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680951;
	b=rneFY6xpE41G0DYXMh/aAhgY+JS+L6Y+o3bFNk+5rxQ/h4+kO5jYuUVpZCuSugimPpHF
	 qEeOmwaYbY3+ebXBk9VI5y0fvWJ8dcO0259Tdwjlts9eGUsgm2+tsH/mazCJ91z0TdKFx
	 gXH9+Gmd9nhWmzOq6uNo31rCrN4TyxXGcG9v0Y/CZhy313A+/79h50Hnu2IOR2XOaxpiT
	 RP8UfDz80XMRu2D2zoLu7lLCf6L0vg0+NfWC3Y+tZf6lk5yqrXQ/HF3Cevk7GHxPeJGu2
	 b5dltbtC69jvASG/qpl6OYeclVJqY2mA9qZHKJXqyMFjv3nT/jj8PrioE9W4BG55SaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680951;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=U8oase6s2tT1GrCFPfZ9NLtx/ZdcXNXh8VccdmodAOE=;
	b=wrmS4o7wA6vTxhSVsxus3z643zIHHd70N5qpbuJZMexOI8K2SzhkhGv7faym62PVR3LI
	 rxc0JihcFMOjmjxA+WISS9b0GBWjxj7/yAWj8J57Lcmc0wt/Yoq0dPB7KIR28jlK9xfNk
	 4bfqRpOK2PCUlZR4EbvEBSQbBwXDcW/6g0lHWTPaRQWnqVcjPkdBkLJvcmJcf4ghHMUHs
	 ybC0j+08flv2l2WegyCDV3O/0NvLkTe4E78/NiD6AKCIJd07VCCqV70zzfc059PaDuk1/
	 hefvDazt51Xm5loSHqPeeafRAw/aB+qoiqC1v17tB1BYD30A7BU7QNprYHdwHnMSn3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ZSen3I0/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="TU/2o9QK";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EF41606A334
	for <iommu@lists.linux.dev>; Sat, 19 Dec 2026 11:49:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EF41606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZSen3I0/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TU/2o9QK
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6u16d4062032
	for <iommu@lists.linux.dev>; Sat, 19 Dec 2026 11:49:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	U8oase6s2tT1GrCFPfZ9NLtx/ZdcXNXh8VccdmodAOE=; b=ZSen3I0/GqHlh3ii
	Ldo9kFvLlcGM1t2hpuyEYmZnKwAfkv5gxgW31jrcMsMqUQX+H4IiBoKZY0Q40QhJ
	elzT7rgGai8/gY75AFFlpvVigK4XD7PQu2nOCKe6JQJX/JvhKjxNvLk+c1M6BYSq
	2048USy63mFlI2l7RiAqQx4656dHYRgtARQleKibbHS0MAX62gZJbfF7ypux+dwa
	QDqAT6l+MZZr3Us5XhbUCwGOzraEl7WGYRwRRzAPeoXgi+VrD6i5ux55FysLb9ZS
	iEZAjUYsDk+ymDve6+6hrTmJNLKrws9S0fQWURkMjNWYcMM5VaUgFN2cqnHV660Z
	+s7M/g==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj540t0r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Sat, 19 Dec 2026 11:49:10 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-946038e22f5so686906985a.0
        for <iommu@lists.linux.dev>; Sat, 19 Dec 2026 03:49:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680949; x=1798285749; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U8oase6s2tT1GrCFPfZ9NLtx/ZdcXNXh8VccdmodAOE=;
        b=TU/2o9QKZ/NCZUMUvstR1454TKbsUdFa9VeyCeBljqRBapJbWZwEF8uX9yxuJBwEaP
         dQlkaipb0UIqTYzCDC3klcynIs2cYeqkgfWb0e+T+tSEF0mveU60iyt+7Gq/kiOmIXun
         IgTkhTR2aR9RTQN90rK5bS8leYx6P53ui2wLVIPmEPrRpV3LQLMs000eZ1Qlm1Tqupls
         eHPnsAMk567ATzFCu3rw7YvzoQVCpMXxuPgmA1yreooooCVIPuNf+aCv6RJrBXPoQ/gR
         wPIgelEvqYM9CfFEfM+hN7eu8/shUIVDLJhlS33bXUXYtfxGorEn3n7ynTZFYM/GTtXz
         vpOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680949; x=1798285749;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U8oase6s2tT1GrCFPfZ9NLtx/ZdcXNXh8VccdmodAOE=;
        b=1SR6ts/LGS2GkX0QAlMK/o4Ju5Q9Y2T0xdYGwA6F5C0zxAe8hwgKPCYqlWCkoDuoii
         JLWWgk8fL0cC1eNECwi45H187Wqx0dtWv7Rq2C5DFGnk0ToxUO/wnu9s9IfFb2EEZhoG
         ZWbaj1GIxgrChY/WuBo0YznDja8PGJYKlnTQPLGBLJZyAEZnW/f+e8bf30V5v5Ox+2oE
         +XN8eY0Vy6KAPJRdWA8hGretc3Tg/BlNwvwwzGICpMpQ1kiks9Nrtrz0WjTjvAZOiqMU
         mQrj2OrwSOQmQLbbtcH4Wy9atstlTbDw1RkjVoKU6Vwf0goXjIfmxcvewCZIIbvjYPWy
         bB3A==
X-Gm-Message-State: AB4q+uGjBEZSnPJAl9R3oixDJMrUdNc9tciZtNsk8kWTal5cDNMQCyCa
	vhjKcTD1KGbyRF6vO7xzxYP4WeAzy6iQfHxXXFGon2ANKsQUz9gaUDgnNGIRxsAGn8FCwnKR6+Y
	CiCNglL8dI+2DDCJtSiOlj/lqLBkEkS5xKIcOuyDXxRdVY+bbPOPlIYvOOw==
X-Gm-Gg: AZFdTZciXwPlUg8K8gqfcEIbVnAPXTjMY7NHzZZ8FjNUYQH4ZkW/9KC3zDCYCc+BQ0H
	SQRqOoC+bwDbwD4oBwk43ouFPwG3Tj5DuDq4hRwx5uJVhUhvsFNkNPCnq0Gb3hZSO8a6KZIgAWZ
	hsyHGrIPMOy9ace18aswF+xoYApQF3twD/daABObuuiE5a+Kvhu4FgD5xM44JtB6KzDCJhg1Awa
	aFEy1wKVRlfiySyHRM0IuZxeejXi0Koa9E5Z2m9ioGNeedFMScv7TnQVI/u1tEv4TkdVqgSA4hq
	w5w8x+o+cQfHs7jSJVsaAMl2Y9FEzGUiaBSXIreB0/GcZdj/44OrAuhgV7HgFIgcDeFX6xGqgSn
	CM7e6jIsjAeVEi2HbH5BbItK00+evEfZQ/1/P3sWdIX3cDL698kPCvL8dRpvth8quQ9YABrBvm5
	83aLxlZJJh4QdS96euuW4JkZ9ZwxWcBAz3pdIz41rlYmtQUEYbcj/qEmsmMUuj/18sVoQOdEjI
X-Received: by 2002:a05:620a:4692:b0:94b:890:cca6 with SMTP id af79cd13be357-9520537ecc1mr197594385a.0.1797680949482;
        Sat, 19 Dec 2026 03:49:09 -0800 (PST)
X-Received: by 2002:a05:620a:4692:b0:94b:890:cca6 with SMTP id af79cd13be357-9520537ecc1mr197592085a.0.1797680949062;
        Sat, 19 Dec 2026 03:49:09 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:08 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:48:48 +0200
Subject: [PATCH v2 01/18] dt-bindings: iommu: qcom,iommu: document the
 MSM8974 IOMMUs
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
Message-Id: <20261219-msm8974-iommu-upstream-v2-1-12882002dc07@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2379;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=rSb8yo+X/i0kMXI4st1HhQtnucZPeB4bc3almf1yASI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJm8mgJy1gtN1Sx9tmZ7CQPsul5t/1p3S6OEzm
 5x/uNVyD7OJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZvJgAKCRCLPIo+Aiko
 1b2bB/9Ukn1mPuykH26L9OZLdaZ4WnNXemE7evPpp76JGQwgcESzKEAuxceWiRyY3R4pZ70EZeS
 aGN7UMX0MkiDokx54yhNFxu/9JxoA242wGvTjPBFLNsy3CWwSAP92HXOOGyl5yuyjf7bAH06C5S
 v4JXbeONcPBp87asSI7rgD/p8f+TgDUQodl+52I2mYGcQcrIJnyPoSGpqryA8alTMPrshvuwm+c
 jIZv6PnwAluhaZkNguPsx+H2DlH/5BG241bo7N5XW5aw0oM0+oBkUdrrgdI1+trxJIJG6onei8k
 XSe8loKK4FNNuqPv5drc81Vi3T7HsUhKQ3mLb4jR/x+kfZRf
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX9q34mqd5S6EF
 2UBrHIUYmmEKzcLWx3LbQaRkh13hEctjJDQDckaLkz4rQEG87mpNiIBI5zg589opYuDOeIoHrSc
 D0OFD8zLr7g/yV79OjyE4Sec5KyokEL/nsP5Iy49fp8SGpacYaftLfXwZfvNRW5GVpSF2v6+24G
 Zw+tQfwzma3f2MWG+sIlN7kF1Lizr6AC2wwU8MfRFoh/fZe+GrleeBdHUyLWUvf8T9pnVgaQ4jf
 xNg0scG2Q2s6QTSc+OP2Xj+sDf5M3opQgsoMC9Hq9FxJFj3Q5qFvX9PVa28B9kTYgzGoUD4QHYq
 FY/H30Y5qjsIrNZxjfUeQ32QX/uNlG/D5JG3CWr/vL5oeKI0GpD1dfli6jGmCLHSGHjMOi6B2a7
 10Hd+neCOfArOS9t0wNm48X3ohkgtyXMOevzU1jrEdV7HlIxS9HqNhFG9g1Ebqha60EQwrdMh2I
 OhYScKaj7ReytYCuAPg==
X-Proofpoint-ORIG-GUID: bE0EdVakmUYRmHRXOM2UJeuZ23zJsWj4
X-Proofpoint-GUID: bE0EdVakmUYRmHRXOM2UJeuZ23zJsWj4
X-Authority-Analysis: v=2.4 cv=SNXXx+vH c=1 sm=1 tr=0 ts=6b266f36 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=uH0Z0aBIs3YeuDoxASsA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX2xV2roUvVbj6
 3O8fYUPX4XC/obMulwwrk/W8UDUbcI3emi1VQIdI8FxNLt79QizFh3fOFRz9F3VN07dm5EUi1nE
 DMUKL0WNEIz4nazZl30J2h/nMU1XaIQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 spamscore=0 priorityscore=1501
 phishscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046

MSM8974 has several IOMMU instances, based on ARM SMMU v1 spec.
Nevertheless, the combination of implementation-specific registers and
the way TZ and hypervisor protect those instances make them not
compatible with the normal ARM SMMU programming sequences (nor with the
MSM8916 and later programming interfaces).

Add per-instance compatibles for the display and Venus MSM8974 IOMMU
instances. The per-instance (rather than per-SoC) compatibles let the
driver carry the per-instance prefetch tuning tables, which are not
derivable from the hardware. Document the meaning of reg on these
instances.

The GPU IOMMU is not secured by TZ and is driven by arm-smmu instead.

Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../devicetree/bindings/iommu/qcom,iommu.yaml       | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/Documentation/devicetree/bindings/iommu/qcom,iommu.yaml b/Documentation/devicetree/bindings/iommu/qcom,iommu.yaml
index 9952b9da9a6a..e028006aa4e8 100644
--- a/Documentation/devicetree/bindings/iommu/qcom,iommu.yaml
+++ b/Documentation/devicetree/bindings/iommu/qcom,iommu.yaml
@@ -31,6 +31,9 @@ properties:
               - qcom,msm8953-iommu
               - qcom,msm8976-iommu
           - const: qcom,msm-iommu-v2
+      - enum:
+          - qcom,msm8974-mdp-iommu
+          - qcom,msm8974-venus-iommu
 
   clocks:
     minItems: 2
@@ -51,6 +54,12 @@ properties:
 
   reg:
     maxItems: 1
+    description:
+      On instances compatible with qcom,msm-iommu-v1 or qcom,msm-iommu-v2,
+      the optional "SMMU local" register region, used for interrupt routing
+      configuration. On instances compatible with one of the MSM8974
+      instance compatibles, the SMMU global register space, used for the
+      implementation-defined halt and prefetch registers.
 
   ranges: true
 
@@ -105,6 +114,18 @@ required:
   - '#size-cells'
   - '#iommu-cells'
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,msm8974-mdp-iommu
+              - qcom,msm8974-venus-iommu
+    then:
+      required:
+        - reg
+
 additionalProperties: false
 
 examples:

-- 
2.47.3

