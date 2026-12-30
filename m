Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611295;
	b=EI/2zdwbqJKudz4MiIZiI9s8SqiYRfWTvr4CNKJzXiutTnPQswIjWyCY+qIPSlYz6Sz4
	 qkN73gU5Swxe9jdQwrStQLaKq3FFnvIsCsXSTvt3K8LGQIlkYdoke5F5TprTTBb5ZBNp7
	 FKJNEgDowkOOSQ3W7bho3nDlxhVD6ikVTqfBvf6oXEdV9+r34wRnwAdHxpK2aSK+vDyGz
	 4+lW2wMcBcvAbFqxX0dhyAVp0ofMTAzI8YKe7pnY/2XDqchXeH5HtixBEYfCaRwMtXT1D
	 KcAqbq3KW/OQEnWCeVWMinTlYz1WVW8qAqX5KwSnXoYZlTx3qXd+N5MJitZqZBf0nlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611295;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7W5nDPitvbAgqdKdRfs7Rw/k+DsZdpDJUkSX/snUMiM=;
	b=KrCIMqUmyPNfDz+0nuNnkw3VmF/zXDyJEpX89eSu39Vgnd0xRtoCyaImsMTskhFDRSBn
	 PCe/NoPGfBGd/c5jZy8tElGud/Zlmf/3QLSqJbM5i87tZHVqY1D380yYfSQoHqfI5idpw
	 4Cgdo6EP8SkLs4V+i7Q6L9bcTbIdQF+V4U0aJuBAqLBRXC67t6hNcGl7TJ6G+WJ3UlE2h
	 P7JIjqjwwddp2zfIKlRg4f+vdejc/GDHRqBlYpQuS7Iz0qMwA8s2fpDkI+Wv4zWqRSZDB
	 M+rKuursSp7QIz1tf0fNzkzwCUy3E7u67boX+Fx8oUndQ1RPD7Pw7IRUjC57AOxz/zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MEaFUWaj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lod0lmIo;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D27ED606A335
	for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 06:14:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D27ED606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MEaFUWaj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lod0lmIo
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNcC5G3610389
	for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 06:14:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7W5nDPitvbAgqdKdRfs7Rw/k+DsZdpDJUkSX/snUMiM=; b=MEaFUWaj/nvCRWZT
	XRvKW/RP+sDmS+T5xtAoLoRUIfDXgsTlcsiRmx1RpjkZLo/WMYYHKXHTVSxpjnGz
	IV5EL7KZVaamALzGYPJts4SjL+h53or3NRFcmRo10TJF84WqIBRq08C8ZPILh7Fn
	UQTf2LY1+y1UAkbY/0kw1nh6V+tAkd7LF5LDO09T08q9JnvSIrxJCXeQJhnQ2Cfl
	NaIHRLd9III9ILty5kA9mk8+dOy+Y/9NUmqf9ZQzuLyODeqQPxZee8aHchrujA3S
	6fBUxN8Si+/KAyKlpfs530I+HhK8j7l8xpwApaqKwP/CrDK3IcDJYO3lbWv7gazS
	R8+Dgw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjnp9mw4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 06:14:53 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bc7656575bso3251513a91.1
        for <iommu@lists.linux.dev>; Tue, 29 Dec 2026 22:14:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798611293; x=1799216093; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7W5nDPitvbAgqdKdRfs7Rw/k+DsZdpDJUkSX/snUMiM=;
        b=Lod0lmIo92T4KuyDKUDLANXxLPfqMDUPZTN5q+QNABaL8TYeImZEw2rhs541ngBQRT
         LDEOze9+SG+AfIDxxpKd3NQpv2vUTnK6/hHs7anNKwnGf1QvPrWEktVDlAjuaoyZX1yG
         LvUBx0JO+JRNgyxrNI9MZfrEr1E1LFjv2P69mYlMLfnsKxwUC3Pe068pPZWyjOOYLMZ0
         PQjKyTCWySUCUjNGHtdJUqPTOFmFQgB2lfxcWTwHKaNIBeTzY7IgfxD1CGiRi3opIYUo
         8Rf4Ca2pnxcjNvCcKt6lH3B3nabQ0LfoIr1QSHUr3m7WWlo89m1kII01pcIZIWlvhmP1
         dJOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611293; x=1799216093;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7W5nDPitvbAgqdKdRfs7Rw/k+DsZdpDJUkSX/snUMiM=;
        b=PUcg2Yy1qh9IAB+v3/ZZLlRsj/3zyqnE27S6o5Gjzd45sl9slwhg8S5VQqjAmFAO9y
         wAjv2HGtiDCjSGFS71pL52/hCuE6UyQAB4Aq3vbQKrJOm2ImeSLLmMS0YgsOC64HG+N6
         f01ydH78h3FO5FatDPjAt1+0z6k3kzp9TNG2JC75kcHptiS20i1uab9z35j2aCqYYhBC
         5Sv2yXyNlfaDkwKfy2RvSo7fAvkSN1f99LOJmnrGonWP53Y03jtA6HinbkD5il4iojh6
         Eku/BU5qyBi5XnS1oK/eVV+ehOtWGrDw2NSYojyB+PRlRQt7u6nUiTYxuKcO8TPbDwfW
         ZWOA==
X-Forwarded-Encrypted: i=1; AL+hErHx/adBoTipkQS5wUOsHcLid1EvRlC3gbUHAxsySabrabUyqI7GH4FC7ikvgHpbVYI5+iaFVA==@lists.linux.dev
X-Gm-Message-State: AB4q+uE8GY6sbkBDBkJEfeGeOrFVa4QHbPJUMa+nXCA5jUaTE2r2wyrw
	x/sVbKoypGKLO4a7+QkRYVYBQdyrwt6QyMBvPaw/Kq5nEOdXQ+OB3FtaWdP03MtpIdSIqP+k7Df
	Tgu4std6RZzFIWMW1p/QqiRAWOj77fELnXfeyoL/ZiihTAGx7cs7APwZZiw==
X-Gm-Gg: AZFdTZfscVdbdYKgS6LB0DFS50vGAUz7SdTa/A2WJgANLTYzJklzXB4AtjfEJD0MZwz
	MNgfSfQwQow4x/gGYkS0SwBeF4enVtpWteRdNbu9R9Qks9AzDAf55jnjhTWsbwt5qP60SbOxkBh
	zQn4KAQuS3AHFTfuuohJPExIj4S8Dd8yRu4NdiG6t+HKVPO5QqM6GljJusepFybYwYUFwGb/pYk
	VJNyOXyVL4OL2YBfGQZZxzT1q2huxepm4r1/WaQvaNMxi05WBqdqdA+RZqXut8atw/01qWUzYCY
	VVv8ZwhNeHm71EqrUpUpB0MKST7Xo6O1qD37dAdj32YYWBtNZhYLXRIV3MKQrDQnk39fNTT2oCO
	RM42GiYNkeYT9Ds4HxX0F9/qxKEtS0nI4qSR50dL7dX6OskT6Y4aimdftW3ahh85hefx2iENNYO
	5PdWEAkeCq8eB082tV8dY=
X-Received: by 2002:a17:90b:53c8:b0:3bb:da18:3a3 with SMTP id 98e67ed59e1d1-3bbda181159mr18927479a91.49.1798611292714;
        Tue, 29 Dec 2026 22:14:52 -0800 (PST)
X-Received: by 2002:a17:90b:53c8:b0:3bb:da18:3a3 with SMTP id 98e67ed59e1d1-3bbda181159mr18927469a91.49.1798611292071;
        Tue, 29 Dec 2026 22:14:52 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.14.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:14:51 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:45 +0530
Subject: [PATCH v5 11/25] drm/msm/dcp: Add HFI DSI and panel commands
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261230-jshekhar-dcp-v4-v5-11-a036104d5bbf@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=31764;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=HIsy4RJoeCg+gJqJNKK8+Q82wCozfZ+rNo67IpRMR6w=;
 b=iqD+BcOOrIP0QNUvE59AFROfwBLjgxPIjfSem4F2tLzc4oNINthmOW4XnJS7K0iOKexv7+YjR
 K/F40PpmQHcDeXgw/PWSc8FHCn5aYD8zoc+RJcHhm9kNtXtTtM+AO3S
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfXzsR59RM4VKNs
 6XVFzDOmwUQbivOhCfJti0WnIylh/bWiqkEJ4lKKV86SG4sw2Yv87wP0kCzT2G3N2xaXRprxacv
 XZ1ukZ7HxF/QqYWHo3P8vkTZV8JtVhM=
X-Proofpoint-ORIG-GUID: dQnL8Z5cv_LgTyfQpjT03MpsfTMqwFkG
X-Authority-Analysis: v=2.4 cv=a/SlZkSF c=1 sm=1 tr=0 ts=6b34a15d cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=OH0DG-aXdIBdfoli1cUA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfXxIUrhe4o68cK
 fHCS6oDSOf0qXl90pdByhDZwwuoYHklFyxnicwyqmtWjw1sUprccnTFQ6q/LzJ0P03A8+o+bh6X
 oXsBpIBBdgc0k9IqvzjyyMtzwUM7kLE1v9FTndWCEwU6ym/7Ow9CWTlafAs1BWPBm2UtOsELAhe
 sqj2ILtBIgT9iBhwpftNB9d6ZcYOUvvwnP24X0hULRG1Ogbq3sbcGWMl5Ak9vuyL9XDTlwMeK+T
 dpIDdPHvHuuo+Zs0FQQEj6fIIYfGe+P6fJg9iVrP/YG5+HBJfd4nZXrmQRKpwyyW2ate/JuuMNL
 oHWi+m0IQLScQjp8UKw4xOOOuAbLn7/kK/Ho1kPJ7KQmZAHbremQYec3mSLSjd97tN4RzXQez0x
 oCgxo5LtZQoz5hwoUenbwq+/2tYxXZjmLdaFqUaOgaXXSxZGmdcjKkbrqW5q87+xy+GtCYIlSzr
 8dooW7nii1wK2rnhQIw==
X-Proofpoint-GUID: dQnL8Z5cv_LgTyfQpjT03MpsfTMqwFkG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 phishscore=0 spamscore=0
 priorityscore=1501 lowpriorityscore=0 malwarescore=0 clxscore=1015
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300024

Translate DSI host and panel operations into HFI commands. Firmware
owns the DSI hardware, so mode validation, display power, panel setup,
and DCS transfers must cross the HFI interface instead of accessing
controller registers from Linux.

Implement DSI mode validation, display session and power management,
panel initialization, and DCS transfer helpers while keeping them
separate from generic display commands.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/Makefile                 |   2 +
 drivers/gpu/drm/msm/dcp/dcp_dsi_config.h     |  72 +++
 drivers/gpu/drm/msm/dcp/dcp_hfi.h            |  21 +
 drivers/gpu/drm/msm/dcp/dcp_hfi_dsi.c        | 166 +++++++
 drivers/gpu/drm/msm/dcp/dcp_hfi_dsi_config.c | 629 +++++++++++++++++++++++++++
 5 files changed, 890 insertions(+)

diff --git a/drivers/gpu/drm/msm/Makefile b/drivers/gpu/drm/msm/Makefile
index 4a6101395987..377b584e06ae 100644
--- a/drivers/gpu/drm/msm/Makefile
+++ b/drivers/gpu/drm/msm/Makefile
@@ -76,6 +76,8 @@ msm-display-$(CONFIG_DRM_MSM_MDP5) += \
 msm-display-$(CONFIG_DRM_MSM_DCP) += \
 	dcp/dcp_hfi_core.o \
 	dcp/dcp_hfi_crtc.o \
+	dcp/dcp_hfi_dsi.o \
+	dcp/dcp_hfi_dsi_config.o \
 	dcp/dcp_hfi_encoder.o \
 	dcp/dcp_hfi_kms.o \
 	dcp/dcp_hfi_plane.o \
diff --git a/drivers/gpu/drm/msm/dcp/dcp_dsi_config.h b/drivers/gpu/drm/msm/dcp/dcp_dsi_config.h
new file mode 100644
index 000000000000..cfd822fd2fc8
--- /dev/null
+++ b/drivers/gpu/drm/msm/dcp/dcp_dsi_config.h
@@ -0,0 +1,72 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ *
+ * DCP DSI output configuration shared by the HFI implementation and the
+ * DRM DSI bridge.
+ */
+
+#ifndef __DCP_DSI_CONFIG_H__
+#define __DCP_DSI_CONFIG_H__
+
+#include <linux/dma-mapping.h>
+#include <linux/sizes.h>
+#include <linux/types.h>
+
+#include "hfi/hfi_defs_panel.h"
+
+struct drm_dsc_config;
+
+#define DCP_DSI_MAX_PHY_TIMINGS	32
+
+/**
+ * struct dcp_dsi_hfi_config - DSI configuration passed to HFI.
+ *
+ * This contains the DSI output configuration plus mode-dependent values
+ * assembled before the HFI configuration commands are sent.
+ */
+struct dcp_dsi_hfi_config {
+	u32 display_type;
+	u32 num_ctrls;
+	u32 ctrl_indices[4];
+	u32 num_phys;
+	u32 phy_indices[4];
+	u32 vsync_source;
+	u32 te_dcs_command;
+	u32 dma_trigger;
+	u32 stream_trigger;
+	u32 wr_mem_start;
+	u32 wr_mem_continue;
+	u32 dma_sched_line;
+	u32 dma_sched_window;
+	u32 phy_type;
+	bool cphy_mode;
+	bool lp11_init;
+	bool ulps_supported;
+	bool bllp_eof_power_mode;
+	bool bllp_power_mode;
+	u32 lane_map;
+	u32 color_order;
+	bool esd_enabled;
+	bool esd_host_controlled;
+	/* Firmware ESD buffer addresses must remain mapped through panel deinit. */
+	struct hfi_panel_esd_config esd_config;
+	u32 jitter_numer;
+	u32 jitter_denom;
+	dma_addr_t dcs_tx_dva;
+	dma_addr_t dcs_tx_iova;
+	u32 dcs_tx_buf_size;
+	u32 phy_timings[DCP_DSI_MAX_PHY_TIMINGS];
+	u32 num_phy_timings;
+	const struct drm_dsc_config *dsc;
+	bool dsc_rc_override; /* Send the DRM DSC rate-control ranges to HFI. */
+	u32 topology_mixer_count;
+	u32 topology_enc_count;
+	u32 topology_intf_count;
+};
+
+/* DCS buffers use IOVAs directly in the firmware command descriptor. */
+#define DCP_DSI_DCS_TX_BUF_SIZE	SZ_4K
+#define DCP_DSI_DCS_RX_BUF_SIZE	SZ_4K
+
+#endif /* __DCP_DSI_CONFIG_H__ */
diff --git a/drivers/gpu/drm/msm/dcp/dcp_hfi.h b/drivers/gpu/drm/msm/dcp/dcp_hfi.h
index be3818d2f67f..80653d012acb 100644
--- a/drivers/gpu/drm/msm/dcp/dcp_hfi.h
+++ b/drivers/gpu/drm/msm/dcp/dcp_hfi.h
@@ -240,4 +240,25 @@ int dcp_hfi_get_capabilities(struct dcp_hfi *hfi, struct dcp_caps *caps);
 int dcp_hfi_set_display_property(struct dcp_hfi *hfi, u32 session_id,
 				 u32 prop_id, u32 value);
 
+struct dcp_dsi_hfi_config;
+int dcp_hfi_dsi_configure(struct dcp_hfi *hfi, u32 dsi_idx,
+			  const struct drm_display_mode *mode,
+			  const struct mipi_dsi_device *dsi,
+			  const struct dcp_dsi_hfi_config *cfg);
+int dcp_hfi_display_enable(struct dcp_hfi *hfi, u32 intf_idx,
+			   u32 display_id, u32 *session_id);
+int dcp_hfi_display_mode_validate(struct dcp_hfi *hfi, u32 session_id,
+				  const struct drm_display_mode *mode,
+				  u64 clk_rate_hz);
+int dcp_hfi_display_set_mode(struct dcp_hfi *hfi, u32 session_id,
+			     const struct drm_display_mode *mode,
+			     u64 clk_rate_hz);
+int dcp_hfi_display_post_enable(struct dcp_hfi *hfi, u32 session_id);
+int dcp_hfi_display_disable(struct dcp_hfi *hfi, u32 session_id);
+int dcp_hfi_display_post_disable(struct dcp_hfi *hfi, u32 session_id);
+ssize_t dcp_hfi_dcs_transfer(struct dcp_hfi *hfi, u32 session_id,
+			     const struct mipi_dsi_msg *msg,
+			     void *tx_buf, dma_addr_t tx_iova,
+			     void *rx_buf, dma_addr_t rx_iova,
+			     u32 post_wait_ms, u32 ctrl_idx);
 #endif /* __DCP_HFI_H__ */
diff --git a/drivers/gpu/drm/msm/dcp/dcp_hfi_dsi.c b/drivers/gpu/drm/msm/dcp/dcp_hfi_dsi.c
new file mode 100644
index 000000000000..2f8aaca6f347
--- /dev/null
+++ b/drivers/gpu/drm/msm/dcp/dcp_hfi_dsi.c
@@ -0,0 +1,166 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ *
+ * HFI commands for the DSI display-session lifecycle.
+ * DSI configuration and DCS transfers are implemented in dcp_hfi_dsi_config.c.
+ */
+
+#include <linux/device.h>
+#include <drm/drm_modes.h>
+
+#include "dcp_hfi.h"
+#include "dcp_hfi_priv.h"
+#include "hfi/hfi_commands_display.h"
+#include "hfi/hfi_defs_common.h"
+#include "hfi/hfi_defs_display.h"
+#include "hfi/hfi_packet.h"
+#include "hfi/hfi_packer.h"
+#include "hfi/hfi_properties_display.h"
+
+static void dcp_hfi_fill_mode_info(struct hfi_display_mode_info *info,
+				   const struct drm_display_mode *mode)
+{
+	memset(info, 0, sizeof(*info));
+	info->size            = sizeof(*info);
+	info->h_active        = mode->hdisplay;
+	info->h_back_porch    = mode->htotal - mode->hsync_end;
+	info->h_sync_width    = mode->hsync_end - mode->hsync_start;
+	info->h_front_porch   = mode->hsync_start - mode->hdisplay;
+	info->h_skew          = mode->hskew;
+	info->h_sync_polarity = !!(mode->flags & DRM_MODE_FLAG_PHSYNC);
+	info->v_active        = mode->vdisplay;
+	info->v_back_porch    = mode->vtotal - mode->vsync_end;
+	info->v_sync_width    = mode->vsync_end - mode->vsync_start;
+	info->v_front_porch   = mode->vsync_start - mode->vdisplay;
+	info->v_sync_polarity = !!(mode->flags & DRM_MODE_FLAG_PVSYNC);
+	info->refresh_rate    = drm_mode_vrefresh(mode);
+	info->clk_rate_hz_lo = lower_32_bits((u64)mode->clock * 1000);
+	info->clk_rate_hz_hi = upper_32_bits((u64)mode->clock * 1000);
+}
+
+static void dcp_hfi_dump_mode_info(struct dcp_hfi *hfi, const char *cmd,
+				   u32 session_id,
+				   const struct hfi_display_mode_info *info)
+{
+	dev_dbg(hfi->dev,
+		"HFI %s s=%u h=%u/%u/%u/%u v=%u/%u/%u/%u p=%u/%u r=%u clk=%llu sz=%u\n",
+		cmd, session_id,
+		info->h_active, info->h_back_porch, info->h_sync_width,
+		info->h_front_porch,
+		info->v_active, info->v_back_porch, info->v_sync_width,
+		info->v_front_porch,
+		info->h_sync_polarity, info->v_sync_polarity,
+		info->refresh_rate,
+		(u64)info->clk_rate_hz_lo | ((u64)info->clk_rate_hz_hi << 32),
+		info->size);
+}
+
+int dcp_hfi_display_mode_validate(struct dcp_hfi *hfi, u32 session_id,
+				  const struct drm_display_mode *mode, u64 clk_rate_hz)
+{
+	struct hfi_display_mode_info info;
+	int ret;
+
+	dcp_hfi_fill_mode_info(&info, mode);
+	info.clk_rate_hz_lo = lower_32_bits(clk_rate_hz);
+	info.clk_rate_hz_hi = upper_32_bits(clk_rate_hz);
+	dcp_hfi_dump_mode_info(hfi, "HFI MODE_VALIDATE", session_id, &info);
+
+	ret = dcp_hfi_send_sync(hfi,
+				HFI_COMMAND_DISPLAY_MODE_VALIDATE,
+				HFI_CMD_BUFF_DISPLAY, session_id,
+				HFI_PAYLOAD_U32_ARRAY,
+				&info, sizeof(info),
+				HFI_TX_FLAGS_RESPONSE_REQUIRED |
+				HFI_TX_FLAGS_NON_DISCARDABLE,
+				NULL, 0,
+				DCP_HFI_TIMEOUT_MODE_MS);
+
+	return ret;
+}
+
+int dcp_hfi_display_set_mode(struct dcp_hfi *hfi, u32 session_id,
+			     const struct drm_display_mode *mode, u64 clk_rate_hz)
+{
+	struct hfi_display_mode_info info;
+	int ret;
+
+	dcp_hfi_fill_mode_info(&info, mode);
+	info.clk_rate_hz_lo = lower_32_bits(clk_rate_hz);
+	info.clk_rate_hz_hi = upper_32_bits(clk_rate_hz);
+	dcp_hfi_dump_mode_info(hfi, "HFI SET_MODE", session_id, &info);
+
+	ret = dcp_hfi_send_sync(hfi,
+				HFI_COMMAND_DISPLAY_SET_MODE,
+				HFI_CMD_BUFF_DISPLAY, session_id,
+				HFI_PAYLOAD_U32_ARRAY,
+				&info, sizeof(info),
+				HFI_TX_FLAGS_RESPONSE_REQUIRED |
+				HFI_TX_FLAGS_NON_DISCARDABLE,
+				NULL, 0,
+				DCP_HFI_TIMEOUT_MODE_MS);
+
+	return ret;
+}
+
+int dcp_hfi_display_enable(struct dcp_hfi *hfi, u32 intf_idx, u32 display_id,
+			   u32 *session_id)
+{
+	int ret;
+
+	ret = dcp_hfi_send_sync(hfi,
+				HFI_COMMAND_DISPLAY_ENABLE,
+				HFI_CMD_BUFF_DISPLAY, display_id,
+				HFI_PAYLOAD_NONE, NULL, 0,
+				HFI_TX_FLAGS_RESPONSE_REQUIRED |
+				HFI_TX_FLAGS_NON_DISCARDABLE,
+				NULL, 0,
+				DCP_HFI_TIMEOUT_DISPLAY_MS);
+	if (ret) {
+		dev_err(hfi->dev,
+			"HFI DISPLAY_ENABLE intf=%u display_id=%u failed: %d\n",
+			intf_idx, display_id, ret);
+		return ret;
+	}
+
+	*session_id = display_id;
+
+	return 0;
+}
+
+int dcp_hfi_display_post_enable(struct dcp_hfi *hfi, u32 session_id)
+{
+	return dcp_hfi_send_sync(hfi,
+				 HFI_COMMAND_DISPLAY_POST_ENABLE,
+				 HFI_CMD_BUFF_DISPLAY, session_id,
+				 HFI_PAYLOAD_NONE, NULL, 0,
+				 HFI_TX_FLAGS_RESPONSE_REQUIRED |
+				 HFI_TX_FLAGS_NON_DISCARDABLE,
+				 NULL, 0,
+				 DCP_HFI_TIMEOUT_DISPLAY_MS);
+}
+
+int dcp_hfi_display_disable(struct dcp_hfi *hfi, u32 session_id)
+{
+	return dcp_hfi_send_sync(hfi,
+				 HFI_COMMAND_DISPLAY_DISABLE,
+				 HFI_CMD_BUFF_DISPLAY, session_id,
+				 HFI_PAYLOAD_NONE, NULL, 0,
+				 HFI_TX_FLAGS_RESPONSE_REQUIRED |
+				 HFI_TX_FLAGS_NON_DISCARDABLE,
+				 NULL, 0,
+				 DCP_HFI_TIMEOUT_DISPLAY_MS);
+}
+
+int dcp_hfi_display_post_disable(struct dcp_hfi *hfi, u32 session_id)
+{
+	return dcp_hfi_send_sync(hfi,
+				 HFI_COMMAND_DISPLAY_POST_DISABLE,
+				 HFI_CMD_BUFF_DISPLAY, session_id,
+				 HFI_PAYLOAD_NONE, NULL, 0,
+				 HFI_TX_FLAGS_RESPONSE_REQUIRED |
+				 HFI_TX_FLAGS_NON_DISCARDABLE,
+				 NULL, 0,
+				 DCP_HFI_TIMEOUT_DISPLAY_MS);
+}
diff --git a/drivers/gpu/drm/msm/dcp/dcp_hfi_dsi_config.c b/drivers/gpu/drm/msm/dcp/dcp_hfi_dsi_config.c
new file mode 100644
index 000000000000..f98b6a4d0c9c
--- /dev/null
+++ b/drivers/gpu/drm/msm/dcp/dcp_hfi_dsi_config.c
@@ -0,0 +1,629 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ *
+ * HFI commands for DSI configuration and DCS transfers.
+ * Firmware owns the DSI controller and PHY.
+ */
+
+#include <linux/device.h>
+#include <linux/math64.h>
+#include <drm/display/drm_dsc.h>
+#include <drm/drm_modes.h>
+#include <drm/drm_mipi_dsi.h>
+
+#include "dcp_dsi_config.h"
+#include "dcp_hfi.h"
+#include "dcp_hfi_priv.h"
+#include "hfi/hfi_commands_display.h"
+#include "hfi/hfi_commands_panel.h"
+#include "hfi/hfi_defs_common.h"
+#include "hfi/hfi_defs_panel.h"
+#include "hfi/hfi_packet.h"
+#include "hfi/hfi_packer.h"
+#include "hfi/hfi_properties_panel.h"
+
+#define DCP_DSI_CTRL_CMD_READ              BIT(0)
+#define DCP_DSI_CTRL_CMD_FETCH_MEMORY      BIT(5)
+#define DCP_DSI_CTRL_CMD_LAST_COMMAND      BIT(6)
+
+static u32 dcp_bpp_to_hfi(u32 bpp)
+{
+	switch (bpp) {
+	case 16: return HFI_PANEL_BPP_16;
+	case 18: return HFI_PANEL_BPP_18;
+	case 30: return HFI_PANEL_BPP_30;
+	case 24:
+	default: return HFI_PANEL_BPP_24;
+	}
+}
+
+static u32 dcp_dsi_traffic_mode(const struct mipi_dsi_device *dsi)
+{
+	if (!(dsi->mode_flags & MIPI_DSI_MODE_VIDEO))
+		return HFI_PANEL_TRAFFIC_NON_BURST_SYNC_EVENT_MODE;
+	if (dsi->mode_flags & MIPI_DSI_MODE_VIDEO_BURST)
+		return HFI_PANEL_TRAFFIC_BURST_MODE;
+	if (dsi->mode_flags & MIPI_DSI_MODE_VIDEO_SYNC_PULSE)
+		return HFI_PANEL_TRAFFIC_NON_BURST_SYNC_PULSE_MODE;
+	return HFI_PANEL_TRAFFIC_NON_BURST_SYNC_EVENT_MODE;
+}
+
+static u32 dcp_lanes_to_hfi(u32 num_lanes)
+{
+	u32 mask = HFI_PANEL_LANE_0;
+
+	if (num_lanes >= 2)
+		mask |= HFI_PANEL_LANE_1;
+	if (num_lanes >= 3)
+		mask |= HFI_PANEL_LANE_2;
+	if (num_lanes >= 4)
+		mask |= HFI_PANEL_LANE_3;
+
+	return mask;
+}
+
+static bool dcp_hfi_dsi_wait(struct dcp_hfi *hfi,
+			     struct dcp_hfi_completion *comp)
+{
+	if (wait_for_completion_timeout(&comp->done,
+					msecs_to_jiffies(DCP_HFI_TIMEOUT_DISPLAY_MS)))
+		return false;
+
+	/* Serialize removal with response completion before the stack object dies. */
+	dcp_hfi_pending_find(hfi, comp->packet_id);
+	return true;
+}
+
+static int dcp_hfi_dsi_validate_esd_config(const struct dcp_dsi_hfi_config *cfg)
+{
+	const struct hfi_panel_esd_config *esd = &cfg->esd_config;
+
+	if (!cfg->esd_enabled || cfg->esd_host_controlled)
+		return 0;
+
+	switch (esd->status_mode) {
+	case HFI_PANEL_ESD_STATUS_MODE_REG_READ:
+		if (!esd->count || !esd->groups ||
+		    !(esd->hfi_dsi_cmd_desc_lsb | esd->hfi_dsi_cmd_desc_msb) ||
+		    !(esd->status_values_lsb | esd->status_values_msb))
+			return -EINVAL;
+		return 0;
+	case HFI_PANEL_ESD_STATUS_MODE_SW_SIM_SUCCESS:
+	case HFI_PANEL_ESD_STATUS_MODE_SW_SIM_FAILURE:
+		return 0;
+	default:
+		return -EINVAL;
+	}
+}
+
+int dcp_hfi_dsi_configure(struct dcp_hfi *hfi, u32 dsi_idx,
+			  const struct drm_display_mode *mode,
+			  const struct mipi_dsi_device *dsi,
+			  const struct dcp_dsi_hfi_config *cfg)
+{
+	u32 bllp_eof, bllp_pwr, dma_trig, lane_map, num_phys;
+	u32 display_type, link_bpp_x16, traffic_mode, vsync_source;
+	struct dcp_hfi_completion comp1, comp2, comp3;
+	struct hfi_header_info hdr_info1, hdr_info2;
+	u32 num_ctrls, num_lanes, num_props;
+	u32 dma_win, payload[128], wr_cont;
+	struct hfi_cmd_buff_hdl hdl1, hdl2;
+	bool timeout1, timeout2, timeout3;
+	u32 phy_type, str_trig, wr_start;
+	struct hfi_packet_info pkt_info;
+	struct dcp_hfi_buf *buf1, *buf2;
+	u32 packet_id2, packet_id3;
+	bool cphy, lp11, ulps;
+	bool is_cmd_mode;
+	u32 packet_id;
+	u32 color_ord;
+	int bpp, ret;
+	bool tx_eot;
+	u32 te_dcs;
+	u64 clk_hz;
+	u32 vc_id;
+	u32 *p;
+
+	if (cfg->num_ctrls > ARRAY_SIZE(cfg->ctrl_indices) ||
+	    cfg->num_phys > ARRAY_SIZE(cfg->phy_indices))
+		return -EINVAL;
+
+	ret = dcp_hfi_dsi_validate_esd_config(cfg);
+	if (ret) {
+		dev_err(hfi->dev, "PANEL_INIT: invalid firmware ESD configuration\n");
+		return ret;
+	}
+
+	display_type = cfg->display_type;
+	vsync_source = cfg->vsync_source;
+	phy_type = cfg->phy_type;
+	num_lanes = dsi->lanes;
+	bpp = mipi_dsi_pixel_format_to_bpp(dsi->format);
+	if (bpp < 0)
+		return -EINVAL;
+	is_cmd_mode = !(dsi->mode_flags & MIPI_DSI_MODE_VIDEO);
+	traffic_mode = dcp_dsi_traffic_mode(dsi);
+	link_bpp_x16 = bpp << 4;
+
+	buf1 = dcp_hfi_buf_alloc(hfi);
+	if (!buf1) {
+		dev_err(hfi->dev, "HFI PANEL_INIT: TX buffer exhausted\n");
+		return -ENOMEM;
+	}
+
+	hdl1.cmd_buffer = buf1->data;
+	hdl1.size       = DCP_HFI_BUF_SIZE;
+
+	hdr_info1.num_packets   = 0;
+	hdr_info1.cmd_buff_type = HFI_CMD_BUFF_DISPLAY;
+	hdr_info1.object_id     = dsi_idx;
+	hdr_info1.header_id     = dcp_hfi_next_packet_id(hfi);
+
+	ret = hfi_create_header(&hdl1, &hdr_info1);
+	if (ret) {
+		dev_err(hfi->dev, "PANEL_INIT: hfi_create_header (A) failed: %d\n",
+			ret);
+		goto err_free_buf1;
+	}
+
+	num_props = 0;
+
+	p = payload + 1;
+	num_props++;
+	p += HFI_PACK(p, HFI_PROPERTY_PANEL_TIMING_MODE_COUNT, 1);
+
+	/* DCS TX buffer is described by both DVA and IOVA properties. */
+	if (cfg->dcs_tx_iova && cfg->dcs_tx_dva &&
+	    !(cfg->dcs_tx_iova & 0x3ff) && !(cfg->dcs_tx_dva & 0x3ff)) {
+		num_props++;
+		p += HFI_PACK(p, HFI_PROPERTY_PANEL_DCS_CMD_TX_BUF_DVA,
+			       lower_32_bits(cfg->dcs_tx_dva),
+			       upper_32_bits(cfg->dcs_tx_dva),
+			       cfg->dcs_tx_buf_size, 0, 0);
+		num_props++;
+		p += HFI_PACK(p, HFI_PROPERTY_PANEL_DCS_CMD_TX_BUF_IOVA,
+			       lower_32_bits(cfg->dcs_tx_iova),
+			       upper_32_bits(cfg->dcs_tx_iova),
+			       cfg->dcs_tx_buf_size, 0, 0);
+	}
+	payload[0] = num_props;
+
+	packet_id = dcp_hfi_next_packet_id(hfi);
+	pkt_info.cmd          = HFI_COMMAND_PANEL_INIT_PANEL_CAPS;
+	pkt_info.id           = dsi_idx & 0xFFFF;
+	pkt_info.flags        = HFI_TX_FLAGS_RESPONSE_REQUIRED |
+				 HFI_TX_FLAGS_NON_DISCARDABLE;
+	pkt_info.packet_id    = packet_id;
+	pkt_info.payload_type = HFI_PAYLOAD_U32_ARRAY;
+	pkt_info.payload_size = (u32)((p - payload) * sizeof(u32));
+	pkt_info.payload_ptr  = payload;
+
+	ret = hfi_create_full_packet(&hdl1, &pkt_info);
+	if (ret)
+		goto err_free_buf1;
+
+	dev_dbg(hfi->dev,
+		"dsi%u: DCP mode %dx%d@%dHz clk=%ukHz ht=%u hs=%u/%u vt=%u vs=%u/%u f=0x%x\n",
+		dsi_idx, mode->hdisplay, mode->vdisplay,
+		drm_mode_vrefresh(mode), mode->clock,
+		mode->htotal, mode->hsync_start, mode->hsync_end,
+		mode->vtotal, mode->vsync_start, mode->vsync_end,
+		mode->flags);
+
+	te_dcs = cfg->te_dcs_command;
+	dma_trig = cfg->dma_trigger;
+	str_trig = cfg->stream_trigger;
+	wr_start = cfg->wr_mem_start;
+	wr_cont = cfg->wr_mem_continue;
+	lane_map = cfg->lane_map;
+	color_ord = cfg->color_order;
+	vc_id = dsi->channel;
+	dma_win = cfg->dma_sched_window;
+	lp11 = cfg->lp11_init;
+	cphy = cfg->cphy_mode;
+	ulps = cfg->ulps_supported;
+	tx_eot = !(dsi->mode_flags & MIPI_DSI_MODE_NO_EOT_PACKET);
+	bllp_eof = cfg->bllp_eof_power_mode;
+	bllp_pwr = cfg->bllp_power_mode;
+	num_ctrls = cfg->num_ctrls;
+	num_phys = cfg->num_phys;
+	num_props = 0;
+
+	p = payload + 1;
+
+	num_props++;
+	p += HFI_PACK(p, HFI_PROPERTY_PANEL_PHYSICAL_TYPE, phy_type);
+	num_props++;
+	p += HFI_PACK(p, HFI_PROPERTY_PANEL_BPP, dcp_bpp_to_hfi(bpp));
+	num_props++;
+	p += HFI_PACK(p, HFI_PROPERTY_PANEL_LANES_STATE,
+		       dcp_lanes_to_hfi(num_lanes));
+	num_props++;
+	p += HFI_PACK(p, HFI_PROPERTY_PANEL_OPERATING_MODE,
+		       is_cmd_mode ? HFI_PANEL_CMD_MODE_8_BIT :
+		       HFI_PANEL_VIDEO_MODE_8_BIT);
+	num_props++;
+	p += HFI_PACK(p, HFI_PROPERTY_PANEL_DISPLAY_TYPE, display_type);
+	num_props++;
+	p += HFI_PACK(p, HFI_PROPERTY_PANEL_VSYNC_SOURCE, vsync_source);
+	num_props++;
+	p += HFI_PACK(p, HFI_PROPERTY_PANEL_TRAFFIC_MODE, traffic_mode);
+	num_props++;
+	p += HFI_PACK(p, HFI_PROPERTY_PANEL_TE_DCS_COMMAND, te_dcs);
+	num_props++;
+	p += HFI_PACK(p, HFI_PROPERTY_PANEL_DMA_TRIGGER, dma_trig);
+	num_props++;
+	p += HFI_PACK(p, HFI_PROPERTY_PANEL_STREAM_TRIGGER, str_trig);
+	num_props++;
+	p += HFI_PACK(p, HFI_PROPERTY_PANEL_WR_MEM_START, wr_start);
+	num_props++;
+	p += HFI_PACK(p, HFI_PROPERTY_PANEL_WR_MEM_CONTINUE, wr_cont);
+	num_props++;
+	p += HFI_PACK(p, HFI_PROPERTY_PANEL_LP11_INIT, lp11 ? HFI_TRUE : HFI_FALSE);
+	num_props++;
+	p += HFI_PACK(p, HFI_PROPERTY_PANEL_CPHY_MODE, cphy ? HFI_TRUE : HFI_FALSE);
+	num_props++;
+	p += HFI_PACK(p, HFI_PROPERTY_PANEL_ULPS_SUPPORTED,
+		       ulps ? HFI_TRUE : HFI_FALSE);
+	num_props++;
+	p += HFI_PACK(p, HFI_PROPERTY_PANEL_TX_EOT_APPEND,
+		       tx_eot ? HFI_TRUE : HFI_FALSE);
+	num_props++;
+	p += HFI_PACK(p, HFI_PROPERTY_PANEL_BLLP_EOF_POWER_MODE,
+		       bllp_eof ? HFI_TRUE : HFI_FALSE);
+	num_props++;
+	p += HFI_PACK(p, HFI_PROPERTY_PANEL_BLLP_POWER_MODE,
+		       bllp_pwr ? HFI_TRUE : HFI_FALSE);
+	num_props++;
+	p += HFI_PACK(p, HFI_PROPERTY_PANEL_COLOR_ORDER, color_ord);
+	num_props++;
+	p += HFI_PACK(p, HFI_PROPERTY_PANEL_VIRTUAL_CHANNEL_ID, vc_id);
+	num_props++;
+	p += HFI_PACK(p, HFI_PROPERTY_PANEL_LANE_MAP, lane_map);
+	/* Host-controlled or disabled ESD must not enable firmware polling. */
+	if (cfg->esd_enabled && !cfg->esd_host_controlled) {
+		const struct hfi_panel_esd_config *esd = &cfg->esd_config;
+
+		num_props++;
+		p += HFI_PACK(p, HFI_PROPERTY_PANEL_ESD_CONFIG,
+			       sizeof(*esd), esd->status_mode,
+			       esd->count, esd->groups,
+			       esd->hfi_dsi_cmd_desc_lsb,
+			       esd->hfi_dsi_cmd_desc_msb,
+			       esd->valid_params_lsb, esd->valid_params_msb,
+			       esd->status_values_lsb, esd->status_values_msb);
+	}
+
+	num_props++;
+	*p++ = HFI_PACK_KEY(HFI_PROPERTY_PANEL_CTRL_NUM, 0, 1 + num_ctrls);
+	*p++ = num_ctrls;
+	memcpy(p, cfg->ctrl_indices, num_ctrls * sizeof(*p));
+	p += num_ctrls;
+
+	num_props++;
+	*p++ = HFI_PACK_KEY(HFI_PROPERTY_PANEL_PHY_NUM, 0, 1 + num_phys);
+	*p++ = num_phys;
+	memcpy(p, cfg->phy_indices, num_phys * sizeof(*p));
+	p += num_phys;
+
+	num_props++;
+	p += HFI_PACK(p, HFI_PROPERTY_PANEL_DMA_SCHEDULE_WINDOW, dma_win);
+	payload[0] = num_props;
+
+	packet_id3 = dcp_hfi_next_packet_id(hfi);
+	pkt_info.cmd          = HFI_COMMAND_PANEL_INIT_GENERIC_CAPS;
+	pkt_info.flags        = HFI_TX_FLAGS_NON_DISCARDABLE | HFI_TX_FLAGS_RESPONSE_REQUIRED;
+	pkt_info.packet_id    = packet_id3;
+	pkt_info.payload_size = (u32)((p - payload) * sizeof(u32));
+	pkt_info.payload_ptr  = payload;
+
+	ret = hfi_create_full_packet(&hdl1, &pkt_info);
+	if (ret)
+		goto err_free_buf1;
+
+	buf2 = dcp_hfi_buf_alloc(hfi);
+	if (!buf2) {
+		dev_err(hfi->dev, "HFI PANEL_INIT: TX buffer exhausted (B)\n");
+		ret = -ENOMEM;
+		goto err_free_buf1;
+	}
+
+	hdl2.cmd_buffer = buf2->data;
+	hdl2.size       = DCP_HFI_BUF_SIZE;
+
+	hdr_info2.num_packets   = 0;
+	hdr_info2.cmd_buff_type = HFI_CMD_BUFF_DISPLAY;
+	hdr_info2.object_id     = dsi_idx;
+	hdr_info2.header_id     = dcp_hfi_next_packet_id(hfi);
+
+	ret = hfi_create_header(&hdl2, &hdr_info2);
+	if (ret) {
+		dev_err(hfi->dev, "PANEL_INIT: hfi_create_header (B) failed: %d\n",
+			ret);
+		goto err_free_both;
+	}
+
+	num_props = 7; /* timing properties; PHY and DSC are optional. */
+
+	if (cfg->dsc)
+		num_props++;
+	if (cfg->dsc && cfg->dsc_rc_override)
+		num_props++;
+	if (cfg->num_phy_timings)
+		num_props++;
+	p = payload;
+	*p++ = num_props;
+	p = payload + 1;
+
+	*p++ = HFI_PACK_KEY(HFI_PROPERTY_PANEL_INDEX, 0, 1);
+	*p++ = 0;
+
+	/* HFI PANEL_CLOCKRATE carries the selected DSI bit clock per lane. */
+	if (cfg->dsc && cfg->dsc->bits_per_pixel)
+		link_bpp_x16 = cfg->dsc->bits_per_pixel;
+	clk_hz = dsi->hs_rate ? dsi->hs_rate :
+		div_u64((u64)mode->clock * 1000 * link_bpp_x16,
+			num_lanes * 16);
+	*p++ = HFI_PACK_KEY(HFI_PROPERTY_PANEL_CLOCKRATE, 0, 2);
+	*p++ = lower_32_bits(clk_hz);
+	*p++ = upper_32_bits(clk_hz);
+
+	*p++ = HFI_PACK_KEY(HFI_PROPERTY_PANEL_FRAMERATE, 0, 1);
+	*p++ = drm_mode_vrefresh(mode);
+
+	/* Firmware expects numerator/denominator timing jitter per mode. */
+	*p++ = HFI_PACK_KEY(HFI_PROPERTY_PANEL_JITTER, 0, 2);
+	*p++ = cfg->jitter_numer;
+	*p++ = cfg->jitter_denom;
+
+	*p++ = HFI_PACK_KEY(HFI_PROPERTY_PANEL_RESOLUTION_DATA, 0, 14);
+	*p++ = mode->hdisplay;                       /* active_width */
+	*p++ = mode->vdisplay;                       /* active_height */
+	*p++ = mode->hsync_start - mode->hdisplay;   /* h_front_porch */
+	*p++ = mode->htotal - mode->hsync_end;       /* h_back_porch */
+	*p++ = 0;                                    /* h_left_border */
+	*p++ = 0;                                    /* h_right_border */
+	*p++ = mode->hsync_end - mode->hsync_start;  /* h_pulse_width */
+	*p++ = mode->hskew;                          /* h_sync_skew */
+	*p++ = 0;                                    /* h_sync_pulse (TODO: confirm) */
+	*p++ = mode->vsync_start - mode->vdisplay;   /* v_front_porch */
+	*p++ = mode->vtotal - mode->vsync_end;       /* v_back_porch */
+	*p++ = 0;                                    /* v_top_border */
+	*p++ = 0;                                    /* v_bottom_border */
+	*p++ = mode->vsync_end - mode->vsync_start;  /* v_pulse_width */
+
+	/* Topology fields follow the firmware panel format. */
+	*p++ = HFI_PACK_KEY(HFI_PROPERTY_PANEL_DISPLAY_TOPOLOGY, 0, 4);
+	*p++ = 1;
+	*p++ = cfg->topology_mixer_count;
+	*p++ = cfg->topology_enc_count;
+	*p++ = cfg->topology_intf_count;
+
+	*p++ = HFI_PACK_KEY(HFI_PROPERTY_PANEL_DEFAULT_TOPOLOGY_INDEX, 0, 1);
+	*p++ = 0;
+
+	if (cfg->dsc) {
+		u32 chroma_format = 0;
+		u32 color_space = 0;
+
+		if (cfg->dsc->native_422)
+			chroma_format = 1;
+		else if (cfg->dsc->native_420)
+			chroma_format = 2;
+		if (cfg->dsc->native_422 || cfg->dsc->native_420)
+			color_space = 1;
+
+		*p++ = HFI_PACK_KEY(HFI_PROPERTY_PANEL_COMPRESSION_DATA, 0, 12);
+		*p++ = HFI_PANEL_COMPRESSION_DSC;
+		*p++ = (cfg->dsc->dsc_version_major << 4) |
+			cfg->dsc->dsc_version_minor;
+		*p++ = 0; /* scr_version is not set by DRM DSC config. */
+		*p++ = cfg->dsc->slice_height;
+		*p++ = cfg->dsc->slice_width;
+		*p++ = 1; /* one slice per packet */
+		*p++ = cfg->dsc->bits_per_component;
+		*p++ = 0; /* no post-PPS delay */
+		*p++ = cfg->dsc->bits_per_pixel;
+		*p++ = chroma_format;
+		*p++ = color_space;
+		*p++ = cfg->dsc->block_pred_enable;
+	}
+
+	if (cfg->dsc && cfg->dsc_rc_override) {
+		struct hfi_panel_compression_rc_override rc_override = {};
+
+		unsigned int i;
+
+		for (i = 0; i < ARRAY_SIZE(rc_override.min_qp); i++) {
+			rc_override.min_qp[i] = cfg->dsc->rc_range_params[i].range_min_qp;
+			rc_override.max_qp[i] = cfg->dsc->rc_range_params[i].range_max_qp;
+			rc_override.offsets[i] = cfg->dsc->rc_range_params[i].range_bpg_offset;
+		}
+
+		*p++ = HFI_PACK_KEY(HFI_PROPERTY_PANEL_COMPRESSION_RC_OVERRIDE, 0,
+				sizeof(rc_override) / sizeof(u32));
+		memcpy(p, &rc_override, sizeof(rc_override));
+		p += sizeof(rc_override) / sizeof(u32);
+	}
+
+	/* DCP computes PHY timings unless an explicit override is supplied. */
+	if (cfg->num_phy_timings) {
+		u32 n = min_t(u32, cfg->num_phy_timings, DCP_DSI_MAX_PHY_TIMINGS);
+
+		*p++ = HFI_PACK_KEY(HFI_PROPERTY_PANEL_DPHY_TIMINGS, 0, n + 1);
+		*p++ = n;
+		memcpy(p, cfg->phy_timings, n * sizeof(*p));
+		p += n;
+	}
+
+	packet_id2 = dcp_hfi_next_packet_id(hfi);
+	pkt_info.cmd          = HFI_COMMAND_PANEL_INIT_TIMING_MODE_CAPS;
+	pkt_info.flags        = HFI_TX_FLAGS_NON_DISCARDABLE | HFI_TX_FLAGS_RESPONSE_REQUIRED;
+	pkt_info.packet_id    = packet_id2;
+	pkt_info.payload_size = (u32)((p - payload) * sizeof(u32));
+	pkt_info.payload_ptr  = payload;
+
+	ret = hfi_create_full_packet(&hdl2, &pkt_info);
+	if (ret)
+		goto err_free_both;
+
+	/*
+	 * Header A carries 2 packets (PANEL_CAPS, GENERIC_CAPS); firmware
+	 * ACKs each individually by its own packet_id. comp1 is registered
+	 * internally by dcp_hfi_send_cmd_async() below; comp3 must be
+	 * pre-registered here or its response is dropped as "no pending
+	 * completion". Header B carries only TIMING_MODE_CAPS (the topology
+	 * property that drives DCP's MDP resource reservation) — comp2 is
+	 * registered internally by its own dcp_hfi_send_cmd_async() call.
+	 */
+	init_completion(&comp1.done);
+	comp1.resp_data = NULL;
+	comp1.resp_len  = 0;
+	comp1.status    = 0;
+	comp1.packet_id = packet_id;
+
+	init_completion(&comp2.done);
+	comp2.resp_data = NULL;
+	comp2.resp_len  = 0;
+	comp2.status    = 0;
+	comp2.packet_id = packet_id2;
+
+	init_completion(&comp3.done);
+	comp3.resp_data = NULL;
+	comp3.resp_len  = 0;
+	comp3.status    = 0;
+	comp3.packet_id = packet_id3;
+
+	ret = dcp_hfi_pending_add(hfi, &comp3);
+	if (ret) {
+		dev_err(hfi->dev,
+			"dsi%u: PANEL_INIT: failed to register GENERIC_CAPS completion: %d\n",
+			dsi_idx, ret);
+		goto err_free_both;
+	}
+
+	ret = dcp_hfi_send_cmd_async(hfi, buf1,
+				     hfi_get_header_size(&hdl1), &comp1);
+	if (ret) {
+		dev_err(hfi->dev,
+			"dsi%u: PANEL_INIT caps/generic (header A) failed\n",
+			dsi_idx);
+		dcp_hfi_pending_find(hfi, packet_id3);
+		dcp_hfi_buf_free(hfi, buf2);
+		return ret;
+	}
+
+	/* Stack completions must be retired before returning after submission. */
+	ret = dcp_hfi_send_cmd_async(hfi, buf2,
+				     hfi_get_header_size(&hdl2), &comp2);
+	if (ret) {
+		dev_err(hfi->dev,
+			"dsi%u: HFI_COMMAND_PANEL_INIT_TIMING_MODE_CAPS (header B) failed\n",
+			dsi_idx);
+		comp2.packet_id = 0; /* never registered/in-flight, nothing to wait on */
+	}
+
+	timeout1 = dcp_hfi_dsi_wait(hfi, &comp1);
+	timeout3 = dcp_hfi_dsi_wait(hfi, &comp3);
+	if (comp2.packet_id)
+		timeout2 = dcp_hfi_dsi_wait(hfi, &comp2);
+	else
+		timeout2 = false;
+
+	if (timeout1 || timeout2 || timeout3) {
+		dev_err(hfi->dev,
+			"dsi%u: HFI PANEL_INIT timed out (caps=%d timing_mode=%d generic=%d)\n",
+			dsi_idx, !timeout1, !timeout2, !timeout3);
+		return -ETIMEDOUT;
+	}
+
+	if (ret)
+		return ret; /* header B send_cmd_async failure, comp1/comp3 now retired */
+
+	if (comp1.status || comp2.status || comp3.status)
+		dev_err(hfi->dev,
+			"dsi%u: PANEL_INIT failed: caps=%d topology=%d generic=%d\n",
+			dsi_idx, comp1.status, comp2.status, comp3.status);
+
+	return comp1.status ? comp1.status :
+	       comp2.status ? comp2.status : comp3.status;
+
+err_free_both:
+	dcp_hfi_buf_free(hfi, buf2);
+err_free_buf1:
+	dcp_hfi_buf_free(hfi, buf1);
+	return ret;
+}
+
+ssize_t dcp_hfi_dcs_transfer(struct dcp_hfi *hfi, u32 session_id,
+			     const struct mipi_dsi_msg *msg,
+			     void *tx_buf, dma_addr_t tx_iova,
+			     void *rx_buf, dma_addr_t rx_iova,
+			     u32 post_wait_ms, u32 ctrl_idx)
+{
+	struct hfi_dsi_cmd_desc cmd_desc = {};
+	static atomic_t seq_no = ATOMIC_INIT(0);
+	int ret;
+
+	if (!msg || !msg->tx_buf || !msg->tx_len)
+		return -EINVAL;
+
+	if (msg->rx_len && (!msg->rx_buf || !rx_buf))
+		return -EINVAL;
+
+	if (msg->tx_len > DCP_DSI_DCS_TX_BUF_SIZE) {
+		dev_err(hfi->dev, "DCS TX too large: %zu > %u\n",
+			msg->tx_len, DCP_DSI_DCS_TX_BUF_SIZE);
+		return -EINVAL;
+	}
+
+	memcpy(tx_buf, msg->tx_buf, msg->tx_len);
+
+	cmd_desc.size             = sizeof(cmd_desc);
+	cmd_desc.channel          = msg->channel;
+	cmd_desc.type             = msg->type;
+	cmd_desc.flags            = msg->flags;
+	cmd_desc.tx_len           = msg->tx_len;
+	cmd_desc.tx_buff_addr_lsb = lower_32_bits(tx_iova);
+	cmd_desc.tx_buff_addr_msb = upper_32_bits(tx_iova);
+	cmd_desc.ctrl_idx         = ctrl_idx;
+	cmd_desc.ctrl_flags       = DCP_DSI_CTRL_CMD_FETCH_MEMORY |
+					DCP_DSI_CTRL_CMD_LAST_COMMAND;
+	if (msg->rx_len)
+		cmd_desc.ctrl_flags |= DCP_DSI_CTRL_CMD_READ;
+	cmd_desc.last_command     = 1;
+	cmd_desc.post_wait_ms     = post_wait_ms;
+	cmd_desc.seq_no           = atomic_inc_return(&seq_no);
+
+	if (msg->rx_len > 0) {
+		if (msg->rx_len > DCP_DSI_DCS_RX_BUF_SIZE)
+			return -EINVAL;
+		memset(rx_buf, 0, msg->rx_len);
+		cmd_desc.rx_len           = msg->rx_len;
+		cmd_desc.rx_buff_addr_lsb = lower_32_bits(rx_iova);
+		cmd_desc.rx_buff_addr_msb = upper_32_bits(rx_iova);
+	}
+
+	ret = dcp_hfi_send_sync(hfi,
+				HFI_COMMAND_DISPLAY_TRANSFER_DCS_CMD,
+				HFI_CMD_BUFF_DISPLAY,
+				session_id,
+				HFI_PAYLOAD_U32_ARRAY,
+				&cmd_desc, sizeof(cmd_desc),
+				HFI_TX_FLAGS_RESPONSE_REQUIRED |
+				HFI_TX_FLAGS_NON_DISCARDABLE,
+				NULL, 0,
+				DCP_HFI_TIMEOUT_DISPLAY_DCS_MS);
+	if (ret) {
+		dev_err(hfi->dev,
+			"HFI DCS_TRANSFER type=0x%x len=%zu failed: %d\n",
+			msg->type, msg->tx_len, ret);
+		return ret;
+	}
+
+	if (msg->rx_len > 0)
+		memcpy(msg->rx_buf, rx_buf, msg->rx_len);
+
+	return msg->rx_len ? msg->rx_len : msg->tx_len;
+}

-- 
2.43.0

