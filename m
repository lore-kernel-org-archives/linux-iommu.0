Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798092061;
	b=o9iIBEDZ1OZOfZ/QdKNrz82uRMU+DZBXgHeIiXpZK5gD7G/A3KwXI5EH66CSWCEETMa9
	 2NLPKFBO1wwUL80CTlyuTN+bsnAmqmh3Yg10z01rFpoSOSKCxtvlODVmo9SUka+6sGoxq
	 Fozq1Jrl+XzP904ofPAVG4iVade72ziGEuyhCn8sj4aJ5yVULQsSGBHlOqgNdArg/hm97
	 lHa/RtC2rXWJa0uKmgpPjeqLZi+hW7rcySGRCnObO7EVd5MRSqVxuamFOfclPMVeD497w
	 vvWkDPxc4DibURaEAatc5N5QUtaujcG2vfNdqlgjZRP2g+khi37RojPHyWOwftRWTnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798092061;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=d+9ztPplnv3k1/du3UTb6tY4mh5cOgRmMXywa82o0F4=;
	b=rDnKPMF6Y+iRHTCLR2Uq+vJa1weVm5QZOmKiV5pGGy4tw4WC+XbDBFrI7yXMZpU99eF6
	 IbA5OHD3IKuhRgSYlhWBzWlFP7+rpHSFddN3yZjrtf55LdlLyTf3UMkJHVq/i9d5RBfm5
	 GUxCtpIxPNyRNaODZNXtTx4WxLY6GDa8wgFKwyDypqb3+GU1nVWc8VGTKYfi3CqDVMcdm
	 Ty86ECFvju2hXsmzo5GaFvNFi7jN+t4U5LfjhqKbvdupQM7vgOK4lHneMNO2r57zlpbzQ
	 49qHTfHRYKBICEUzUIwmV4fbIscREVP0gfjS49PSu1XGKMPUBzQ5Fp83D3ook+kIzfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YMn8yPIP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EKfEva1z;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D27A5606A338
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 06:01:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D27A5606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YMn8yPIP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EKfEva1z
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SNWU3721836
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 06:01:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	d+9ztPplnv3k1/du3UTb6tY4mh5cOgRmMXywa82o0F4=; b=YMn8yPIPzRlB2p8I
	+33ZsnjPldUuWmse6XeWW5QveNTyKVREnAF3RHCrS3fYiMnE2HkRXRfjNlT8Ql0e
	okkFLkRdxmx5cnXEMIFZVXVJ3+fqMPxOaiZizphRaEI49XcqK+tCFRXvPkvepX8p
	gvesiUWh1/u9j3DGTYvBx68fsUa1Cv47XBcndpeVPezapjUdsr5+FBkviI94WKCy
	EKkpNyw1U/bXNz3cdIN9ddkp3KH+wBV1medqXuzLVa/r5DnOl/p+mLt/7NfmRpkC
	H4uEea9W7q4JHkYqBVP5MB2anYIEzplhtxymtlJkNNcfAS4oWenpMGw1Wt6AlRWK
	BLYzGA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfbctgxb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 06:00:59 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8f24493769eso1433572b3a.2
        for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 22:00:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798092059; x=1798696859; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d+9ztPplnv3k1/du3UTb6tY4mh5cOgRmMXywa82o0F4=;
        b=EKfEva1zp41E1YflpG7plwYcG3aLSHBqEeOr5/guEdKw5XGt3RLUm30PUfQHANPhhN
         2ELfBCRqeOYMU1unrFwzgjj1E89TsOs0DryD9B8vFxafFuGty8hVjkDW67Ha7rFWg+5X
         cJ1T3bcGI+h1VDCVIvKtmo+uiar0ZhR6kyUzEYfNOuw5atq+5TbcYOACkNUPpmr8NoGY
         0jh8eUsJ98RpQ86RMbeqLBiLpZSZgWnCoHe43K80LvEkFOZP3rGoKWhRd9s8Vim3AKYg
         CfTjXuEUfuqdcnWVX6os3/edjooNDK0szCal2xOJbQR0epliA6bko4QCw/Saxw2j4wqY
         to5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798092059; x=1798696859;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d+9ztPplnv3k1/du3UTb6tY4mh5cOgRmMXywa82o0F4=;
        b=uDV7mqGVrKxuEm2iWJUYXmLfug0AldkhYZFAQVtrDYBg+78Bp6mXta9EM/P41m9nOE
         J03seXw8mRdYP+96yZV4uBethMR5PTkp6R/SHh+Y4iukegzbZsSphI/9muDfiS4cteD8
         jxVZk45FRGbf5nrrsKVDtn2lmGtcBTAgdwXRHGbdvBEyo93jmlNXbgPNhlSk4k+tGtYu
         jmns00+zDGwM2SHEDp3xv+c9s935eqy5WvMC0kx9jtC1pRCowe8FYtSYc+5GicsqQinW
         +C6n8wG5Asxuse5U7sK6OX7DW3LNqL5uaiiYx5VXf3TXPd9zWMcs0UWECXoUGm09hCWX
         BEaQ==
X-Forwarded-Encrypted: i=1; AL+hErFjzWVaMjI/OxcnGjEKnFl366p5D14AuWvfrD7qQJv9kxAupnFsgIRf3bvF94PP3BFmdP4UjA==@lists.linux.dev
X-Gm-Message-State: AB4q+uG5vnvpLfBQCqvOwdIcZ1cCNpt7Rscxzr3HoMNlL7sPDWrUp4ny
	jhtCRcwT3NzqVMKDLwqsAYXx/t/xKSwkn6sQOQrzJoa8f2bMOJGxyAkWCZM3khHv5OGajKPw1kX
	A3C+QDuVlayo/Hq/eAFrxuWC5Lwxr4pB3gjRMpSoV3a/6St9rIr+yuKfVxA==
X-Gm-Gg: AZFdTZcoKuYqHbv0u7EMaH7x+QC//Iya+jH9Kj5VH3LtcbGlbP/rm+71l9uMjUDGO/0
	o67i1w0IlTJF+jfciVxWzptTpAltNK/YhuG2gDRTJw2LC6m5frxS02TinBGxe1vIAayJnC63YgB
	3gNGXGri1d/TJiQFk3NsM9XgB2zkueaqjJrhx2yD7H9ghABZf3ZdEWxXvbG2lwqMggXwAPH1wLb
	UHKo4xykjTar5mFEZKgj5cPwS6xjXjr9oJE/ZJjI0Kt50HN6PW427uc0ai/+WwgjkSVKiG21MAB
	ghTGAZ+47gO3zujTAGFbmp12NbNrC8IjYccpcn3EzIJK04z+noLqu33SwJIvZLHC8G0ksBTbsqu
	SQVdAA2XNlFBdoj3f8+vMUze3YmPRm3z/YE0YNkw/a9F78F7jVLH76uEGFEd5SPULs5qGzWIQql
	xbrzBMGqOfVt/Ebrz6S0E=
X-Received: by 2002:a05:6a00:2e8f:b0:8e0:467b:9b2a with SMTP id d2e1a72fcca58-8f274d71fbamr6420392b3a.25.1798092058977;
        Wed, 23 Dec 2026 22:00:58 -0800 (PST)
X-Received: by 2002:a05:6a00:2e8f:b0:8e0:467b:9b2a with SMTP id d2e1a72fcca58-8f274d71fbamr6420354b3a.25.1798092058481;
        Wed, 23 Dec 2026 22:00:58 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm12490778b3a.21.2026.12.23.22.00.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:00:58 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 11:27:20 +0530
Subject: [PATCH v4 20/25] drm/msm: Register DRM private data through devres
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
Message-Id: <20261224-jshekhar-dcp-v4-v4-20-cc623f1deaa0@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091829; l=2481;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=O/YTaGoGjnqGOKlJ+lEQG/zwaz5pbJ9DN2TVE3Cy1YQ=;
 b=5V4o/N22Q8wQd3sImoi7GD+HFieMUDk81wdEoQp+3Tec41Bfhrluh7lU1LgKWl2s4clAH7F5W
 cmPFi0llEx7Cb8nTvJneGZyNiOibpwpit9CynN7Qo29RIHf1uRapbHc
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfXz80qMW3W2L3X
 6nJxRIeINM1CDqmSOG3eR7wOuIrtvtkZFKXeRGkZFWVnIpoWZbEGQFR7gOw3VAOFklJ9kG/hO0U
 osmxvrBmHVwb+fWagVPd56djgAa1Cd8=
X-Proofpoint-ORIG-GUID: SEexaX9jfrQ7F6xw1pJ8QQwSHo8Elioy
X-Proofpoint-GUID: SEexaX9jfrQ7F6xw1pJ8QQwSHo8Elioy
X-Authority-Analysis: v=2.4 cv=fp9J914f c=1 sm=1 tr=0 ts=6b2cb51b cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=CoXjSYQBkbJwkPef8mcA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfXx24VLZKn1jX9
 fjwrPK8hy1YGJdu1OETLUnxiryZS7IIQN2/daCzTGZEobUYN0AE3BxAoCIBbPGBwEs+SdsxpUNi
 kfFG+kS43ORpqrzDmoRZSndMjNE0Y2UT05eDlXOwjbeRF3jpn+x+lv7slBTr0a59i8FP5U9BdfP
 Lgc/+6DCkkeCw4gSgmftxNzgJWO6Z0fjg84Pms1zI6qCoYfrdOhcSv+/f3g/qGGpBdXbIm/5BlL
 ULiBXdeGQ3ERqTNAj+1VypBOudZ32nWW64or5rEWfRpye93ypEKBhUvKoTVkhJYF6FKPfWkf8s0
 ozOu7UjARUOYZHlaT05dRdQYv0f3XIgFRM0DEI/IwzVBBgg4s5Ak81oWzB0iMdB14AHL2T8yQtD
 cX6XC65FFiZQyf0iNjR22OmKctMUC4D2V9o8RzfpmfFWMtpHoXYL1NPnKvVsz9ZNkTIouScjXJy
 hgmIHoI2f9bqybJRu7g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 malwarescore=0 lowpriorityscore=0
 priorityscore=1501 impostorscore=0 phishscore=0 spamscore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240023

MSM now retrieves DRM private data from a devres entry identified by
msm_drm_priv_release. Factor the allocation and registration into
msm_drm_alloc_priv so it can be reused by both msm_drv_probe and DCP
before component registration.

This ensures DRM private data survives component unbind/rebind cycles,
fixing the case where msm_drm_get_priv returns NULL after component
matching completes.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_drv.c | 18 +++++++++++++++---
 drivers/gpu/drm/msm/msm_drv.h |  1 +
 2 files changed, 16 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_drv.c b/drivers/gpu/drm/msm/msm_drv.c
index be00e72bc624..20bf751fb360 100644
--- a/drivers/gpu/drm/msm/msm_drv.c
+++ b/drivers/gpu/drm/msm/msm_drv.c
@@ -143,6 +143,20 @@ static void msm_drm_priv_release(struct device *dev, void *res)
 	/* The devres core frees the allocation after this callback. */
 }
 
+struct msm_drm_private *msm_drm_alloc_priv(struct device *dev)
+{
+	struct msm_drm_private *priv;
+
+	priv = devres_alloc(msm_drm_priv_release, sizeof(*priv), GFP_KERNEL);
+	if (!priv)
+		return NULL;
+
+	/* Register before component binding so priv survives unbind/rebind. */
+	devres_add(dev, priv);
+
+	return priv;
+}
+
 struct msm_drm_private *msm_drm_get_priv(struct device *dev)
 {
 	return devres_find(dev, msm_drm_priv_release, NULL, NULL);
@@ -1156,14 +1170,12 @@ int msm_drv_probe(struct device *master_dev,
 	struct component_match *match = NULL;
 	int ret;
 
-	priv = devres_alloc(msm_drm_priv_release, sizeof(*priv), GFP_KERNEL);
+	priv = msm_drm_alloc_priv(master_dev);
 	if (!priv)
 		return -ENOMEM;
 
 	priv->kms = kms;
 	priv->kms_init = kms_init;
-	/* Register before component binding so priv survives unbind/rebind. */
-	devres_add(master_dev, priv);
 
 	/* Add mdp components if we have KMS. */
 	if (kms_init) {
diff --git a/drivers/gpu/drm/msm/msm_drv.h b/drivers/gpu/drm/msm/msm_drv.h
index 102b855129cf..eb41b3d97bf2 100644
--- a/drivers/gpu/drm/msm/msm_drv.h
+++ b/drivers/gpu/drm/msm/msm_drv.h
@@ -530,6 +530,7 @@ int msm_add_gpu_components(struct device *dev,
 			   struct device_node *gpu_np,
 			   struct component_match **matchptr);
 
+struct msm_drm_private *msm_drm_alloc_priv(struct device *dev);
 struct msm_drm_private *msm_drm_get_priv(struct device *dev);
 
 int msm_kms_pm_prepare(struct device *dev);

-- 
2.43.0

