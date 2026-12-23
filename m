Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013966;
	b=JnFFnSqpD+Msqt1mlA/sD1+6zGyxHEV/qPtYqCZg3iaDGmmDLg/uJ03w2Qikh1x1DYz9
	 0BIjDiGbojsWdg1T6kDvalbILSZrPWIf1tUsSoyNQEj0nKo+ExJRzRZbi0kX7aK94bGgf
	 QCsJo5rVTFHcwM+3KPwPXxcujqxV2Kp+gsWe0xPtIQipomkI9rrZLOrwKGiSPVA7OkMFX
	 cb2Du3TVcd3Fcu97W2z0PAO6rygCROVjfaJ+JdAOGQpnMYj8+ofLZKnAXYgxdQiL9BKDI
	 oCltoo+mPg1RcbF3XN7RpXAq0Lmc9tbKmFLujiurQoO1wWa2TcKx30gmTuEgT/aBTBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013966;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Fr3uDmHBZ1mpgJEDhdfAtRtp4MjByAyc4gXYxq+9HqA=;
	b=hXKTIlzSw55k6yilPAkfWX/GoVRqq8EdMA57iE1IKHhPbuCWI+h8a8BS9KOPIKCbpYAo
	 tJtNvoES8Bh3pAjXc6cFBq/hTDeFXx0yw6DQUDaHQewhWuecoTAiG2wjX8spSDS0ZWwv0
	 wtMATVPixk1QsRGOFte6ux5j2quVYUPEO7bi9VgRD92GZ4PC9jowd2oQIOrrH3TO1sB44
	 JGu+26hteO7FFGtOUCOHnoFJKk0goON8nkFm+ybfQ50Awr3D0Ue6HgHjgiKoZj3RNYuZU
	 RjI22V5WRq9e1B5QvuvW6dfC1d4X+5cLe1JGeQlXY+l7+K7BpMYfM0g32/UB/a9ONXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="FJWt/ziH";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Hii/wO9Q";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F79A606A31A
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 08:19:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F79A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FJWt/ziH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hii/wO9Q
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7qToO1631299
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 08:19:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Fr3uDmHBZ1mpgJEDhdfAtR
	tp4MjByAyc4gXYxq+9HqA=; b=FJWt/ziHMWTGotnX3O67gUweMJjwNF2IBNL1fm
	8nutm2U2Vn1fjof3rnLpkxaR2d3TFAnKtTKUJA7Jk8VJ5XvY72V+/X6tf/Bj9tBa
	Ie6fC71CHqjVcY78SkM2t/CI4F8xhC8jK7vQrp/b3MY65oTM7ropqYnJOnEaBMu4
	4U4xWNeT09jOrB00G8yszqBQV855yLzZVoZakaLB/qSsR5OqpQc+k/oLRlt1wxO8
	1C4RFTOHf6uNYplU0uNDT97QZxI1qmf2R9XbC3kPZsAm9oTPzV6w5INUKHDQFpiz
	2ZBUQgMaTGOL9KmcZ3CB1OpniFybYOFIUZM+FPp768mBeQIQ==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujb36rt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 08:19:24 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e119cacab1so1369749b3a.0
        for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 00:19:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798013963; x=1798618763; darn=lists.linux.dev;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Fr3uDmHBZ1mpgJEDhdfAtRtp4MjByAyc4gXYxq+9HqA=;
        b=Hii/wO9QiGe60fTNcnGE6vEEKNlpwq8pPWmUwYRE6q7dsELzMfBwFZqtM600Bjgp0b
         1FxXnoF1gea+PE2LmxMptIAB/oi7/9IvVFV6XcU05RsvMnDr8qq2S7pxNDiuEW1mXWvg
         b1peqfdcXflWnPUOXUOMgeRRsuv8fo2fRlTqf1vQkAjH+Pwl3sjxmL/Hjn0dkmukKsIJ
         BBbRUkfl+YS3g4tVT3/ptWrHHVos/HdBEYpySw5KY4PhFiQVNZYtECTvWSjXTbbzrzD/
         +F7QjA12xj+9dArrzGg0OsjC2y6uL39KGWVRRPhtLv8UYbLvDR4BShVodnx0XnQs4Mst
         9a6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798013963; x=1798618763;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Fr3uDmHBZ1mpgJEDhdfAtRtp4MjByAyc4gXYxq+9HqA=;
        b=KJfJsX2rZf1lsh2KEpphFCZXf3egh/h9+TuqgRzt99DkUGObjVa3uOz6UCHuyoCU/9
         ILEvipJhHX3g+T0x4i0HoLk4XaSxvkZp42pNRp6V5aq397w/FF8VFYhANJKqosPTj6jm
         CQa5mERACS4m8x4zdDRJqHOMZkCiRfKlN0rOLK2l48ThsYkEsFGObx5fgwdOilMjQc2d
         A6ngxOvpR5U33W49wz7hcwbp/eN58mE+ylGK7EhVtpeCjWTuvZHx618xzucTHT+yU2wT
         wdmhrowrQQrHRt3b0yM36G9R6mhpLBUkSZvMlablKGe+EpUQjHyeMKMv37AfiYUNxjuV
         9Cng==
X-Gm-Message-State: AB4q+uHZjl9jER+qQXIJ5I5t46CT+9kMauhv/zLL2Qmy+7G5+mKbsEHb
	G4wucWaMbNn8gUjp+5vj6LcQKPQ5/f1AvzoloWSOs+/l5bwWzCKn2dqE9J6RehvqK2U2kSDmwJV
	0c1t90IiaJrcEpnsP3kvVZyA6J6W9Y0yK5byL8MQrtWm6blG/fjKKqg4DQA==
X-Gm-Gg: AZFdTZcrxABUpJ3X8V+49218i+8IwGobVKBr4fd1K3qmqDu+Yqsl1iHrTsEFEiA4At4
	CbI8j/PO1BKo/3/mR50ePSZVpXWIAQcdLdDDhEQ8LXFwkNPSPb8Aaw5Sxp8ZjNXi7K+CKyHuwgn
	vgD9TvElLov3faaA5rNgVzAroyapMKniywwsxymYuwkREny/+sf2bCXwsRD8tEffX2nbOgb/J95
	zo7Au5Rerq8vUh113H/1J8zURgIDxwAJPtxqhWxMSW54e9/E86+yS47WbontFWvDqUP0xyo1wzX
	I9AgCbnsz+S0eV5Mi8X24CxR6oh0kBM0JkmcVF/BE/iBbG72bYzF2u5+3TsVYbC9ErbvahWCjn0
	n2OcAENVO6QdcgrbzJUXghIqmWByCm+ZNCsuLd1feFg9F920L+BjkG9vspuhOCUX8EERUgCvbsn
	mv8io8t/7VRhUv9fg=
X-Received: by 2002:aa7:88c1:0:b0:8e2:a121:fe2d with SMTP id d2e1a72fcca58-8f274e26541mr4259750b3a.48.1798013962799;
        Wed, 23 Dec 2026 00:19:22 -0800 (PST)
X-Received: by 2002:aa7:88c1:0:b0:8e2:a121:fe2d with SMTP id d2e1a72fcca58-8f274e26541mr4259731b3a.48.1798013962084;
        Wed, 23 Dec 2026 00:19:22 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626ff9dsm10090631b3a.40.2026.12.23.00.19.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:19:21 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 13:48:42 +0530
Subject: [PATCH] iommu/arm-smmu: Fix interconnect hooks assigned to wrong
 impl struct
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
Message-Id: <20261223-b4-smmu-interconnect-fix-v1-1-af3def29c8c7@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAOKDK2sC/yWMQQqDQAxFryJZN+BkVEqvIi50Gm0KxjLRUhDv3
 tQu3+e/t4NxFja4FTtkfovJog7hUkB69Doxyt0ZqKQmEEUcKrR53lB05ZwWVU4rjvLBEMO1L6t
 ITR3B9Vdmn8902/3ZtuHp918PjuMLCn2gb3wAAAA=
X-Change-ID: 20261223-b4-smmu-interconnect-fix-1318a0432653
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        Fabricio Akio <fabricioakio@gmail.com>,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798013958; l=2211;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=vYLGuQyurHvPh48dQaxFHMa7uNF1RxnQke4jw7aaoEo=;
 b=LF7dDwz/j2lnjrjtvuPrfoJMaoV3awT0rykrpLoIubIVAIAaaeA2yDRReqH5Fk6dEsKolRBOY
 +Dr/qtTCXJADwsPAR34QQjVT125ltbw3eh0A6TnFyWW8JdSS7owYXzE
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-GUID: dxErSGdMIBR5_uYr-wuDXvyzrriJmcdx
X-Proofpoint-ORIG-GUID: dxErSGdMIBR5_uYr-wuDXvyzrriJmcdx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMCBTYWx0ZWRfX9SH8szDdvd0R
 sMUgo5q+8/Cu1qsJ9/xsgJ57vsg0MziF5f0Pp/ZeYAec3UgycL00CYHzchRDS6rWaGnSX1gQAM6
 2zmClcJIubvOZtC6lJVZ2W3h6UYEtrY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMCBTYWx0ZWRfXwBfnm1hkink/
 5qRu195DL27owuZ2u/x6D/D9uvkZMlge3HckScIxJvAbMzPMarsJgpCIcV42b+j0UhAMFge2bVf
 DchUD/x+rE5jQlY6oYa9tI5IciwXKlRMq2a6ghOYAcauwjel5Ch92G1ynRKxrQR1aYQVGwe9KiQ
 982mF48rE+cBdhMNf6JwywwxO3ubIPF5uYrDpsqCmGBeM1wQVDxU3jPC6xPhkKY3vrQBl5zXN4K
 1C5LfdIX2xs1uJG3efAxbzCv0RQ6yGwdAq4+QhjIR/C0uDmkbL30VwU+GwgfXwBi7Eqd5YZKuvF
 N2M8YKsRh2P3m2kbqCA72MqDZRzE7pniy3BHKIonv8AutU1SBMC++PgnXU5vhWupF1DpMhtcWnB
 ZSAFwp4iJQqmEG3T1/aylL2oczkA1zprtZ7SR8Rpl1rGtwIYX8DeSaNbZoFGP5dYf0sJNuJYIlI
 oFBKnCk6uR4KH5QIOdg==
X-Authority-Analysis: v=2.4 cv=KKrPn1Fo c=1 sm=1 tr=0 ts=6b2b840c cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=iSlDzyHLOBV_Snzl0N4A:9
 a=QEXdDO2ut3YA:10 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 malwarescore=0 suspectscore=0
 impostorscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230030

Commit fc543b428340 ("iommu/arm-smmu: Add interconnect bandwidth voting
support") accidentally placed the runtime_resume and runtime_suspend
hooks into qcom_adreno_smmu_v2_impl instead of
qcom_adreno_smmu_500_impl. The two structs have identical context
lines for the hunk, causing git apply to pick the wrong one.

The ICC bandwidth vote is only needed on SMMU-500 (MMU-500) platforms
where the GPU TCU is a separate hardware block with its own AXI master
port on GEM_NOC. SMMU-v2 platforms have an integrated TCU and do not
need the vote. Move the hooks to the correct struct.

Fixes: fc543b428340 ("iommu/arm-smmu: Add interconnect bandwidth voting support")
Reported-by: Fabricio Akio <fabricioakio@gmail.com>
Closes: https://lore.kernel.org/all/20261222015853.1089366-1-fabricioakio@gmail.com/
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
index 583bd58fc7b5..2ea0daed70d2 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
@@ -726,8 +726,6 @@ static const struct arm_smmu_impl qcom_adreno_smmu_v2_impl = {
 	.alloc_context_bank = qcom_adreno_smmu_alloc_context_bank,
 	.write_sctlr = qcom_adreno_smmu_write_sctlr,
 	.tlb_sync = qcom_smmu_tlb_sync,
-	.runtime_resume = qcom_adreno_smmu_runtime_resume,
-	.runtime_suspend = qcom_adreno_smmu_runtime_suspend,
 	.context_fault_needs_threaded_irq = true,
 };
 
@@ -738,6 +736,8 @@ static const struct arm_smmu_impl qcom_adreno_smmu_500_impl = {
 	.alloc_context_bank = qcom_adreno_smmu_alloc_context_bank,
 	.write_sctlr = qcom_adreno_smmu_write_sctlr,
 	.tlb_sync = qcom_smmu_tlb_sync,
+	.runtime_resume = qcom_adreno_smmu_runtime_resume,
+	.runtime_suspend = qcom_adreno_smmu_runtime_suspend,
 	.context_fault_needs_threaded_irq = true,
 };
 

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261223-b4-smmu-interconnect-fix-1318a0432653

Best regards,
--  
Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>

