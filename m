Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916626;
	b=Dv/TH5AHhgrOWOny9oQ4HwsGGdiNB+E9nvYPWb+55bLAMbt6wqCFxyOUpxaPzkH/gQSh
	 i8ImHAowEJTrKM76qSpQm6Ps+GeSzEGn4VpEIIhKiXsh9rYREfgMu798Fwc1HZsPktMje
	 HQQzFNx6A8k10lgI3yTM5XXsw/kBThqfituGqcvPema4keJ8AsImIzen/YzL6YRleloTc
	 uLmx+Yz7VmdLBdC3/iXmqCXfUszc54qS12l0SEBczDCN4fXRbHaTQ5p3Rzx+ndySPMZH+
	 pSy4FuOmX1Rw5JcTI2ztaQdXDzvE/1l+8J2tFOQpqMjbpdutmKByeTV2PLVQ7lH2eLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916626;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Ny8h8kvOsKkLPL2JV38LVb5MzyE/c6QS0yvfjjwlypY=;
	b=10HEji34/5y1/9myfIXpT8exLR8fFN9Gfg+M2L/K06GppY2IujtAPHz+xrUf6DskIJfF
	 vu7coCuvNUBS+Y1uVqxZXuQa7jQDr1yQ1DZ6R+Sl2PJvEd2CkaJbCmw3eYhPeoDlqMmNz
	 dsh83ZR9LvVkP9Yn9Xv3cvRIy98g1ipqm2WUu7GvgMle7+ao9t/CTmHpUQZNO6obq3R+s
	 RfgNcxhjXHvcVkWKpE4uChF1OakeN2ASus9XJLbJqJNkgUX8LBYZuHDtqtl4ZCe+4sdrO
	 SHB/W0FcYZi4qzA6kTjeXA/jWGAyHNQMeOXAy+y85ZuKAbTP8/i3F++u3wbwmdpOYAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DJALn29H;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RnM6kBaF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B323606A33B
	for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 15:30:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B323606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DJALn29H;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RnM6kBaF
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADrx1C1715497
	for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 15:30:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ny8h8kvOsKkLPL2JV38LVb5MzyE/c6QS0yvfjjwlypY=; b=DJALn29HNx8pHt4j
	V5kTEk11rm0HEaslfYz/64Ok3MR32MTT1nWFtIFy4SOkhJsNNLv/FvSOtvSXM7o2
	fPpy0ox4zq5lCCyTmR93soUIeNjoHmkxIPjL47yPWBnMuUYlKMxJ8hi2EFH3x2+G
	JspsmirPlUcOi6Clblf2vYAu/RY4n+r38h/8ZfCywSmGluVQTKGDfYYDro0efmov
	o5zS/r/9dDUQDf7usxGUynFFionylTdtfWdhkN7Lr8wKGVrpgHvB68mThqDuI26Y
	ugec1za0u3AbD+7JxmUZtMmHGNS2IL7MXoW9yWg1+J+13bhKlCwTqbESGEk9g5Nt
	3v7cjQ==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwcd8f3w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 15:30:24 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d2dffa1186so407750137.1
        for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 07:30:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796916624; x=1797521424; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ny8h8kvOsKkLPL2JV38LVb5MzyE/c6QS0yvfjjwlypY=;
        b=RnM6kBaFrcVzaEyyQ9lShdCxVlxroaZOMvcG2xpiKyfMTcSANtLAyWh7phX0xp+xNV
         gtbN+1R2E0iOgv9lCwoVZga0vctXTyIRpBAkOV5OzDIUdWvUMvHJ+yBZHt2GCHtFSILa
         Ndb12mjxNvG8CwWMBTcr51DGu7NA8QKa3ahCA5gJo5Hm+cNqvTV2eG7NBg8Z6SgJBqFP
         iPW9eCwjLhR01UMRl05jHaIsZH4Qbaz6q5/Qffc+eGWOhV1oelMfJjuVWCwTjCMDotD2
         JfWgowoufdsYW+pxn8cerngk8qks6ysrf/c6RK5iMEP9VdcZNfwCfVT9Mf9Do/m2ahhn
         3mVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916624; x=1797521424;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ny8h8kvOsKkLPL2JV38LVb5MzyE/c6QS0yvfjjwlypY=;
        b=NfkGyW/ISVd9g5YyAj4/ZFIZgBN9vxHE528/+nhY8eUxaOLI3C/iw0ePudFm6ERoP9
         1sQZvUGc2XVkwoXSBDpnC74lrzw+HxrKeRL/kv/peLMX+vugRkeXnHrka6FkbYLhNr9E
         ZHXAKw3oSfRhudvmh64RzmgvbV59o7GjgfBMFPBvT3oktAR6sHuVitDR5nkqkR9Nr4MU
         Kc1UtjPdVT5Pn6E9hA4jcWwEfOwdRaoRmhHDlIZm6BvmNFageoOEV6yjgEsp7XQerzuh
         up4loa8GXleuXUSTZd9SghkJP8wduNZ/DSFcrZdv6dP8o5Hqq/bzPuu2m4YGyh5IHZA6
         qnTw==
X-Forwarded-Encrypted: i=1; AL+hErFanTHDYcG5dU+TqPYt8xZcFXDUjwZh9GRMB6i/9ZfjgUDFyqJam33Uw6V+ecP0TpMI7iknzw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEwl22NFB4TzfTgKheyXhNnx+pBw0mdhmVHfW3yWB3lui2+q/Dm
	hHsFKKt0TgD37HbaOS6qj8RWpFHjG2e08xUjLrXcCWBzOZdQ1ld4U7ScWGanf9Cl7/yXTTHOQKh
	uz19/e+CX1RiXsln+pLmzcPwGsYfckZfeqqH57sNlZXiapatgplC672mFrg==
X-Gm-Gg: AZFdTZc8jxQSqHAPS/htMSCoZw26mQ46+73Y1uHufa2KQFOV+nuFrjePHDli6UJgJEH
	jVQ3+zloim6FpD86Txt9RAsgRgEjPb/+aghT+8puzdRlwPSiT7v/2owL21pTGaP5eg95LC69D9T
	OtFAj3Lur5xehRV1G5ndhZSNFBEZPnGddINwJBBFIA0IXKUV4l5hDCIVRZ6bw/4vZtDpWKwOmxU
	1PBP3AgunmDwGSkluqS1TLz6DXQyMMxAkfzjlRBzI6QSTB1pC3h+V7tndwHXMeAsAJGeZ9yoUdz
	d5GRpeYt7D7CdibBLNtsUdrTN18NMtOcMGfJ81fRDzUDkq7Dm5xC6Sf2RadDbAn/nFAxS+VZUbZ
	6uo6UpaioFQ5Revix/zx50PG1VgM/uHd3qtURT6f3T1pgkk+JCI5omiph
X-Received: by 2002:a05:6102:4191:b0:7b5:4700:3a6a with SMTP id ada2fe7eead31-7db49030c30mr3575980137.26.1796916623620;
        Thu, 10 Dec 2026 07:30:23 -0800 (PST)
X-Received: by 2002:a05:6102:4191:b0:7b5:4700:3a6a with SMTP id ada2fe7eead31-7db49030c30mr3575899137.26.1796916622903;
        Thu, 10 Dec 2026 07:30:22 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e167dce64dsm8656755f8f.15.2026.12.10.07.30.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:30:22 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 17:30:10 +0200
Subject: [PATCH v2 1/2] iommu/arm-smmu-qcom: Program the GPU PRR again
 after a reset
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
Message-Id: <20261210-b4-drm-msm-a6xx-rsc-restore-hibernation-v2-1-8926bd171780@oss.qualcomm.com>
References: <20261210-b4-drm-msm-a6xx-rsc-restore-hibernation-v2-0-8926bd171780@oss.qualcomm.com>
In-Reply-To: <20261210-b4-drm-msm-a6xx-rsc-restore-hibernation-v2-0-8926bd171780@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=5879;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=M2XCSLlhBeD2oBbJANNxj2KBxtXe/+vhC8/MMafVEW0=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrGsWJUMMaSHXMmGz6RY72IDIVvRj2HEKFurfYi
 1NsU6C9VH6JAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxrFiQAKCRAbX0TJAJUV
 VrsfD/4r9eYXmF6HY2/MXLzeCUzXmkqXJwmBa/lUZu/qVocTJJoQL6iqAiWmPt7EZtRlYTU49K1
 RqlSKV4TdOWVxkMhwTRDnJg72d91QGo+7DKYo02yjzbka1abY7yHxMzPtJ+34GpMEC3PBOS6kt8
 HvimN+xHKceyV1s9cyi7FueJvBYfGOLs8Wwd7mxvIDc4Lghc1DMqp/PhbTAPgrJK6b9/AmIv/i4
 kdVU5rsn4cy/slgD9yKFx47yBS8V1dJaTRFpc2f5qPzFvcRVVj76gQBkI1xDVnaPH6lJPMkSSu6
 otyacJC6Mipjr5tMFKdWRer2bd9le4KqNqNO0j+HPOWyAW2yrpA0wR4lQpj3G9MNgpDumXmSj/f
 LAKwDP0o/J9RDm013XbMEz+odOMkTqzEaAHt1X6h6fC1VLrWqow3OEUZsgVObgKOMJujKdhhepF
 39MGP64gg3u8s3tG8hzMfPgn6TWdtTTOJC+5LNlUe1x17tVRqj43wpQ2tj2aOWAKbUb0rIkaOtY
 zAhjdSZn8jsembjW5ZmIa4GEegF4yfQLtr9FGnL24XxkWSKWoUsZxq6YH57RWogxAyFhWoTw1s0
 7MAIX/U3ybjxwcwGphuwJiRG32h9qztbHVlj9nAeNvymHPpQZbhT0j2nHudilu5hlLECHrxMP6j
 F36e8uTtkaDAb8Q==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-GUID: yMPMfp8hSB5mF6G56cSUHqOGS2xa1U5B
X-Authority-Analysis: v=2.4 cv=EvpHPicA c=1 sm=1 tr=0 ts=6b1ac590 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=gYX0rVpIFdY8DSuIfjUA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX6Yw6LNrweJ6j
 s5Tzzv+tPKzVsX2kA990/DOLa+12OXZ2CugZEnr9nQuRQmfmnhcgQ/my67JUhC0trH3xZVbZNU3
 f8fCeFz1rYtHu49UM+UgTbD6Rmw7amg=
X-Proofpoint-ORIG-GUID: yMPMfp8hSB5mF6G56cSUHqOGS2xa1U5B
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX5cPm+YlDi0sj
 CGAwE4mR8Vfsi54FicRYWqsKDZeRm1AAlUjMzzbwhoEgobk139ZapDIIdWO2qUjpeLHTIDkmfRm
 +WUtj2klJ3tYpXOfWuccMC4o15u4OiZ5AN2vtHOsPW6+kZIOdxzJvn79tjcdl4yLMC+s7nXRT9Q
 ZS/GajYCqgqS6cDTWeS922OC695Z/kHBbMteWQYXcDBL02XE/8pfbN1+sdB0rZzW+Bg6mjuTSyt
 WZj2HZVflYWSKkBRXFdomLfaj55xiKC0o6hhxcdqr62cSqxmR+SzabDHLrK+XFw6KXVX8MZKXXC
 tZnjSt6wUPdO1tFdTX9zBo79KI6WILHnz1E803sxqo0mKXTPkkDf1sHue3VlI+rKLHw6Qm+Uf9m
 9UsXUSvDoGdyUicaxtt/9fjqPJlJPwDx6em39HG+ZguPyP/3Yarv/H/A+uLSwe3yuF1L0xlXsQj
 hJTR/haGgGLdA8ByGTw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501 phishscore=0
 impostorscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100061

The GPU driver sets the PRR (partially resident region) page address and
enables PRR for its context bank once, when it creates its first
pagetable. Both live in SMMU registers, which are lost whenever the SMMU
loses its state, such as when a hibernation image is restored after a
power cycle. arm_smmu_device_reset() then programs the context banks
again, but not the PRR configuration, so the GPU accesses to PRR mapped
pages fault from then on.

Remember the PRR address and context bank, and program them again from
the Adreno SMMU reset hook.

Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 93 +++++++++++++++++++++---------
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h |  3 +
 2 files changed, 69 insertions(+), 27 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
index 795e8ec7e8fa..10b13767310d 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
@@ -177,44 +177,59 @@ static void qcom_adreno_smmu_set_stall(const void *cookie, bool enabled)
 	}
 }
 
-static void qcom_adreno_smmu_set_prr_bit(const void *cookie, bool set)
+static void qcom_adreno_smmu_write_prr_bit(struct arm_smmu_device *smmu, int cbndx, bool set)
 {
-	struct arm_smmu_domain *smmu_domain = (void *)cookie;
-	struct arm_smmu_device *smmu = smmu_domain->smmu;
-	struct arm_smmu_cfg *cfg = &smmu_domain->cfg;
-	u32 reg = 0;
-	int ret;
+	u32 reg;
 
-	ret = pm_runtime_resume_and_get(smmu->dev);
-	if (ret < 0) {
-		dev_err(smmu->dev, "failed to get runtime PM: %d\n", ret);
-		return;
-	}
-
-	reg =  arm_smmu_cb_read(smmu, cfg->cbndx, ARM_SMMU_CB_ACTLR);
+	reg =  arm_smmu_cb_read(smmu, cbndx, ARM_SMMU_CB_ACTLR);
 	reg &= ~GFX_ACTLR_PRR;
 	if (set)
 		reg |= FIELD_PREP(GFX_ACTLR_PRR, 1);
-	arm_smmu_cb_write(smmu, cfg->cbndx, ARM_SMMU_CB_ACTLR, reg);
-	pm_runtime_put_autosuspend(smmu->dev);
+	arm_smmu_cb_write(smmu, cbndx, ARM_SMMU_CB_ACTLR, reg);
 }
 
-static void qcom_adreno_smmu_set_prr_addr(const void *cookie, phys_addr_t page_addr)
+static void qcom_adreno_smmu_write_prr_addr(struct arm_smmu_device *smmu, phys_addr_t page_addr)
 {
-	struct arm_smmu_domain *smmu_domain = (void *)cookie;
-	struct arm_smmu_device *smmu = smmu_domain->smmu;
-	int ret;
-
-	ret = pm_runtime_resume_and_get(smmu->dev);
-	if (ret < 0) {
-		dev_err(smmu->dev, "failed to get runtime PM: %d\n", ret);
-		return;
-	}
-
 	writel_relaxed(lower_32_bits(page_addr),
 				smmu->base + ARM_SMMU_GFX_PRR_CFG_LADDR);
 	writel_relaxed(upper_32_bits(page_addr),
 				smmu->base + ARM_SMMU_GFX_PRR_CFG_UADDR);
+}
+
+static void qcom_adreno_smmu_set_prr_bit(const void *cookie, bool set)
+{
+	struct arm_smmu_domain *smmu_domain = (void *)cookie;
+	struct arm_smmu_device *smmu = smmu_domain->smmu;
+	struct arm_smmu_cfg *cfg = &smmu_domain->cfg;
+	struct qcom_smmu *qsmmu = to_qcom_smmu(smmu);
+	int ret;
+
+	ret = pm_runtime_resume_and_get(smmu->dev);
+	if (ret < 0) {
+		dev_err(smmu->dev, "failed to get runtime PM: %d\n", ret);
+		return;
+	}
+
+	qsmmu->prr_cbndx = set ? cfg->cbndx : -1;
+	qcom_adreno_smmu_write_prr_bit(smmu, cfg->cbndx, set);
+	pm_runtime_put_autosuspend(smmu->dev);
+}
+
+static void qcom_adreno_smmu_set_prr_addr(const void *cookie, phys_addr_t page_addr)
+{
+	struct arm_smmu_domain *smmu_domain = (void *)cookie;
+	struct arm_smmu_device *smmu = smmu_domain->smmu;
+	struct qcom_smmu *qsmmu = to_qcom_smmu(smmu);
+	int ret;
+
+	ret = pm_runtime_resume_and_get(smmu->dev);
+	if (ret < 0) {
+		dev_err(smmu->dev, "failed to get runtime PM: %d\n", ret);
+		return;
+	}
+
+	qsmmu->prr_addr = page_addr;
+	qcom_adreno_smmu_write_prr_addr(smmu, page_addr);
 	pm_runtime_put_autosuspend(smmu->dev);
 }
 
@@ -608,6 +623,28 @@ static int qcom_sdm845_smmu500_reset(struct arm_smmu_device *smmu)
 	return ret;
 }
 
+/*
+ * The PRR configuration is lost whenever the SMMU loses its state, such as
+ * across hibernation, so program it again along with the rest.
+ */
+static int qcom_adreno_smmu500_reset(struct arm_smmu_device *smmu)
+{
+	struct qcom_smmu *qsmmu = to_qcom_smmu(smmu);
+	int ret;
+
+	ret = arm_mmu500_reset(smmu);
+	if (ret)
+		return ret;
+
+	if (qsmmu->prr_addr)
+		qcom_adreno_smmu_write_prr_addr(smmu, qsmmu->prr_addr);
+
+	if (qsmmu->prr_cbndx >= 0)
+		qcom_adreno_smmu_write_prr_bit(smmu, qsmmu->prr_cbndx, true);
+
+	return 0;
+}
+
 static const struct arm_smmu_impl qcom_smmu_v2_impl = {
 	.init_context = qcom_smmu_init_context,
 	.cfg_probe = qcom_smmu_cfg_probe,
@@ -655,7 +692,7 @@ static const struct arm_smmu_impl qcom_adreno_smmu_v2_impl = {
 static const struct arm_smmu_impl qcom_adreno_smmu_500_impl = {
 	.init_context = qcom_adreno_smmu_init_context,
 	.def_domain_type = qcom_smmu_def_domain_type,
-	.reset = arm_mmu500_reset,
+	.reset = qcom_adreno_smmu500_reset,
 	.alloc_context_bank = qcom_adreno_smmu_alloc_context_bank,
 	.write_sctlr = qcom_adreno_smmu_write_sctlr,
 	.tlb_sync = qcom_smmu_tlb_sync,
@@ -691,6 +728,8 @@ static struct arm_smmu_device *qcom_smmu_create(struct arm_smmu_device *smmu,
 
 	qsmmu->smmu.impl = impl;
 	qsmmu->data = data;
+	qsmmu->prr_addr = 0;
+	qsmmu->prr_cbndx = -1;
 
 	return &qsmmu->smmu;
 }
diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h
index 8addd453f5f1..c4b6944eaf0e 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h
@@ -12,6 +12,9 @@ struct qcom_smmu {
 	bool bypass_quirk;
 	u8 bypass_cbndx;
 	u32 stall_enabled;
+	/* GPU PRR configuration, to program it again after a reset */
+	phys_addr_t prr_addr;
+	int prr_cbndx;
 };
 
 enum qcom_smmu_impl_reg_offset {

-- 
2.54.0

