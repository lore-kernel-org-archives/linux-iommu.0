Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798092105;
	b=POzC37cD72DDlo/bOnfwdjD0/UAzrax06z4T093YH/i4MR+W9K42QodxZvVlXtIdSJm9
	 4H+UlzwTy4bCpYPSpDsxwPZet/R6WSbWJ7A0aOi88nTxMm9nI7A62YiLfF626H+hbil9B
	 exD3afAaw8LYVEiKuacVeXzNdowVl9ep96OrKebqMGDphghDsr7VTXU8LodddE8Jc+Nzp
	 zIytPaO+aOQgon+Rf6kk9s5yThhIftN/8BAIASM4YXYNgAMY193ZNOQsEWI7UFJ7EHgPI
	 lPFPwWAjlOdxdEwD5fOXrzYlOhnnBupTrbpD4AOI1xjf8JzXkD56WnPrvvCzMIzHMbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798092105;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BwgRXf0YAA6ZJYMAVRvqyqRH4hFqz8cEKIcBkKmf0rc=;
	b=M0Ljm4DyVbzr01B8cEkr3C1JCL6ESZBBDyq1g4G1+FAnjSg76AeaFXU+3TQqf+bGvFhl
	 9ylhQ9PdwX0hVhPGMv6wuVCGWgeBw5wXiNSJM3wqgkrM8twtsyIVFV6W+smd89pnhg5t6
	 DL3KRJzZL6eSQtffePAxu9LuiRRYDiOz15fxdf+EwPlRWg8l8fNLYYuHk2J+/TKUHYZXf
	 3FJ+miZSge8JC9/w0G2LqGv7sTotJIIn0UamRK0LJAzBFVAQIC5bXtjb3J4LREhX02YK3
	 9rQW/mur7njM6mgmujXAqYaiyTbvAm5NHNf00hcPuN2h1lLmnI+Fr1FigtXGBxV/oeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lIGEUG4Z;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I401QkfS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 170F2606A33A
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 06:01:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 170F2606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lIGEUG4Z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I401QkfS
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SMMW518963
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 06:01:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BwgRXf0YAA6ZJYMAVRvqyqRH4hFqz8cEKIcBkKmf0rc=; b=lIGEUG4ZeBaDbY48
	6ttZMWwJe4uOg455S4l1mRezaPXB+FgbiiSkRZU4KA3HEieaGqvuHpKgI8cznpGy
	psMDuerr8J0Thsfpd95nyaOm+IshYPywGizWn2maKzJso3d1bPLOF4r+iSpxVegr
	RN/lVFDKwY54qmt8cqqguECW96FqeVFhzHxg/lKnsZOwNuTHEL2x72x3bDJwzif2
	w3TUUk64OWVLLKaSqcl1SeIAx9vEidPKuRqoo3fAiXeNSA+QY7C4vwcmVoPhTuAA
	FunLPwsuXT+A0WokBeQ3U7syEelWHD7fqhv9OL0U3JXXi9KraPzaW61rg4wE+FtZ
	fvAssQ==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmamsgh1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 06:01:43 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8f2283d705fso1444552b3a.3
        for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 22:01:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798092103; x=1798696903; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BwgRXf0YAA6ZJYMAVRvqyqRH4hFqz8cEKIcBkKmf0rc=;
        b=I401QkfSYVrVAF9xIWrldYifnXcnP8Cx3HTFMKq67aHRSiG35mA/6lPgGF4ZkpGFmJ
         nuT4ejy/4JhOzJzFgnKxZ2fN33NzTaJhQQokwPMGnocEQGl/WUH1FWlqnDuUUDID1BD+
         C3NCDrc3SGOlauxRalcO0qF2TMeogk/txRNM8K2LOSMSddLGBWj4/oqE2eQN9Y0EIzVg
         iYieM8xzwGJIUr5gLR9xtCUDzi+7FFQwex2+V17mVJ4L6OhYHqqpT3RatCz5LkdIuLbR
         R/tkwlmsreGaWsAcNdnhrLRd2L1BWB/7Guzedr4FPumCP8L3dp5IOJgC5Ck5AJf4ffuQ
         umRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798092103; x=1798696903;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BwgRXf0YAA6ZJYMAVRvqyqRH4hFqz8cEKIcBkKmf0rc=;
        b=MyAabU9e5KfJidxWgq+XqA0smsXMJaOFu7dolGbi9GlmJ5XRhUFuOlXHfWSkFiY4md
         JXbRC1LnoH0HfgrIgPhDI1MiDeUneX30+87/xRR5URAT3qYDxJmV6Ipzhb806bA/RxZ0
         PDMvKVbyUBcgEyN0KMNjM+gbeBQE6fcNfZiYGTq0+kHNeVsm4iH6TdjPOLitQzmQUc8W
         mj3ilMW5ArkwZcOya7v9XTkR1RDU4YHZK/WDVo44LRL7bFGB1bRteRocK4gvq5HUQOsq
         gslfd0X75NvGvf/Hfa9m/WzJ8U5MZ1LzugSBAsWwbYnfS6RMX9COREiNLsiyx/r22TPI
         lgAQ==
X-Forwarded-Encrypted: i=1; AL+hErHxlrAyVXrUk9TmhJmH5Sp74URcaoRoCF9C7MHk95pqkuYWkA1QKHGCxZ1Cqf3xrPuetcWPpQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEOQ6zpIAnr3/fNHBPBiZm+PJfDnV0RGY4lf7qXLrQNRk2F7FQE
	+/xJpgHAir8maaaQhx0OejoFoLc7yxsMdDHKoPkGfUc9com/auQXA9qTMLvjxGIrWNwkuvMDs7L
	nxPzlQAePNIdpGRAXokreoT7CPIB7yJv0ZDcrFf/Y5rKmf86G0+yImCXIFQ==
X-Gm-Gg: AZFdTZc+dDLVzPH2S6ZdNK5aOYFom/wXkGUwB6rBwAZUQrqCsSW/UQg1rXzsvU6ZvI9
	xtgBqYsxcpMepjEkxT9tm9pTBOrAek/L3ePo8+6xQSborPRI2ijHz0gaks9VbwEX99EKVvwKUv4
	kIL0wbZT589yZEGQeHbcQnTlAS9rekhq2OL3TFcvBFKrqluMSJunMj2AoHBhqS8cBYw9qK95dBI
	HfqyDKOpo1lL9jRKLWLIt/vUDsOmHbikShPk7iOKp6JbKvOY/T1DnXxIRb3u3hCjvCn4jXEMbiB
	zbubcBkqbHpwL+e6MIchqaDf/4PtKa6bTCPrEs2/8upcB4lZX0PY1M8B+fo9jZs/8ov8dYVoYYB
	myOBOwlvsJxerNL+rneVgHCQt5eQcuGaJTOfBd51BOxpO51UXxcec1y1yHPva79sMwKr+g9itqA
	s14aVC0eHX3Fv/Wmw5af0=
X-Received: by 2002:a05:6a00:1a92:b0:8f2:362c:4701 with SMTP id d2e1a72fcca58-8f274e02030mr6812520b3a.36.1798092102706;
        Wed, 23 Dec 2026 22:01:42 -0800 (PST)
X-Received: by 2002:a05:6a00:1a92:b0:8f2:362c:4701 with SMTP id d2e1a72fcca58-8f274e02030mr6812479b3a.36.1798092102170;
        Wed, 23 Dec 2026 22:01:42 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm12490778b3a.21.2026.12.23.22.01.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:01:41 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 11:27:24 +0530
Subject: [PATCH v4 24/25] drm/msm: Register the DCP backend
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
Message-Id: <20261224-jshekhar-dcp-v4-v4-24-cc623f1deaa0@oss.qualcomm.com>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
To: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
        =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
        Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Jean-Philippe Brucker <jpb@kernel.org>,
        Sumit Semwal <sumits@kernel.org>,
        =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        Saravana Kannan <saravanak@kernel.org>,
        Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>,
        virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
        iommu@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091829; l=903;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=XytBkmrDXXpB22bCBA4FFRJIczZTGJ2tfvMC+hBtirY=;
 b=8WYplz2YV2QCbsG6xZKs5cOCHD24eEExUaFQhq//1nONkQN8oZuTpRiEJJp8teeI5WdutOiBr
 5zvzzCIqB2EAckpsghxiwJX/NT+ORN+zn0Q2cb1GeWh+JptrDP3lI4U
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfXzdFRcwoSoRZo
 Ja5qPghnJT1duGCF5RhXGxWySRWEzaSAPkwjFOv794meWjueS9e8A6Z/DsVfBhKiKYvcOSYn1DX
 CTsRDDGzxOFqcxX18zFQ7rt5pwxRKNw=
X-Authority-Analysis: v=2.4 cv=ULBIjyfy c=1 sm=1 tr=0 ts=6b2cb547 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=BMemq1xz1GlmVizxLk0A:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-GUID: gPrGgORnw1IykezbDRskTn6H8amhUAV1
X-Proofpoint-ORIG-GUID: gPrGgORnw1IykezbDRskTn6H8amhUAV1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX2pym3XMeMV+m
 ZHS8NeZdFS+EHfWF9HAoMaJQgOIAdvuGUKtGrnMOTMFY6xJ1le1giVtaMGztnVE//G8WOPzjQfO
 t7Y3p8Ii4zRBEKrcSb2nsvLtmwdQ/dWw8sUvkCKZ907eXa6tpE5D/glZDhL/UKNlIispthJ5HgI
 3uuQGW9cMsISrJTIJovc/E8eVBO+03Wi10raQnmc8zLSbIIHb5cvg63FMEt5q7Wz6YI0wO4h8Ss
 OfXlniw/JMSS6bMc4jcL+zMcwcDpt/eYpM8tm+QaL9Bo9AQYu8Veeqbaym4chEm5dUsM6lfaCD3
 LRz7xtaRGEbFMZWIDspAlhq0K/FI9zJ+unqPdD1UGcPJPiigbKXoLMSgNAer/ktalUKB7fEWGBQ
 ZG0KDxaiL3TSpMDvIstRYMvID67L1xcpGcRG9ICRPwonLYcZB6jjJWoNpHd2L84oJChBt9+6OQ4
 hFpCJdH0Fw4tP96PSSw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240023

The DCP display device is discovered over VirtIO, so the MSM DRM core
must have the DCP backend registered for it to bind.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_drv.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/msm/msm_drv.c b/drivers/gpu/drm/msm/msm_drv.c
index 20bf751fb360..3dc1fedf0650 100644
--- a/drivers/gpu/drm/msm/msm_drv.c
+++ b/drivers/gpu/drm/msm/msm_drv.c
@@ -1222,6 +1222,7 @@ static int __init msm_drm_register(void)
 	DBG("init");
 	msm_mdp_register();
 	msm_dpu_register();
+	msm_dcp_register();
 	msm_dsi_register();
 	msm_hdmi_register();
 	msm_dp_register();
@@ -1243,6 +1244,7 @@ static void __exit msm_drm_unregister(void)
 	msm_dsi_unregister();
 	msm_mdp_unregister();
 	msm_dpu_unregister();
+	msm_dcp_unregister();
 }
 
 module_init(msm_drm_register);

-- 
2.43.0

