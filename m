Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611381;
	b=w/EVOpu7a1vafESOHyg4aDXKfYu7Xb3k+LMP5pclC3EjjYguc1HxTN6YGaVPztaxVhWm
	 qJwCTvv42lJmDymHI56EHhj6zTeoW3K/bBDn9HGhSveFXBJRzCqTWgzZ9me6PmuFu5DRh
	 yqRfFvmd0KhABo93ztgkO4gTR39Fq8ykffxiLRtorRQC69WLGyaOVEUW1RjYpW9EBBFaM
	 BirZW+UUvr0Tfc+zWUXZjgXLpW9wCw/jEb+xxgtk3On6LFj0PXOiWgWjQZXCy0fLYmiiv
	 KFeqbHhQXaeIzXJdPJieW5liDROBygdl38tLroLch41DTBvXsuUZelhQGQqpJw3nFhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611381;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LHZCQw+BwhdV/gYk3Y21e4TIPLAifzSbi+LUN7TjXTA=;
	b=CWXtS3mOWUL2X4w44cCmfRVPueCoYnudtNVCjghhf5BHiIJ4BGOeajoZgDZ04Y6U5LkB
	 wmUZZ7nBYFV+gLQHpft5KF5+EPAjq1b7linvzJ76w4Cbc95eRiK9ZTX+yYLUNnf4NGXde
	 0R+DzXq2hxGd2amgvJtIuKdm8/5nSo6pEpv8XZXiyEy9DQvEaWyfpp4vSjqPIdFKW/H4o
	 Zpw96YH8QmYhUHZycq2NcfC5hxTy1MBqUmMWO3cYmIYO37eCrFQRj/aSy2RUZelaxSZ7+
	 P+W0VkneYF2/peuGOPlh9K9ajPyWKmM160njSpenoB6kgfMTLPGZmpAZZR8LoC+uXaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QQOvLG26;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jZt2e6eT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C608606A686
	for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 06:16:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C608606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QQOvLG26;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jZt2e6eT
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNbeme276231
	for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 06:16:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LHZCQw+BwhdV/gYk3Y21e4TIPLAifzSbi+LUN7TjXTA=; b=QQOvLG26dSlEizhQ
	alz+FKGVFAFcB3Teg0eb1G3OrcrHaCkYbUhsXTCfjlp9GmDBdkPzXIvnB9LeOrei
	UrzEtezfTqK/Ee2hALHArNPTWNcEaQG+7Cw0kt6m9E9MfzT7zbsK9Q8Fbb7Ouj56
	H6AX5sPsBOnoEqXm8onADrp+vRyG243LOTP5kgRIl+M74daRd2C8E/iLku0RFPKO
	nEIDl7SuW240WM1LEx1QazIl0j/CbPDRIrG0LM7KO0AYSNhEVuU064eVkiTjLK46
	M9ddrPUhvOIjvqK+HVzf0P+aRd+5BRoXuN+AnZF+oDcNopcwhjMVeHmsbJ1v6y1T
	itEUUQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjn89mxu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 06:16:20 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bbf18761e5so4213399a91.3
        for <iommu@lists.linux.dev>; Tue, 29 Dec 2026 22:16:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798611380; x=1799216180; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LHZCQw+BwhdV/gYk3Y21e4TIPLAifzSbi+LUN7TjXTA=;
        b=jZt2e6eTi8bWhMpGN3svkf38EhMuaGGMuuk0u5/ZHEzjDGNXwoqNPlncB0YiU8LSGU
         7sYUbW8d2sWdeZOzAEt5j9MFGYA4I0zLkEOZ1MDgeUnBNS2K/AtJ8sfpG7LgQE37ifwX
         1ys+AB5MSvJ1PWE0dBgEgw5OPkFcW5dXToP/wJnBYoOJbnYUSjYXoqp1xm7X+HFVOtEb
         QJQE3sDSvK2quW5SJOJRrSlQ6ou3cD4j2wUkkPrUqN7TeEpmvie6vchQHHmHY+icaCGU
         Fjgu6C3TW2myTydE017ZYZDMvGd+HaOd9dv1EsbVZ9FwYqqvr5y1bDLwailBGWPGUpj1
         uPNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611380; x=1799216180;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LHZCQw+BwhdV/gYk3Y21e4TIPLAifzSbi+LUN7TjXTA=;
        b=QOhaGnLLon0nvfLF001IWTgjovZ7abkj0hqNUKMXTLorfMSDcVux/1YQi/W3nUY2oH
         lgtAeAqTpVLFNPZDr8ztQ+OtnxbRzn7J0lBb1WzoRrsEKzv3nu4hmpw2AMZGK0FWARAp
         3iq8INOmi+mjVPJpZavi4ZwDkza7UScIhG1cW3XHY8spICvXXsIIUbcZubCfgkP8HKxe
         0g3DS1Svekj1P4HYXyR0nuaEndmWTDbtcJH/fTg6Xr+0pZHn4sM8vwdFUZBiS7vH7uhf
         CowHdJl+FS1KFtmffddG/BidjdgkrayAwRMEp2lsbw+YNUpRSVybt6+zcj0w1AshVVwR
         Kuew==
X-Forwarded-Encrypted: i=1; AL+hErHjq69t/zgXetBxEjxJnJKs+52cr0gXpx8WyHrp2tN6ilnggdlA03ASNxSnEWoZJ55bRwFTyQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFyDqAmkFda6RNYV3mbIRoUdfAqi0j5ZY8U2mdBYFQXmSB1YXx3
	ltvoe209APzc8nZOu0lfRNwjPJbOelLy1p/bVVjlv/8UG7Qod9gu2hxFox1+WqVI66uRW925XzB
	M6+Rst7Zvm9O5rkMatv+df3fKXi6nXkZbsPmYgQOI8sxl3w1WhmIcTEy08Q==
X-Gm-Gg: AZFdTZdvGaNdrn2dw4818R9zGCdKyhKhFDWeOso+8OUw2wq6TKVG165KmQzwaO0r5hh
	JApBggEiKg0INFbn9H0fjfdZ1zjGTe5vBvted1DmgeWIvgftw+Em9/RjbyjCbkVXpPVYJ+dDFjY
	p9GuVUkrQ4A+OlZvMeh79jbouE9IcxS8/qs/PH84qwZxB0zd5c8vThQmUG30kqfzHZzk/v3qg/6
	jaOQMQ58fZlKulEqnpnznApIeHab5SfNzPE2lCo3K6/b8tAtO7jMYqVZ1vYY14Mjat8iBGBmRjB
	YJwyp/8JNeYoMH6llIPrAS0QPJdFAZFwNhhguXR3TbEIiZT2xmwRgxcVZivmesID0ur3tGvYWIT
	PVKQmF06zMeoV4o+y5lA+1s4B4/ZnqwqadUmhkNBYPFsnEUFKoNVQ/12k0fgussmFc9OcEK52eU
	QV/y22eQqc2KnYyS8qdGg=
X-Received: by 2002:a17:90b:2812:b0:3b9:b78b:d10b with SMTP id 98e67ed59e1d1-3bbbadf383fmr18705407a91.0.1798611379479;
        Tue, 29 Dec 2026 22:16:19 -0800 (PST)
X-Received: by 2002:a17:90b:2812:b0:3b9:b78b:d10b with SMTP id 98e67ed59e1d1-3bbbadf383fmr18705364a91.0.1798611378970;
        Tue, 29 Dec 2026 22:16:18 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.16.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:16:18 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:53 +0530
Subject: [PATCH v5 19/25] drm/msm: Export GPU component matching helper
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
Message-Id: <20261230-jshekhar-dcp-v4-v5-19-a036104d5bbf@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=1828;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=AjlG6R+6ThUxOIMtim8G8y03J9b8sk//ac0hM7AwAno=;
 b=SmvpaKHI2UygxltJXBJeITH5IaTHTmIJvbvLlpPpoVTAbo38fDtiZdvSmatf548zXvg4rmpRJ
 Ezw83mJnSFZBbu1/isUcH0HS/jcb1+Kd/qcEJNyuW2viSbEkfvpoSfK
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX4WTozY07Dzxi
 aWmDSKakjZzWH7Ux/bxEN29n8SZ7zChHk8k0oVY0rRIEtpWL+EzA+Q/0gctK5M4hzHpTzYvJSoo
 ZeLlp+e+BZ4DxUuAGZJd9SPD53aVAEGZ6ugwc17OjYl0ZA5MxfSElVRV+S06WULe6WxQiTW7/IJ
 cd9+C7I2wDoV9T1BzwuopqF3u8iJyk93AH9uyGo2yZHi9LQXZyl7ZUjqPH8w+AoBPaYDpXCVl62
 pUPQFtLpbYgSbGOc7hz3wLCy4zWZFZzpWIzWS07jFDcC8nhSPyh13NwHgAQ9TALD/ThORe1g+wn
 pbewleKCwOXy8Y6lYYgkL71iZClNfbujMK7BDw1LwW/PqkBFzJGqCI4TR36J/nryuXBlEBO4dmn
 GkFcrQcpM4DTxNr979jLdvXjLkwgl1/NJBzhC4MxK284s+wpLjE/XwfX/82G3Oj/7bmHktBbxc3
 MTdToTDtBwPyxW2L9/g==
X-Proofpoint-ORIG-GUID: OUTvbROCo8eiR5f5iDgR-tbAcXZ4co0T
X-Authority-Analysis: v=2.4 cv=Vru2kO2n c=1 sm=1 tr=0 ts=6b34a1b4 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=mz8N674Hdxlc7ZGPZMMA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: OUTvbROCo8eiR5f5iDgR-tbAcXZ4co0T
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX8kyTtEKUvqu2
 SbXlfKOTveACACK2mv4iHbC03IwWBndpjXt9V1hUylESfyW5YoFKSd/QoxfwKzpvXzEC7+aIuYb
 /t9Lb38c269tqBJWAiYI3xfcGPgRQuo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300024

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

