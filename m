Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985038;
	b=A+L1G6nef2y2XpIvLxDifk0mJ69MTuz9euw+NPATfjLAIYXnjpytPf35f9h1i/6a6RFt
	 Y81WXg7cPcWmqBVrDmXwe2MjIG8RZrui2iNQS5bB4ltLja8vT5ccIM3ehaiAKitoGqrzA
	 TlXPYxZT/Mdht3VaRjgeGV17iYkkHks3M62w4Zhn7HuWiMoCEZgygUgjnQld1Zi/MBspX
	 mD06olXnFRL+C3QoTFjYNZeuDzVUQA8ioxphodS9V48E9I+BRBYwDiwNo07kTpGRYKIQy
	 e1fv4nIT5UOD4Unq8uNHBzfaoBpGPn6md5ciYPPQ2eMbBjqm1nHs5hoC/HPK8Db96+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985038;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Ns+yb5wg2Q673t93utKyMEDSoChx8rn2t/Nd4FuX478=;
	b=BiKCgC4gEquAh7vPJ3Z3DPz7/yoSNxsLwlDSFM9vNN62qpMR4Cddr9lEPIxL1Ld5rI8/
	 OqU36smM3Ds+rcDdEHbQ/9ODWNPMVdoGqLxvDrOji6XacLST7Y6/vH+0kn4yEsO65DMja
	 Gv1zYYCKoe65Ve+Br8njr0VR8H1q18xVe9MU8qSoRVoB9ARuLTTjVSqdOI8zLLX3iLOks
	 2zWFbnv4ZvyjpN/CqVBsGkJy0EFamO4SpjhKLRoJmQL8BcxyGuJtzUxNJ0d75TE7jyeRm
	 bnhtHm05WYr01vO1DbhwQoWJePIVUpHpnpo5hlaaLu+SjhKZqVrBOi3WLytq3bu6TbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h4xEOkso;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=crIuDFBV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55AED606A336
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 00:17:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55AED606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h4xEOkso;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=crIuDFBV
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKaM3Z133536
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 00:17:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Ns+yb5wg2Q673t93utKyME
	DSoChx8rn2t/Nd4FuX478=; b=h4xEOksoVQO2SXvaO02B8O7l6MWomYGYK/Pk3R
	1CB9wKoDJfA9bkPHTCiq/B4nEcJwui7NPyMU+yxKEDWo/+Qm1wpUWuCiRZ0QCY9V
	+tBVG1X1xe6qSnL6asUwlLTrgRcJPmC4g4q1fVTWbn68/Qhu0/FW/EzfXh4/fRSw
	M+08fHjE26NBtLT3un3DRDE+tX2ZJvpbRZvkIt/d522sJ1enFrZUsdLpHR8rmVWr
	lG+lOxBo3EH/1znmBXeO98nblUj67/hwEVYwL3IPYUG2Ba4Rilag0MGdoHTfPchw
	CGLYkPmHjCQttIGVjMs75EjgeE02RQ15qUCRkkt6REr+u5Hw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujb1qrb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 00:17:15 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f37c94ceeso269875985a.1
        for <iommu@lists.linux.dev>; Tue, 22 Dec 2026 16:17:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985035; x=1798589835; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Ns+yb5wg2Q673t93utKyMEDSoChx8rn2t/Nd4FuX478=;
        b=crIuDFBVoTv70pmgWu2EGfyudwmlIxqLrLGTY9bYN79XkyI4VhPD7Dk+xLzsanmqXU
         es+Q0evJywDZJSFMryaqXit4zaAZ6u6S7KfxFugR8s3jZGL2a2Cl7WqM2cdvZ4Tg7iqW
         9h7aW9J/oe5b5hAwqQKau/NFiiH9eIwELPwrYS6YvCo0SMSx+TQUB9WEIr5Q8wHaD/6o
         yew+jgq9J/nsW2zyFcaustpTuqCSHsJMXgYiMOFWT/aTzOSLntmRQ6/lkWc1UfRx31O0
         9ZufI6NUzaLbP8UURpm/lt7HP4y78yT0BF1V7ygl1Sw4L9cwpxWh4/ZW+nyGKdnMkzUp
         G6EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985035; x=1798589835;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ns+yb5wg2Q673t93utKyMEDSoChx8rn2t/Nd4FuX478=;
        b=zSN1rszrPZIlUaLYvupP/nosi5J6FakkYgh3VxifQIsyAE2FOUyE6q88V5YOzcrqZD
         3RTWvB5U3OQrBKY1riXyzCGOSr8PsK6DRq9XwrrK+A7tYRw0k5vQgg9ePVIwqMEj3Agu
         ZdXfcIZNJHAlDqLa8bxIDWXIEj4drrvXfaMkarK7IRik6JKblQB3oQ/ksUXp6ttdGUya
         SUBZLYRjJOZikhMWAOcKbEVLK/DYCRBMhrlPWn+v1QgZnKcyBjBFCLGknXqIxujLeh0G
         //HyYOXSMI7Az+YEK1R/pnt1xEX8cjzm7DhkK1Sb76HvVUmZASz1dRabvPI+TP1KbjoH
         jo3A==
X-Gm-Message-State: AB4q+uGxXjSNSPBRLBcR7FcwHH58lq2Q5jxJ/nMxqfPPjsJ1V/dSxaP6
	drHGauCfPhn7q0CdrONyHbD/cKdTe2nvyrSY1LU6qYuqe4BVDgUZPzMSrmbd4takGntzAMnsj+7
	+G9cWBnQV8lv1IrTBmwQuFcL9L0N9TTvGh4jegPAYWvPaKpTuxp2vIzQczA==
X-Gm-Gg: AZFdTZfUGjRQQ94XNdUdVsozMa/XjVI32cY3mKrsmJR+g9MS+oXoZnHi2Z7dox1HK/w
	AAvSDiYnoeVEZI3v5oS2r3ZjddC1Uy5vcOI0LMoqZ5+ljuKi7ELPmsj3DGnMpxfM+v7RoIE56pT
	6Csd/YqgZqQDYkLBdZP83kvJh4QTenCMiIwih4LSPvfuPFZNYg6PYhdyrjGHTlOh/fLdbmkyf3I
	U3W+JcF+GMkLTlfd5pH1gkvSA5sRMmE8UJutU7kv278wLY4jjsGpbIpLFXZdWenOjzJya2CzW7V
	yQ6zcLe0ACDrJrmDjUIrj1EIwm18+cktCEwYO6/Km3JYTyrDvEywvJzTVWhoESy5R0gaWyEJM1X
	/xgyZ+nKqECiFpC0dCgG9884C91wKELNG2R56cIs6re11EnwKcy5+IhazKTUsU52k+NJsuWJYik
	3kCicMgbqk7A6iD8uoQCyz6oKkpKK+9KJEVsCyA2UqJ1e5KWbaCCXnv5K4jtpMu7FIlWP0L+/e
X-Received: by 2002:a05:620a:27cc:b0:953:f77a:d6b3 with SMTP id af79cd13be357-955a15b84d8mr1019470185a.14.1797985035045;
        Tue, 22 Dec 2026 16:17:15 -0800 (PST)
X-Received: by 2002:a05:620a:27cc:b0:953:f77a:d6b3 with SMTP id af79cd13be357-955a15b84d8mr1019465485a.14.1797985034545;
        Tue, 22 Dec 2026 16:17:14 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.17.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:17:13 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v3 00/19] iommu/qcom: implement support for instances on
 MSM8974
Date: Wed, 23 Dec 2026 02:16:54 +0200
Message-Id: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAPYSK2sC/4WQQW7DIBBFr2KxLhEzgMFZ9R5VFxiGhqqOE7CtV
 lHuXoilrlp1M9KXHu/PcGOFcqLCjt2NZdpSSfO5BvnUMX9y5zfiKdTMUGAvrBj4VCY7GMXTPE0
 rXy9lyeQmDkqNQOhAR8Hq40ummD4f4pfXPZd1fCe/NFsjTqksc/56NG/QuH9LNuCCWxO1D2pA3
 YvnuZTDdXUfvoKHOljr2vDHBgh/27DaAK1FITB4YX6x3ffVM13X+jXLfg8bXSHeoLQcO6Nw9Hq
 M4AGD8s72gWRQOnoplTEWpMQQtKqy+zfqLgG4bwEAAA==
X-Change-ID: 20260809-msm8974-iommu-upstream-144b1e2a15f0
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
        =?utf-8?q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5802;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=xteOnBljlK+oLC3dPZBqZOM43gPbRLZvXchGzzdDshk=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxL5UhwQ7lzpO1hEe+KQBC2gN8Logg7R+gtSe
 2GX2K0m7uaJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysS+QAKCRCLPIo+Aiko
 1Vr8B/9ZBy4y/nx7oemWqwVJGN1jQkYaUVNUXRaeVYaLm6E8ak1S04Ax0zojgWIrKEcAsIc0auB
 4suglzyyaW8Kc+SfcJyWs7t1m84zdS1OITB+ZkbEhDB3FuMW37UaTgUtE+XDTaVAHW5lO0IbOBB
 K5Ev5wORGO2p5xxWgiKgi67bUh5iQuZaXlX9vqX38JoNBj1giAtuiI26rgWovFEUenYBvAJDe9c
 OarMxlI+8jkwXvPhebV7tc2Kcsad2MaE2jLdSuPvmSTqDJGNBvhrK/yByjHe/lqCJRcbxlvGlra
 OP7jTDM049U5qrmRYC3ddZDCaoQEUVQ1ObNCUF8WyVoR1HSG
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: VBxfOBioDg4WAW0khKDSfP6iwL0JhyS-
X-Proofpoint-ORIG-GUID: VBxfOBioDg4WAW0khKDSfP6iwL0JhyS-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX7XOP3L5kYTPp
 58becC6fEDJoWPp+zC0YsoBxHxiFqSWkF0yFE0ID7cW/HNl4hDFNx1Z3JgV057VZcj3tnnTXo9o
 0nPtQVvJNjTQkUf3/fvbkx7a7VtPZE4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX5jFSZfZ5bL06
 0CQlyY9BYbP/wv2jejTR/O5k/dWJUrlKsfyVBBo6qGvMHJU+3NhOgL0rNxVSbRK6xlr1Y59hzYd
 yRFKfOuCMsIKAeuUUm6yNNBbAfrJdPap4NqEF3Gv1G3ZRRBd/AaDXFlAprW9NVkOk7AQCOo+U/Q
 Pzgm7NCtVQ+/a3TqMuw0rMHLoiuj4TZNZZKzaqUScYTLnNh/DuW8Vn2TdIrDzzvgyc6/5Z2TdYP
 X5g3ZCvu1Bxft3z2Lc4NWWWakR4M3HMymkdMtRAHfrnOGsSh6zdyZDVmWLq1Sa8deoA1pGEjXFM
 hX6oRCjYEG1/e055/wQhxz9gVOtp9yXewkRACUBHXmJ+zP/39RgwSOmNJYg7HhvIRdcnOOMs4m9
 OP+kVjl+OGfMNZqvcL0aVfjkrYePWnbcAf3Wp4g4mrnaGXrizryVsfW/tz6CazNv75W2pz1FdPN
 yBqK1bQSSegiMHDD2ug==
X-Authority-Analysis: v=2.4 cv=KKrPn1Fo c=1 sm=1 tr=0 ts=6b2b130b cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=0OC5EoSKZ6TBP7jt4jEA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 malwarescore=0 suspectscore=0
 impostorscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230000

Qualcomm MSM8974 platform has five SMMU instances, used by display, GPU,
Venus, VFE (camera) and JPEG encoder. Each of them follows ARM SMMU v1
spec, however they differ from other Qualcomm platforms in the
implementation-specific registers and also in interaction with TZ.
Venus, MDP and VFE SMMUs are secured and require programming only of
CBs, while GPU and JPEG require full programming.

This series skips IOMMUs which can't be tested right now (VFE and JPEG).
The secured MDP and Venus (although untested, it is required for display
to work) instances are added to qcom_iommu. The GPU SMMU is not managed
by TZ at all, so it is driven by arm-smmu, with a small implementation
for its quirks.

Five pre-existing issues in the driver, pointed out by Sashiko, are
fixed first.

The GPU also needs the Oxili GX GDSC, left on by the bootloader, to be
power collapsed once before its first use; mmcc does that at probe.

Unbinding a context bank device through sysfs while its IOMMU resumes
can still use the freed context bank. That predates this series and is
left for a follow-up (suppress_bind_attrs for the context bank driver).

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v3:
- Rebased on next-20261221
- New patch: detach the context banks when a device is released, so
  ctx->domain does not dangle (Sashiko)
- Did the secure init before programming any context bank instead of
  unwinding the programmed ones on failure (Sashiko)
- Read ctx->domain once in the fault handler and waited for it on detach
  (Sashiko)
- Replaced pm_runtime_get_if_active() in the fault handler with a powered
  flag under a spinlock, so that the handler cannot race runtime suspend
  (Sashiko)
- Wrote TCR before the TTBRs and used 32-bit TTBR writes for v7s (Sashiko)
- Serialised context bank programming, detach and the resume replay with
  a mutex, also taken around the micro-MMU halt; halted on detach too
  (Sashiko)
- Invalidated the context bank TLB before enabling translation on resume
  and ordered the SCTLR write; dropped Tested-by from that patch (Sashiko)
- Fixed the FSR clearing description in the global space patch (Sashiko)
- arm-smmu: hid the LPAE format from the core and selected ARMv7s page
  tables on ARM (Sashiko)
- mmcc: skipped GX if OXILICX fails to collapse, cleared the HW control
  and SW override bits, fixed the Fixes tag (Sashiko)
- Bindings: scoped the qcom,iommu description, fixed #global-interrupts
  to 2, listed the interrupts and required the clocks for the GPU SMMU
  (Sashiko); dropped Tested-by from the bindings patch (Krzysztof)
- Link to v2: https://patch.msgid.link/20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com

Changes in v2:
- Rebased on next-20261215
- Added fixes for the domain init error path, faults without a domain,
  the shared IRQ on a suspended IOMMU and unbinding the IOMMU
- Required reg for the MSM8974 instances in the binding and reworded its description
- Split the AFE quirk out of the short-descriptor patch
- Fixed hardware access with clocks off on the resume error path
- Serialised the micro-MMU halt and slept while polling for it
- Wrote CB_RESUME only for stalled transactions
- Fixed the instances commit message
- Added the Oxili GX GDSC power cycle at mmcc probe
- Moved the GPU SMMU to arm-smmu, dropped the non-secure qcom_iommu mode (Konrad)
- Switched to the iommu/qcom and iommu/arm-smmu subject prefixes
- Dropped the note about the MSM8974 MDSS fix, replaced by the MDSS reset
- Link to v1: https://patch.msgid.link/20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com

---
Dmitry Baryshkov (19):
      dt-bindings: iommu: qcom,iommu: document the MSM8974 IOMMUs
      dt-bindings: iommu: arm,smmu: document the MSM8974 GPU SMMU
      iommu/qcom: do the secure init before enabling any context bank
      iommu/qcom: don't report faults on context banks without a domain
      iommu/qcom: don't touch suspended context banks from the shared IRQ
      iommu/qcom: keep the driver data until the context banks are removed
      iommu/qcom: detach the context banks when a device is released
      iommu/qcom: extract context bank programming into a helper
      iommu/qcom: support the short-descriptor pagetable format
      iommu/qcom: allow disabling the access flag check
      iommu/qcom: handle the SMMU global register space
      iommu/qcom: restore context bank state after power collapse
      iommu/qcom: halt the micro-MMU while programming context banks
      iommu/qcom: allow faulting transactions to terminate
      iommu/qcom: program BFP (prefetch) settings
      iommu/qcom: add the MSM8974 instances
      iommu/arm-smmu: add support for the MSM8974 GPU SMMU
      clk: qcom: mmcc-msm8974: power cycle the Oxili GX GDSC at probe
      ARM: dts: qcom: msm8974: add the IOMMUs

 .../devicetree/bindings/iommu/arm,smmu.yaml        |  40 ++
 .../devicetree/bindings/iommu/qcom,iommu.yaml      |  29 +-
 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi           |  74 +++-
 drivers/clk/qcom/mmcc-msm8974.c                    |  26 ++
 drivers/iommu/arm/Kconfig                          |   2 +
 drivers/iommu/arm/arm-smmu/Makefile                |   2 +-
 drivers/iommu/arm/arm-smmu/arm-smmu-impl.c         |   4 +
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom-v1.c      | 147 +++++++
 drivers/iommu/arm/arm-smmu/arm-smmu.h              |   3 +
 drivers/iommu/arm/arm-smmu/qcom_iommu.c            | 424 ++++++++++++++++++---
 10 files changed, 683 insertions(+), 68 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20260809-msm8974-iommu-upstream-144b1e2a15f0

Best regards,
--  
With best wishes
Dmitry

