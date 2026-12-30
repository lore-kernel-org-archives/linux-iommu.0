Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611437;
	b=SgAbIK+PA7Jpxk2b1XEAsRgdjto78oFJ9yJ+o+xuJcYCHiqFCE3hgPIzGLnLpRCbABD4
	 iYVkWhnuDkf1+hWqLf06lNCXYTtJzyzdybv+FikdAYa3h1i6xMz3fb0QJZAFz8IJyjuwC
	 XlJ9b5KsIHul5LTjuLtbJX3687VpZP1GvfJgNnaeFYkZKx6RNkW3BiYpj4gw/Hp0BFCtp
	 lW6jgbut5r+Z3UMk/vRZRcvqGHPFpoUaJQft8eow4ELe8MZgAi2YZZvLvOgzfUa8KXVgh
	 mY1u/8fywsR8wIe7HaOFhHXBu5p2ubZJzV6EJv8mICXHKqBAMd3m77QYiz/Vh4L5Byw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611437;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BwgRXf0YAA6ZJYMAVRvqyqRH4hFqz8cEKIcBkKmf0rc=;
	b=FIeS6vE2cJ/Cmz2tO7mKP2Mmrn59XNsXQhLY00LtS5lm0v63US1FOx1tQzSalFHleOOZ
	 P84oq5m18skgSFXY9mB12ayWErqzTzX8vgqjG011/UkqHouSlT4YQT4C1CBL2GKFnYdov
	 UNlLftsngl9yniRcAU/NaLnVtjqUPcHgrUnJUyBdeiX9fJSKfJuDTlGEevnZ7b89SH7YA
	 omJuUOTyExlyJ6HSMg6hZbl9r/A5jeSLhZRYUzqlpdSs7VjJWbapc57qrkNdAHt2GIfD9
	 L0z++6TG1bhgSkLgDf6jZSnJMQfJe5MjaomQdX9KgQcNtj0N5PbT0f2KlaWYWrPHXyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AIlmLPqx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=On5alOIf;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7504606A687
	for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 06:17:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7504606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AIlmLPqx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=On5alOIf
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNbFYw2515942
	for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 06:17:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BwgRXf0YAA6ZJYMAVRvqyqRH4hFqz8cEKIcBkKmf0rc=; b=AIlmLPqxvUPfRHxy
	rZJTvr8xqiPzGd6+EgBEBhG/wyVioRBaXNUldqzfzYay9c55abiiO8q25/SwYGn+
	v2m2hWHktmkP3RAbiFHksr/SdpJfTm3Rq3l+01Hi90t0URq3AWWSnpicbmAfTFFH
	vCZqRmfUHXizaTIuXQwTaN7L4NcxhSygt0sDQGkD1B+OfO3zm2pMUU/8Ts47A9CY
	vS51Hp7h0rBKXtP82FcoyfukCng322qoC5RVXFHMagrOnt8xhRK0MRGKd7iaBjpJ
	oY52vjy/soU1aErdDYlAOsi5YCRzbDT3M6brZDpvoquz5YohSpJ8JLuw5NUoGS3i
	CePRVw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjp31m0r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 06:17:16 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8f2283d705fso3700727b3a.3
        for <iommu@lists.linux.dev>; Tue, 29 Dec 2026 22:17:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798611435; x=1799216235; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BwgRXf0YAA6ZJYMAVRvqyqRH4hFqz8cEKIcBkKmf0rc=;
        b=On5alOIfP6whnCWH9AKlTiaJpVtpIW0Znl7xEAk3d0X4Vv+xZQpGdEyjcWrMp5JIUE
         AyO1k1eP+COU0BL46dT6C+ZqlNscQfzm/hL+OR8dnOk2D/uzN3evSZpTAAS02UtFchUs
         twZhAzjBnuChdx/kkFSMoiqEgrzplePLhVixGeb6g6e8TQV8jJiwYqbdbMfo2QTD9qaz
         DaHudRkm2x0u0COtHuPVeNRQQwAKyQ1zRI6NCq+PEA2dd6jfme2e2ihnMDxDtVeWf23D
         yf7TmR4Dct9AwjvxXJxt6mI0livCnq9XdLU+Yjst6MTLjKKbl1DxeTh08lMxb1q302En
         AsKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611435; x=1799216235;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BwgRXf0YAA6ZJYMAVRvqyqRH4hFqz8cEKIcBkKmf0rc=;
        b=KCMyWiB+S5WemdtJBFOnKgB3zpj5C32vQ9v0qYNKV/jYwDxu26SYoF2EfM0Dt2EATG
         jkwhze+54/m/uGUJi9JU4DaD5uPRnUPRwnAfPPYNIixzYn7eKeHWc8fCsZ9ZS5LRp0QQ
         L0l9rKeb8Eqee+oIlS71+LcKgGdq8oMrLW9aWtkE19K3vg/NdzgbW7i4YEwHKy2aIjF8
         C99rzYG5fzr5zGC44Weo0R1M3zeLfhtZmALigg+/mZjM9q6lzH781IXafYiVuyzx61Te
         S0IFsaKNM1XPqWwx5h65zyRrqRZfqgsTgaU23Yd1o8bJGMx7TeeOMwm/hG5t3RETqrKD
         Sz4Q==
X-Forwarded-Encrypted: i=1; AL+hErFgFCpl+IPZzeRSxe7h/1wgeytek4CWd4GAwVxUDaRg7Bz7URIS8NlXSQQpLBxmiOSYmk54qw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFogocJ4Kzx7NEPztB+ymQfhlmPEi3nvNGwhfE/iorDEPk6rM4Q
	4OYSiK+IWhcqecpmUpAKD0KKeSXSkmYZ2+p1d96WDHQ7XI+dkQHatBlTJIfHSGFSNd+wf1VN9HV
	cPkwAGMm+v72nVUR+HmR3cx28dLlAFMpM+cCEJugKZdC58fZBs/Yhny7Bhg==
X-Gm-Gg: AZFdTZfeVaw3lM5Cx+ulW9F1JynOGpA+DPNYUq4+vF3ZPlx0lW+bXN+Oyqe/HSIv4hY
	C4tgH1ADa+kJoqvylpnv1M7bRVw1geIHuqFEv6A+e8PZdA3KjBVIAceIk6RkyBqVrWQ+ou0tGFm
	7V4PDpuoDkuXS65A5LSrACU+1d3M/eiMMnF9VFeNq4gC9Uk65O5ibCnvvmZ316Weq17i1MhRc3r
	5IxW1j8uYb/O2aK8LtefxyFrLGTQ1YP0Wz6ryqI0w4HJi4yccMeOZBU7CWSM6N49beqUIyAH2+w
	DWO8OiAYhjPfAuSc5xxuJZI2fT8jRJ/3J/b/GVTnJcrzxgMJdGTts74m/78VBDKFtFC7GKTpG4O
	szUdc36YMQnvM8W1j3RuP0QY48Ow8KKTVqvfQEtMEGrQmQ4gQ4qWqE5ZKE/zjfxCceJAVTR1PpJ
	zn3sexWAJYqwSqCO2EHjI=
X-Received: by 2002:a17:90b:3b8e:b0:3b9:c09a:d360 with SMTP id 98e67ed59e1d1-3bbbb48d277mr19283291a91.24.1798611434614;
        Tue, 29 Dec 2026 22:17:14 -0800 (PST)
X-Received: by 2002:a17:90b:3b8e:b0:3b9:c09a:d360 with SMTP id 98e67ed59e1d1-3bbbb48d277mr19283256a91.24.1798611434114;
        Tue, 29 Dec 2026 22:17:14 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.17.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:17:13 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:58 +0530
Subject: [PATCH v5 24/25] drm/msm: Register the DCP backend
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
Message-Id: <20261230-jshekhar-dcp-v4-v5-24-a036104d5bbf@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=903;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=XytBkmrDXXpB22bCBA4FFRJIczZTGJ2tfvMC+hBtirY=;
 b=O+PJrNQD8gOWZVL/UI8idSOxPzcoBUv+hthyGzA5yUR279dL7DAxfYzYPB9huetskK0WzENSq
 IiXIs0mNa8NCE+K3qnMbY2WVQ6uruRHgHg3bpo/vghrAJ1d3KZMSikD
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX3Ufk1hhQLbbS
 0LYY7dEhgTP2+ryKAgvFtbZ/oi8Q8ICriSkbYL8YwM4HveK2GnUK+t0UucwY8lfs0HFaSStXWay
 UNcUVNZWzIsUoV7Bj2mef+BZUUhqGQm3GO8pBDbAlRrx+Gi3KjE49jKEHry2q/CIJAXT6J2Bwr+
 86Wq2NHm5vb57XB3boHXPJItTeLAtaPy6RY2EJVCAkLnfubxOA2EPm6pgpNUT9o7M0KIPZgDHb0
 01QEkKnOs74ocAGpKpoW/SLPSgjTvXjBzpvxw95jYijlmYqy2lupHN66FJPtALBtVMePKVIL6tm
 qNTE7G9ZtB4Sd3EqgqsNYUOaAsw9ANZA+XF1wYz5usht+hqp1saxxucLE4ocrMJj76BkOEQhE/P
 rVyhrnOricYVSDHF/DwwlNj0NOnAmpehPC8ADN9vUrsVQYXKveyR71Fp11sqbLjCxgVy8/hc5Rm
 1qHxcBx/KOvqjyykQ6g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfXzPq8dJ+oCJBQ
 KxSboxDoS3mCgX6hX1XOlBpawvMSUEzG3J3U/rNIQfoGWSPJDaxNammmxSnWcomC746S/D7eefg
 5XormuuDzzgEyBHT4CUhmFQpDRmLdpo=
X-Proofpoint-ORIG-GUID: 2eSxGm0Xf-pj8uPiTJheCJiAfO6apmNU
X-Proofpoint-GUID: 2eSxGm0Xf-pj8uPiTJheCJiAfO6apmNU
X-Authority-Analysis: v=2.4 cv=PuQG/AM3 c=1 sm=1 tr=0 ts=6b34a1ec cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=BMemq1xz1GlmVizxLk0A:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 adultscore=0
 priorityscore=1501 phishscore=0 bulkscore=0 clxscore=1015 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300024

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

