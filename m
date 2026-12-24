Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798092053;
	b=OsImwIuat3fMxwXAD8yDTIbK9NdUKyi0ISLBMDAeQNq3z+jkzGCVGNFTca3ktO5fGbFo
	 Ko/vrLGaOvVEWkcLO3I3d8c7/5RJkqL8usqF5VEm1sUJ6rwLgj2WVTySALeYb+371JIIb
	 s67ya1DxRVgNV1GCzAsZxTfyPs084TT88/UDGvJMKJk+JrQtFBNEwOFHq0XxvnVxxVjfk
	 PTt8kmbM1zH+vq4TO1Kug2X9DcFb1lrCfjrL+cTbZ0RTtBEzt99FjHXjQYsptAM1tLwGj
	 71xKXuHZrCFSoQzsb5ihrFmkvDr5au/7DEauCKSyaNbUBqqqc8YS3rouk/QCBmJnBKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798092053;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=LHZCQw+BwhdV/gYk3Y21e4TIPLAifzSbi+LUN7TjXTA=;
	b=o/PDEgvIliCfTsYxd9F/tXwyKWAyUFbo5WNmmA4njWmdNDqbpFZxBLWbnoW2JBrzBhoQ
	 jJ2sGAUoTjEBrIF1DcKTqleChB8jTTekz7L//dqD+5yNTURQgG7YxwUuikQFvkPJpVyj1
	 +9URCBXx434ffIgSNlqTnIOUWxhVyok9H7wV8AE9uDBFhAspTDzPGOo42tR+g4eJLMwPu
	 McNmd51gb2YMzPNyjCQznJmTU4CzVwfS7xTfmWScohLlaxir/YBZQfPbTWEXEO7MXZTZq
	 JunJd1riKrPcv0Udn5MftJaS8/P5sZFMdJhPT+GiFbMhQ9b9drAcKoQxu4fO9HDUgcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="WB/8WdXd";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fEtVy9jQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 268B8606A696
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 06:00:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 268B8606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WB/8WdXd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fEtVy9jQ
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SP0R2278613
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 06:00:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LHZCQw+BwhdV/gYk3Y21e4TIPLAifzSbi+LUN7TjXTA=; b=WB/8WdXdSACfpqRu
	fe4riDzHaz12S8lnyloFWHhudl1Shm1VKV+QSdAqEA1BuQ699ZPRo3wYiWCFgvm+
	NCboWVt+3f/Fc1RQvyRL4rwzg9hF4QX88UXTtnMlR+S1m3tsiURTBurOgMNxp6Ge
	SuuUATpVm3wucSWX+uerLQ+XTwf8wUTrPMD4QEAAgzNCNRlLd4JM8IWzRZ2zfrP0
	xzy5Hl9B9RaRZsCCXV6E0YBeIgR+d2Pxefd6jR/+sjpqaOLKDq9s49wAS1S8J8R8
	/RCKij6G1BIFbg+MllAPsmId7BiKXb6ajBW/0pGFAc/qeewYqTncs8QyMFqUS6JR
	NXhe+A==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrnw71753-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 06:00:52 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f1a5506329so24633775ad.0
        for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 22:00:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798092051; x=1798696851; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LHZCQw+BwhdV/gYk3Y21e4TIPLAifzSbi+LUN7TjXTA=;
        b=fEtVy9jQGwTcaVF03YwV6eGMeNMwI1XJFvi+CjiqKCN9vNYHHm23IkdXpiHCMLkxEj
         l9FI+cLmtT9Lo6PIF8h+UR4/9Wcq7QQ0OrdGdDBZiNUzPVtYsuF4SDGBZ/RhPd+zj2mq
         YdGYeuld41/yk8BMxxl8xaKXWEMaJA4MKmvE1C8Qy+DnVV3CR9A6fbiec6V5ffcQCaaa
         6WzNM6R9RJdYExxHHWp/i3aZFeONOGm//yMvWPgb0I+7KmpjUqPPM/f3VgrtD5w6sPVU
         iWrqYAKM5KXbYOwQrg/tddVwWAn/Uli4AJ048lDo8NiqyreJ4obPDQsX1CFYRwwvMHMp
         ShVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798092051; x=1798696851;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LHZCQw+BwhdV/gYk3Y21e4TIPLAifzSbi+LUN7TjXTA=;
        b=CRd4nqhQvJItxW6gE62Mfgh6ABf3FN0NQofc9fT2PLFHX891tBGGuT2fD0RcxPvx5T
         FdBr/2bU+6p9Xvh6dBCLQFqyIu+XbC8S//+C19TslQaaqfL+GVxLFZ0L9xtGio9N5efs
         L1mvA+QgvqlJ/DzR2G8zFnJoe52I7K12TVc9Mu6+pmYIRy2xNGirAG2iZrVbC1C9c69b
         BLWan1eXM0IvvD8z8TvKissxvxVm9BOMLb6gylX0heBx92zPBpjOnBZQDzYsES3BKeto
         CXkPgkNCcIl6rcXAQZ4wjIu8VYT7/7NMVhjWqa2lWMQL0EKLjpTT8p4FWYlFP+bxVPwD
         miHw==
X-Forwarded-Encrypted: i=1; AL+hErEyFm6xybIGjxmg9FbCmv5g1g6/ZX7GuSKt91sDaynKt6zFLkmhQgSVu02xVaICwVKxPHtXyw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGO30rXWkShJnQz1x77Fn5q/wxOy9d72t9GzCtl+t8LTkjlc/5r
	2njWs8kc07u5Vwq9/JElSrYlEoQ4eTIuRoGoM+tNzvoWS6hJSGnre+m5NRyb1t+LHAA8heCVdqY
	ntw0ZzZ0lwAiWHVDZ1Bsf5+D+cL94KBOej8DX29cW95kIlIIwF7CwiAG3vg==
X-Gm-Gg: AZFdTZeRUGH9lBd8UIZ6gnE/J5QwreqOaooiz6MTMkidWoYEfB8BHDpcfeO1pS7FPMU
	5KQQHisc4/ZavHWJCIhrJw7Q/NdGUiulp60WYMoJ/2b7gQfjqjGjrCYEHpp9LLDfNheIO/Ca3rd
	g16Q35LcMzfl9fA6G5kVXHmYehjhx0zxRqAunba9Mfh61Z4eHVHSq8VPOLBx/Y+kYLd+pnakrOE
	JqTHZX3FDLNDXgtKDkTa3e3sLED/oUNK/wFh39OuwFjCRQhTfUN149yhwc/4Uci+plfxmeS/JBf
	7q3bgRUG7vE/XbJyfnx9QZ8ANs5J7OkLoo2YcFHW8TNhrdTTcirCXsT1CPjWwC2zpwMtVFire8a
	j/Kj8bk3SuwNMGX7M78Ziaki4gEYE8xbxPAR9dZGyeDIkYhlNSSE4FaK4uGOrIWe4h8MypR2Jhu
	Gtxn0UaUUZ0Pk/3PnLBhM=
X-Received: by 2002:a17:90b:c05:b0:3b8:dac9:d328 with SMTP id 98e67ed59e1d1-3bbadd467f2mr4680491a91.53.1798092050979;
        Wed, 23 Dec 2026 22:00:50 -0800 (PST)
X-Received: by 2002:a17:90b:c05:b0:3b8:dac9:d328 with SMTP id 98e67ed59e1d1-3bbadd467f2mr4680328a91.53.1798092047685;
        Wed, 23 Dec 2026 22:00:47 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm12490778b3a.21.2026.12.23.22.00.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:00:47 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 11:27:19 +0530
Subject: [PATCH v4 19/25] drm/msm: Export GPU component matching helper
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
Message-Id: <20261224-jshekhar-dcp-v4-v4-19-cc623f1deaa0@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091829; l=1828;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=AjlG6R+6ThUxOIMtim8G8y03J9b8sk//ac0hM7AwAno=;
 b=tUkO+apGqiC1YM2ZVA/Ba/r6hLEKjaYWmSKC97zBCq1u/M6ZlZ9gP2niaSKQiJfYCuLJ42nGy
 Tp1NH2nZGZvCbo+IEIUeYEyGHu0eluIn1/xoO9qCBJX2PpeMnth4jlN
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-GUID: 1DyIBlT_xILhy54yn-xDSrsujDKZfmzK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX8VHrlM6bbHo5
 sxDt1hsHHUuUfHwLbI0Wg7an7hT1EC6xHLIhZuL7nSwN/w4ZXfCXqR3yqEJJ95u1oXWKOBjj0n6
 Uh5X+H4yn5PBKSDykyIm+bSQDAH6tg/4I2qZ72OjTSVOZIVPgJprrcm+I3uVlemM3W83ZTrGCEn
 iK2cNSkknM019QGRDXn53D4VLv2hQJU2imf1blw/OdA5qlOSyvQw5Yr2egkKA/XqSXJ1ZsROvWD
 +sJjy7s2yxba07rLjE7u5lPZiRQGDTKR61VLRvvXuR9DAEs5IdwKBenCoqpC2WlTBac/0uynj3f
 D/lwFQSBsD+sHcahAGYFGFN5Iga80LGG9oIqG8I/bixMRLROZcwSwuYDWGPMArzqwE8cyC/fjgi
 GrF7Z2kadr8d+Tk99neC+HN7lOymKwdZLy/Dbpnb1mxCGwUVNa+SV6GAbcujClEmwrtXs2MulIA
 XDjj07mYATt/AGxXDxA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX/DOJkgjLnXNg
 JHPHET1lfyaFK/h+yEv1nj5GJTckTULUx+NkuEUNyR5U8VWs3Jq2AwP+bVgfLMJfKbEGiVeWaWu
 Ro4OxKIrr607hyzt4fuJpPbBeAPMK3M=
X-Proofpoint-ORIG-GUID: 1DyIBlT_xILhy54yn-xDSrsujDKZfmzK
X-Authority-Analysis: v=2.4 cv=dNQzC+Zb c=1 sm=1 tr=0 ts=6b2cb514 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=mz8N674Hdxlc7ZGPZMMA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240023

The DCP DRM master needs to reuse MSM's GPU-component matching logic.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_drv.c | 8 ++++----
 drivers/gpu/drm/msm/msm_drv.h | 3 +++
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_drv.c b/drivers/gpu/drm/msm/msm_drv.c
index 42cf102e9fd5..be00e72bc624 100644
--- a/drivers/gpu/drm/msm/msm_drv.c
+++ b/drivers/gpu/drm/msm/msm_drv.c
@@ -1103,9 +1103,9 @@ static const struct of_device_id msm_gpu_match[] = {
 	{ },
 };
 
-static int add_gpu_components(struct device *dev,
-			      struct device_node *gpu_np,
-			      struct component_match **matchptr)
+int msm_add_gpu_components(struct device *dev,
+			   struct device_node *gpu_np,
+			   struct component_match **matchptr)
 {
 	struct device_node *np __free(device_node) = gpu_np ?
 		of_node_get(gpu_np) : of_find_matching_node(NULL, msm_gpu_match);
@@ -1173,7 +1173,7 @@ int msm_drv_probe(struct device *master_dev,
 	}
 
 	if (!kms_init || !msm_separate_gpu_kms_components()) {
-		ret = add_gpu_components(master_dev, gpu_np, &match);
+		ret = msm_add_gpu_components(master_dev, gpu_np, &match);
 		if (ret)
 			return ret;
 	}
diff --git a/drivers/gpu/drm/msm/msm_drv.h b/drivers/gpu/drm/msm/msm_drv.h
index 3357c32ffd21..102b855129cf 100644
--- a/drivers/gpu/drm/msm/msm_drv.h
+++ b/drivers/gpu/drm/msm/msm_drv.h
@@ -526,6 +526,9 @@ static inline unsigned long timeout_to_jiffies(const ktime_t *timeout)
 /* Driver helpers */
 
 extern const struct component_master_ops msm_drm_ops;
+int msm_add_gpu_components(struct device *dev,
+			   struct device_node *gpu_np,
+			   struct component_match **matchptr);
 
 struct msm_drm_private *msm_drm_get_priv(struct device *dev);
 

-- 
2.43.0

