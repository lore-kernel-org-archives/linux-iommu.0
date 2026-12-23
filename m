Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985050;
	b=Z/rzK/Xmtv6OSsvzeVswwPu9yFRvW+b0ei8eTJSZkAWncbMbr+fXuxuFfxgtS41V2j8p
	 JQyQkcddypp30n12s7kYF0mGQUO85VDKE325z/KEco2Fw4m2J0j/4HQmeEBixT/hvILfW
	 r1o3Y9jBMQGG0vl2ZXHUvsMNZAeyBQmHz6Mj2AUhktA7BNequ7zhBIc9JVrdZuBeQajmO
	 7eeUaPn/OZ5/2zoyi267IWt8WrMFrqOPMaUU3ecwQs5EED3CKcS8Xsa+Gs2bJrt0/WMxR
	 HRildVJJ6rVREd+ZSGDry8n0jYyejwyiU2XLj1hX8JITy0dkWpVwJOsiMytsdfh9lPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985050;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=so3uczXm4RJGfQdD6uPSM3CkII/rSMcTEl9A+IlBMpc=;
	b=tp+tN/QJRTeEse9+hlEoorf6k+Yz9PjqVhFtABshPIXE17KyLSXbT5q4ps0a2Zqp+Opa
	 J7G0ET+VVFyrfihSvGQhSoBFCXXvtb+FNWrlJ8dAEGRAzGeqq6cxVTyz69k0/rQegrO25
	 k6HSN/UGc0OPn4PbL3AD6S0d0MpLSGthm+ZXq94iaR8N3gl8caqki74iZhxxFfI6FiHPr
	 BhECcevSDkZfQKpsRxGBeCbHuLuH9XqX2sIVOuWlOJcCHagxNqaAsnJIV+12U3EMrbCeJ
	 b6xxruwQCLTpKrRcy8bQ8/YnXLcZqD4EQ+L8EJSioWNYG9FM2ZAfOb3+YKvELnhlBnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FKpGXPbT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ups4Arvf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B80E606A336
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 00:17:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B80E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FKpGXPbT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ups4Arvf
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKaBWJ665964
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 00:17:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	so3uczXm4RJGfQdD6uPSM3CkII/rSMcTEl9A+IlBMpc=; b=FKpGXPbTp/YUhecZ
	ieOiY5ZTrpzIr8EzvYRimHWzPlNCBi+qSWOjegpWvElyG2hElFRFFn9IL8XfOp+O
	IJ6PiDoDWouiGv3Msy06+dBZbDSuAXlhJRo9/qzNU9lrQrkYnzRft2Cc6O417pp/
	1tjmG8WwfX0uzeO0ioTFe7nQMX7sQIqAsc3huNcKPlmD3OdCE2DAyjwJ2AwlF/iq
	74cbey1K7AzJOW6O4z/qm3e1rIaoEWUJIeTTGW2nw8pPZTXO8XyEu08sRRp2CNvo
	4jnoiALrWJ50dbghnz/0/H1fNzi1GX2GZ3GNQyHgp9E6VldiTAlLHN8kpTtU38es
	36B6Rw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpww2r9x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 00:17:28 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f37c94ceeso269898585a.1
        for <iommu@lists.linux.dev>; Tue, 22 Dec 2026 16:17:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985048; x=1798589848; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=so3uczXm4RJGfQdD6uPSM3CkII/rSMcTEl9A+IlBMpc=;
        b=Ups4ArvfElAIUEGndYXO5WckI/9ytX+dqAhZ5QprDCPJ1jIyy+imgO+30Ah61paHZ8
         C6rpqMol2UqCcGiV+zpKYhs7NspHpYAly8OqeD0p7l81ytYVn1P34LyUgWtKoz7Zxpko
         fAYX/z7CmZzIofQS5yx2L9yD5dPUipQVOFEfMXYiQ5WVh2rdzNmdcGEDqhhlsE3v22K6
         UCSi/S8xOPtdLPGoNecLMD7utxXZpkCIrX+BxHxQNM9QwUT/E9mbQFaXxr8+9s+IpNYs
         4JbKZrOq5YFJbvADjZC8OezTgzNmwIMJJECMnE1o1ePxmrIfIHWPz1+wEk1St5ipga6r
         xZvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985048; x=1798589848;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=so3uczXm4RJGfQdD6uPSM3CkII/rSMcTEl9A+IlBMpc=;
        b=iAozR0ArI4BKOYB+LjVXyD3KrtMNztpYZZXO2eq9Q0eDfrMnqhAj/g4Bppw9w4FOvZ
         M32T2Ta7R4TVNVOq+fkO3sr2aeWCfVy8snM18Nql65OHI7XiYqVyzKQWdkARNlyM88KI
         e3MtXmPj+a2fCjzJbafLNkFqmnNJLYkzL612w1vV727fgaCQiOIWvngQP2XEemrjQjbA
         CeADNKHT7TBFzcv0frhhbIUSair+zl/HjNgKkR8Rjp1RstbKAiRiqFY7IW6UMAvEg/Ly
         qiTiQ7WAfmYTjH4FrEpqEQrrRgQJxW7bYyX9DY/thX0IHxn4sSqdlYknGQXY9GxP7yeu
         dIdQ==
X-Gm-Message-State: AB4q+uEfU9QU5ZozYA7w2e8k7QF3B8SohEnZWqFt+YPXqdWHEJPBzXTu
	0f5o8Jls2k/t/WU4TTQkVDWqIPJVdNSCqeZayhW287JLzBDOw0bG/lPe3AtHq3LodPTGvhEkOeG
	eCo4kZht6qLRdz9vfg1pr8ptW3VyjB6h0jB09dNlLlnc2SGJuMWiL4FXLGA==
X-Gm-Gg: AZFdTZcRQkEo9on2TgmYqINkIkiuX/GTWAHWrlCwzX1rLdwAGHG4VdTWj6Do5d48drD
	WhyztAQ2F5qhdjF7EbQZ9Z8mWG8r81pbrUELKDWmPydtZZZJ65mxBUi0Sn5zKFNapUW3Ao+m9UO
	Qfl/qrzR88cmDNl5KmQcUFmyLmDkqdOlonRgYNjN08wqqdNoqGXfWy5eL6sTtAU/HBfZUDrkpDO
	s7I3OCDGH3vy2YRIN30Vxlc/xHiFRCnMuc+BkKL25Ijkhp2WCQD79ibxBMp9R5UZ24Pb+rzWKUG
	FEk3lE9XrrgKrEG9pznXzTDGUQXPIVL7eigex6aEnIITq5ADnJ0Muca+8sz3Tl2ENRtpWINSR2m
	elLxfHOTHjWVnFJz715DVX/ktLhrkqvukN5KH3S3+tijUwY+Azp5G/aVGKSwAzYcgIZeFG8TIYC
	iJURIJL5kwuH9cVxhJ6C3+zinTE0Yzpvg50KZaX8f0YV56qhUYvUdwp/3Ojogs7ldTxqD8s9ng
X-Received: by 2002:a05:620a:44c5:b0:94a:7620:2b7d with SMTP id af79cd13be357-955a29245d4mr870371085a.33.1797985048290;
        Tue, 22 Dec 2026 16:17:28 -0800 (PST)
X-Received: by 2002:a05:620a:44c5:b0:94a:7620:2b7d with SMTP id af79cd13be357-955a29245d4mr870364985a.33.1797985047681;
        Tue, 22 Dec 2026 16:17:27 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.17.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:17:25 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:16:56 +0200
Subject: [PATCH v3 02/19] dt-bindings: iommu: arm,smmu: document the
 MSM8974 GPU SMMU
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
Message-Id: <20261223-msm8974-iommu-upstream-v3-2-4a3c5e71e61f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2577;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=1q0nZRii/C9Q/yDl5qe3H8jMSDrYCd2Zca/AzcnNKWs=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7a20F+3bJdVeRM3fk2w89dNWCOuHOfi6n1hTYV7W/Zru
 8wfuTM6GY1ZGBi5GGTFFFl8ClqmxmxKDvuwY2o9zCBWJpApDFycAjCRg5IcDPPlk5KZPhYsjZaK
 UNT3ntK6+rKYn+cCS4UbeiYn2p++M+LyX1F/qEI8QeevDMdkWeP1SYtebGh8aLHk/LsfKS/Vb59
 8eTb8nkV0Y5VlGcPj9jnHv6juT7xZbTlz+7qd9RtMeLj866dUn3J0efJP/FuE41NGtvduUw5/Yo
 rac+zvvVMu0fy8RkHiLjOafNSqT7Qn3XjzavuzRRWCa7ZyXxP3Z7mX6/ho4ufbnROOsltMlc6eV
 R68QMYuo11xnaJ0RK92ZuWZkETJ8uXmXMWizEK8lcKv1k7ZuXqiY/zFBClxI7sDXsWZM+57Rieb
 nfcq5GC10L4Wm2eq9m/dNB6JPQfnLNtv1akT+lVkH/smAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=PZxqFShd c=1 sm=1 tr=0 ts=6b2b1318 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=-la5uaanGVsnxGgjJXMA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: ptUeBHCpD8ddD5MoajsKj1PvuVDHoBcR
X-Proofpoint-ORIG-GUID: ptUeBHCpD8ddD5MoajsKj1PvuVDHoBcR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfXzNQgv0hmtEep
 3OWW1ypcc16zlCR5wuMxWCnIr0mm13V8R7vb/bYzpfQ6F8uIxyiVq77x6c9t0VPtjEQXLRXehPQ
 CaVr9eyte6FRyLBltO8Zn0ImiR4R0l0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX+c54Wq+vXYJ/
 xo0A8E5h2sfXYOiQMmu6viwogYzIgfiEUP8/iJM6bD0+fhaEleG6GLIly2e8/j9BwO+0gB5eywi
 kf37hlGFWZggAKHHI2Nm+dkHv7PBaOYVGc25TqUrupFHYL2+H1Om4447ALyx2MtD+JOBtxoQaGc
 kBlQbmJA3oecyhOSPbqLE5v2BOR5iEFKLWMQIDCLp42t959USOSt/47YGp3JW9G1x+Ivxw/q4F2
 8B9jX7uDvOSKmLkkRy/gJq96pfl4R9SShUv1UJ59sJNiNWqpQDQ7K8g/ncOFGRvwzXkULQfrRtm
 kuhJw8KdGHlhtRu2ri4h2DbXj4P3eenTpH+jRGYO66xI0ism1f3mCnfvj0945EodU6eeP+q8txA
 bOYkMLdvHaajowo9NO1m+tyYOuv4ZZbSnln/5tc33MLFv8NCQB3ZnzkUWhYO4pgHRLwKD37ZRk5
 qhYL/kqTJ82KOfGn0MA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230000

The MSM8974 GPU SMMU is an SMMU v1 implementation that, unlike the other
MSM8974 IOMMU instances, is not secured by TZ: the OS owns its global
register space, so it can be driven by the generic arm-smmu driver.

Add a compatible for it. The hardware raises context faults on context
interrupt index 1, so the context interrupt list has to cover that
index. List clock-names before clocks, as the other entries in this
file do.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../devicetree/bindings/iommu/arm,smmu.yaml        | 40 ++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
index e486d369c760..3799e46d0fe7 100644
--- a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
+++ b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
@@ -169,6 +169,10 @@ properties:
       - items:
           - const: arm,mmu-500
           - const: arm,smmu-v2
+      - description: Qcom SoCs implementing "arm,smmu-v1"
+        items:
+          - const: qcom,msm8974-gpu-smmu
+          - const: arm,smmu-v1
       - items:
           - enum:
               - arm,mmu-400
@@ -394,6 +398,42 @@ allOf:
                 - description: bus clock required for downstream bus access
                 - description: bus clock required for the smmu ptw
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,msm8974-gpu-smmu
+    then:
+      properties:
+        clock-names:
+          items:
+            - const: iface
+            - const: bus
+            - const: tbu
+
+        clocks:
+          items:
+            - description: Clock required for SMMU register group access
+            - description: Clock required for underlying bus access
+            - description: Clock required for Translation Buffer Unit access
+
+        '#global-interrupts':
+          const: 2
+
+        interrupts:
+          items:
+            - description: non-secure configuration access fault
+            - description: non-secure client access fault
+            - description: context interrupt index 0
+            - description:
+                context interrupt index 1, the one the hardware signals
+                context faults on; the same line as index 0
+
+      required:
+        - clocks
+        - clock-names
+        - power-domains
+
   - if:
       properties:
         compatible:

-- 
2.47.3

