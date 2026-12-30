Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611392;
	b=M03p2+NIvAnLi2iCNa/TyiJmx0Q3CKbdPIcJweV8yX0ebQsJxMAvz49gnltu/KTlS0BS
	 Z+jqx3zNgA9jzYfZC2881luKQ99/nncqw9YzADyKlkPktrLp2VZsQn+EAMSdlLvLgkm84
	 dSOIf3Mtc+rtzHpgoVbujlJq/NKV+EeOD6oRw4SNsV4RxvGfVwWsu/5Tni3z5DnI1PFNe
	 QGp+cElVlFP9Cm1YmEZn0kX3CiCgUboBC162gAarFjEJvjy+tJabX/1KovSWFExuD178G
	 CIW11dciDMiZ0QRO7SHxklCeg6r0xqiZ7dBidJrgF95FRWT1FQLRNcsvJjJgHs2FpSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611392;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+3VsTizvW7s0IZrXkdGL9yMfYDCzhlOxqF6qim0vlEs=;
	b=SEruMyVZJQPIZzw9uRdt4acLIIvdBG7oOR54VYsqizYL/kQoOWOWuLkcJXSrcmauGL0c
	 CGk8MuY7/5BugahMW2ZAfSQFT7ioOM0IUO9j9PlwOrS+pCXDsF8EiIZdEfiRbi59Ma+/T
	 Z+6jItLH9K9APZeRo4cVK6cD6ha0FxyZfjzXKLeS3z78lhBgaWz3/TxJkAK5+HjNQRjek
	 YjlqUUSIjYw05L+XAl61OtfJnPpR9Wz5G32daGDXm2ZVT5ZIBK6eg7/XwecT8igSGWSSG
	 zoXZ08is01WMFr1kDwSKbY9+BzyK1ddjkBPpB3wKp+rGwam/qt9vluoTgJF2mX8R+Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MSzp5auQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GJxYbOX9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA81D606A31F
	for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 06:16:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA81D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MSzp5auQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GJxYbOX9
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU4rsGe737501
	for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 06:16:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+3VsTizvW7s0IZrXkdGL9yMfYDCzhlOxqF6qim0vlEs=; b=MSzp5auQq/nSCDqC
	VBxFZIpFbX5CZE6MieCkiqkTfTFAE6NZ4HLufUNix85aRRtTfTvXfHsd+J5q9FzJ
	5zDvZtQ1t9UeSNZIEtv+vCd93tZS0YVh/axxAlHlzvWeROktAPfWwi+0/m3gAT2j
	Bl9Tfa4c8lfKqYO/aqjShG3/SqQ/hCPH+Ec2k8dkNo56RbJouxFI08bpDEsveLiQ
	lysSllcXcoYzYN2GZN8t5jur+vafAK5mbAIP9R3+3OLh1lfF4k11c0HdfBR38naz
	09ykUJ8hUTj+HkTC2SuD+5Jy9F8sRzKLO4T3GqjSNotE9dQ9cZ+CEI1ebYjIasS4
	mQJ/Ng==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvuayr7y3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 06:16:31 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b9c4f48b8aso8664812a91.1
        for <iommu@lists.linux.dev>; Tue, 29 Dec 2026 22:16:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798611391; x=1799216191; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+3VsTizvW7s0IZrXkdGL9yMfYDCzhlOxqF6qim0vlEs=;
        b=GJxYbOX9o5sJUwEV7oaG+Q/K6ixNZi0P34P04YFcP1PvtESwVkxtRK8dHbelEUW3du
         75lUQmHQKdVTBPOcWrTHiCgEWJ1Cu9foV/Dq4Q/lChdkdOIHiHOx2ueO6Jt8lfftfuzQ
         6miBU0BcSUYnt3KuFamQarUkhh91tpj7RP9JkBGpLcda0ZqCTBFl5Cns0MaGUN6Q+oUO
         MAZiYynwGTOvVwrln5/sr0M1vWabyi9MtRxGfyZn1gZ/Nlv5vUTDEZE4bvZL9XCMnR7V
         rJRwHJDUTVtEiEMyd7+/8Zx0tWNDlpas/TKBAsjrnP9uI9ouvzmxfeN02lNt8d0uUQv9
         zl3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611391; x=1799216191;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+3VsTizvW7s0IZrXkdGL9yMfYDCzhlOxqF6qim0vlEs=;
        b=iedYrp8tzfYiJlcCNl9qtmwYdFTZPL89hShJTuvZfE5iVB31vqOR/yPpXjvr3BHCp0
         X74IlCNXq7uFbs4icOi/B1RVf3RGQZ77qoz9uNf1nIWXxOd5aMxE021BrE9o+i1NNzfZ
         xMQQKFmx03sTjmzttPPuAr/AzHjJISl815sKuEM79S/RiAhvGVfEwsmlsKFfWadqmXtg
         8Wf5Ojh5tRha3q3H+uN4my1+Kul14sOMDrFXlcQPY8Xw5zVE4ZeyKbL/9NkP4nHWz4oY
         dAJsOQb4EadRO/+wzbVA21ktvN3j9NO2znhjO6Ctu4hW7J+bLZQQPe77p1kHzkjcz4J6
         +JNw==
X-Forwarded-Encrypted: i=1; AL+hErGd44u/3hqYa5flLcZwoaoAfTxTmvCa+8JCKcKIRlXAkA9YbDcs1w3umPg5hr1gI1fUef673w==@lists.linux.dev
X-Gm-Message-State: AB4q+uG7AXWCqJVQEFc93bAFjaJpH4WvQniXgK2B/lgy2z7ZG/DWX0SD
	Y3TtPosf3dT9HNQ8RA2Yf5uy2tfGpCTUOwBqr6msLlKZmtgAQ7xQgBDMnAFJXj5i/AiqTWl5NmJ
	NQWYEXhrlqT5ClZoRvErnToJKpob3onOEMeD+XSXlQEhotRystxcWCAKaRCvHKY8g+A==
X-Gm-Gg: AZFdTZeyk5t2+p3LUr/0hPV1VlA2P6zEeO3/D5OfnYtmPX/E9x+3A6Dg/UTTAfYlh9s
	imNGJwtCaVghbb+b6Qaxw6LC3Ex5XmJQ5f8lNbyc4Uu8C9SlRm9sTubE0qrjeCqgd3cqeTXD+Bg
	sohYh2LFmDtV4/CszNY5NodlFtsfXbgMm2oDi3PgB6b8hUDXj+Q60WXnJ7W8OYIu4sla9x2/7Mb
	SCTr+tjK8fdRgZQcff8Kl7qfvYQoAs2cbCnJfFA54dFb51X/OUoX81SNRtNmGCSs5hCoAJTzjPS
	6fEpvxejpAe41fr2E2BuykjUBOSw/ck2/Csv1oDv9YUGp7T5dktsi+Gy1V0dHgUg2QFM1P/arPZ
	1q2oqsfnpGv2wohxodmpUCcbkbDOmp0YcpzUINh4f3X4aCWVHIq9mByMU5TX+2QCLBjcil3zx/H
	KsB9iOfihVUY3obtKeUIQ=
X-Received: by 2002:a17:90b:2784:b0:3b3:cde6:d8c8 with SMTP id 98e67ed59e1d1-3bbbb7daaa1mr20319090a91.46.1798611390556;
        Tue, 29 Dec 2026 22:16:30 -0800 (PST)
X-Received: by 2002:a17:90b:2784:b0:3b3:cde6:d8c8 with SMTP id 98e67ed59e1d1-3bbbb7daaa1mr20319073a91.46.1798611390041;
        Tue, 29 Dec 2026 22:16:30 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.16.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:16:29 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:54 +0530
Subject: [PATCH v5 20/25] drm/msm: Factor DRM private data devres
 registration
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
Message-Id: <20261230-jshekhar-dcp-v4-v5-20-a036104d5bbf@oss.qualcomm.com>
References: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
In-Reply-To: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=2370;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=0exBDwjkNFIXdd2pyxVHOxjjOsQ3T20EFLHnEwM9Rrg=;
 b=P0A6LKP6h1YKPmQ0vcLtZMqYAhHNSRyv/yWzHE8jV5YbDXo/l5G1gjy/rGkyee70Puim/WoyY
 E4P41TDqaCIDcBadUszv9VIxC9kRecRUCkPzLjFfzYwxjGM9Ie2scyH
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX0vj2sxH9Sw4I
 onjHk+oNR6mBjkJVLIboXpCMEr21L1JPD+jPPaGBAf8rcZuR7INMJjfI559TN/L4iStPBefFauK
 pNZWT+XQTInIqN+VLrzAQDF/4YlnbYU=
X-Authority-Analysis: v=2.4 cv=cMx1IVeN c=1 sm=1 tr=0 ts=6b34a1bf cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=Btq-CrBZ4dOK8GCVLg4A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: QuFLNdBFWpdsOYBInEmVjd-0fNOSOS6E
X-Proofpoint-ORIG-GUID: QuFLNdBFWpdsOYBInEmVjd-0fNOSOS6E
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX48U2ECndHEkW
 1HCV/xjYkTSsNX1TCgKj/fEyFpeKr55cT46NFmOaoq3zpqno6oEqhuRfy5D9nuaFioUE8sl7pKL
 /4Mjpt6RgvDUZwnJxXvs+YBZbTfZHhIozksiEemhAvlnQ8yKXgU2tzlt1tm5q2MLVkI4oFTROhV
 2AZOVJvAh9Y0hQu1pJsvSZaIvc8YygT97GV69Sk4fCNVIfFxMIC5MPTse6OpTC7HW4UBzhzbPhu
 jlO7DlIvmjXn4L1gm263OpGUXVKjAG7UWBTPjDVYfePuAJQ+OQL1EIkWfImR+imbIicu/32s7aL
 5xAJXimcOmH8fxZvLwm9nRpwa21yarDFODHvlRxAAEtMOBJJLRHx5S96VrXItJ5nAqqkJg0Ea/Q
 6hFWKbMG1QILSwszcMhPGE5GgL/953+iK9ui0T5y4a2zx4E1YmlrXatAB+MW49LndudnOZUuvoN
 opOpKtSNOGWNge22Fqw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300024

Move allocation and devres registration of struct msm_drm_private from
msm_drv_probe() into msm_drm_alloc_priv(). This keeps existing probe
behavior unchanged and provides a helper for DCP to register DRM private
data before component registration.

No functional change in this patch.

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

