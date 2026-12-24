Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798092083;
	b=CASEQ2xGWAzVvE/knUFKEZWRlaWUpDfVJ06TSQHkbU7zD0PG9rOSvRD2vuROMFrV8b1/
	 ljQBkak83dlLcPc7jJuEK+tT0O5PDrgc3vHsyRmYGcS6Jib/E9ekGgl1xqlyX1tIMrm0m
	 BrzQlq9tQt6ix9ox9Xn7BNesb03TLF5z0rODS3BqdFElES6zQ1hIsjRr5MQqGXYNVoBO7
	 /c/Zt3AsP+IsDkxE9qaIvr1QCAlW2Q3QOy9eFXFLrbtB/fcR6NQhIWW/otFCI0onn2AZG
	 3fjx5eCVFw4F9nNxKNXOuRYoAOrVHSRUWimthzKhbIjk9zwKy8ghkEnQiyhhbS3S8eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798092083;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lWWZ3R+GNCLZgXnHKwnnShMVKdEqMVY9dG/xhyW4/Qw=;
	b=5m2PLpXUUT6FjVUxJ7lxop/ByM9wIsflwbitTBFCTrCY5A9rm3uhvMeo9CPURSS4T4Yf
	 54ETIm8tPDKHDmwmieWQ4oXBtUjhwCbZpxZk9dNHIsNpssYmyuvQvKQDtgrZtSdPxg5ET
	 vsgnfgfKP9VNhyUbL3PPEtOVa/iSCDlYT7sMTd8mfFPsKkK/ka1JHUrXKeot5Y4bwR8Ds
	 a+c0AAzB+UgTNuzJE875Hloq4bHqj2QSbL2tNh4bmuXMNz0xoemiOiGwxLKsKdPwcBPnE
	 /KmfFA2hI+8AeN17CfHANO62i3F7GUA44w28N0HKMJVLAR4tha281bjLHhzRNxWVS3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OX8colLf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g4UGdawQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC210606A337
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 06:01:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC210606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OX8colLf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g4UGdawQ
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SOlU741339
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 06:01:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lWWZ3R+GNCLZgXnHKwnnShMVKdEqMVY9dG/xhyW4/Qw=; b=OX8colLfNFRJq1q+
	oXK5MXGCbhveRcM2J4sCKOwcmFmH+w5FNBdYneGyVmNnDcLqT+Nb8y8JFLIpb22m
	c3XIh/av36SG3HEtsjTHo/o9WVQVXcO0vGnuwVfrUQ6WKD6ZzuePifGUET8bB8ei
	GC8Uz0yKl0XK4IAEMi9v2X62w6mnjAG+pY21qFM0K/nAuwkV01ECF1dg3sUpiF+q
	9diQbYz2k3YhtTX3W/0GMe+0X1W/GFy0dzK0BaOzxkbiTZqMtPK30gtVdYdsBIYu
	7TIL4Igc+HuFW4jx25U+eQqB7LFuVeLO9PkCRkUz6m3JN/kquQtIjkzC+cjycTdr
	BFE6Ig==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfxnjcd2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 06:01:21 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b9c4f48b8aso3202115a91.1
        for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 22:01:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798092081; x=1798696881; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lWWZ3R+GNCLZgXnHKwnnShMVKdEqMVY9dG/xhyW4/Qw=;
        b=g4UGdawQsvawRzphm1XBP5j21xwza3aYVF8fQRcv7ceLAAjSKIdbca4CbQFE4WaPfN
         tjMk5DlCrSqP0PfImh5r1mNoNS6U+oTtnwuPIrkoiBEsEeDXTSbNMtRcmvI8Sy8REPkW
         EG4l7gMgZlCZFgn2hBjpfFp7E6Sinuekxk9PNKt+/GE7qXydRjVEGJ0Xk5/wYQB9qy49
         Q6anVY3+fZWj2rtrqXBtMzFm6F1GyBh2xIHZvwLsqvKQrHjZt28Z1izHWtdrWmAPPCTb
         4N0EGNDNGKwKEUmu0P53Bg28VBTHEePl5EjkrZobYnEG6GsjW7enCsHaob7PjUIFOmfK
         QpYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798092081; x=1798696881;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lWWZ3R+GNCLZgXnHKwnnShMVKdEqMVY9dG/xhyW4/Qw=;
        b=mwqbF0pv4S17Ko/rTy7bpeQL2CcnM22g6ggl/I4wETM6IaOyUVJ86OMCTFX00KS0vZ
         /c4yG1XwIh6760QrVBRptQyiKHBZTjQl6jHcb6ZDEemdwld/TIOwrGNLmS95lCI96OrY
         1gD7xO5+T1VW/5pntBCabzC9VcY1c2LkZ/4nAGrMNwBxvKbwMDzPl+RXPJvJMbkFX5Tc
         8Z1s+vxpy9TzUuXvP6bOSLGD3Eq3LvFcKeI5SPIgqFQgIMZXDG+lUIWsJqLSRTcYWcqJ
         fBsg4mP9/vvd8Vi0WCAOD2KZph4G3g7OfWLiLfdPKAZ1WD0PxDyGqpcPThFjcy9JuBLt
         DSVw==
X-Forwarded-Encrypted: i=1; AL+hErGYlnhkE77mj7R69T1c3lXkIpfQdsSWVykD+RyihLqDBnYa9TU8ei+z8D6QQ8FLNGKwmmYFwA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEj8d/E8hQGha6GBNOa6We8WzMjekUNJbcXj6ABYwSDQXXKpdhK
	LKA4N4CQEXDJlRI/wUYGGPG3YF2+JIdflwuxJaVMYHgPQk2no6VxF0u7hVClQQICuGPhf10QKha
	oA6mRngtOVkyzZxRpY+hNNSGYGwmUXbSxW7eTl7by3rz4PAojXl1ZyKXU/A==
X-Gm-Gg: AZFdTZeccPkxsOf0EMaLwjWFRoJqlcvm/QEtKK8vCU+15Iq7XfLuOJX4V+tlFAZ16Kg
	jOHiMqf/0WGpPJKsa3Ov+ap6yHAqI0UeDxd8POjb2+sJQayMc6ZpUVDtbd17xGiAQPJTC2WPXTR
	BGvixGRea7fZiD0Q9P6rXiPKLISeMSPDn3Zi+3/bFqcLCmOe5bnJnByY0buyyaGZuk9AlE6R8By
	N75qQwEC/P3ek0XhCicTOTrf4q7zEXcxeTLInljDnlulOB/c1ulnmRjwfACZ/bfrPDC703v4HMi
	KSd8nQwGxwKsaF+s6uL7hGPEPod67Phhcq+TDkdDAedJCbHtWYECB30TP3hcoNp+T4AUMy9pO8S
	mFkmNBTuJ6Vaap6/TA7AAb1+23XQGbX4Xrvm2gFpmk6uiZrU5z5jPej+ikAfdIBsncj4vS3DymT
	IOE/VFNDorhnWGd/0Oyhs=
X-Received: by 2002:a17:90b:570e:b0:3bb:9909:b837 with SMTP id 98e67ed59e1d1-3bbbb7c6c97mr6456983a91.40.1798092080945;
        Wed, 23 Dec 2026 22:01:20 -0800 (PST)
X-Received: by 2002:a17:90b:570e:b0:3bb:9909:b837 with SMTP id 98e67ed59e1d1-3bbbb7c6c97mr6456920a91.40.1798092080270;
        Wed, 23 Dec 2026 22:01:20 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm12490778b3a.21.2026.12.23.22.01.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:01:19 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 11:27:22 +0530
Subject: [PATCH v4 22/25] drm/msm/dcp: Add DCP VirtIO driver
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
Message-Id: <20261224-jshekhar-dcp-v4-v4-22-cc623f1deaa0@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091829; l=18308;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=/ORAFwB2Jc+VA9YEYWbBS1TvUtzNVFu/qFCXUpg3Di4=;
 b=nFN1YGGLCY6dujJgue1q9wOhqNI061bkwJJ83vg9L8eS828bAu5XT+iP1ngICCJF3bH95BIOv
 UlttkCSgOilAAXM9L6qdGvgZUWNXxYMfJ+Uw2Sqd52GqWeTTIGzO45G
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-GUID: MCs5TlDZ1B8SgoIbGDrB9wrBNC1rnTsw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX5X+JaslJtrUS
 tHP4hesfbE5uv8CJ6bQ1Td83wepTdDUfmrhlIKCAPav382rmMk2DOKfGgpnenV0MEUXowWd0s/w
 O3WUjHuOyXMvQ62iy80sEdy3U5yXxv9hh7ofNLIhl3a8JeY3c3q09rivC4ecVz8UqAqpRckQryJ
 B/LKODg+PbdNntETu1j3gYShrXrm/uC9fXzay1Slx+J9BoMKPOgujI1GDgDuXVDNVKVpv9CSzbw
 wxqKuF4fsirSlYYjJYcSJ4DmKw1aRkUC8RP0ym085lJpe5bK8awgiWMHJ69Bf3mxUK2CxW6Lf2n
 DPAU2VowYMpN/uvux0B0dn6Xc6w8dex6VSDGr3TrzuE4swUVQrw3ioi/ctpKvSuiN5EfvqmO9tM
 5AzqRNBS/xiCSiBRaJci+DTNhw54gkbcN35UGrUuBwMmMk93x8ipAIBvC1PVNeQpdUKfxd/0hKm
 iPUalCpepPt4qivgEow==
X-Proofpoint-ORIG-GUID: MCs5TlDZ1B8SgoIbGDrB9wrBNC1rnTsw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX54Ykif6j9gwh
 YR7KIgoPUBLwGVwnZInuIPPd/RDBcQnEfcgm4elutLbmRk7/5yCgJawlP0nJfctfE42qzCRM/Sy
 YDgb1TStGDRaX0kJmoTBnAsDk+fgrag=
X-Authority-Analysis: v=2.4 cv=J4U/fwnS c=1 sm=1 tr=0 ts=6b2cb531 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=LbqFEj-6taUOIdhxem0A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240023

Add the DCP function driver that binds the VirtIO device to MSM DRM.
Without a function driver, Linux cannot establish HFI queues, discover
firmware capabilities, or register the firmware-owned display backend.

Set up the DCP DMA and IOMMU identity, initialize VirtIO and HFI
transport, register the MSM DRM component, and synchronize suspend,
resume, remove, and shutdown with in-flight HFI activity. Export init
and exit hooks for MSM DRM registration.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/Makefile         |   2 +
 drivers/gpu/drm/msm/dcp/dcp_drv.c    | 215 +++++++++++++++++++++++
 drivers/gpu/drm/msm/dcp/dcp_drv.h    |  15 ++
 drivers/gpu/drm/msm/dcp/dcp_virtio.c | 325 +++++++++++++++++++++++++++++++++++
 drivers/gpu/drm/msm/dcp/dcp_virtio.h |  12 ++
 drivers/gpu/drm/msm/msm_drv.h        |   8 +
 6 files changed, 577 insertions(+)

diff --git a/drivers/gpu/drm/msm/Makefile b/drivers/gpu/drm/msm/Makefile
index b6b6368ea227..5e2a1f2f0e2d 100644
--- a/drivers/gpu/drm/msm/Makefile
+++ b/drivers/gpu/drm/msm/Makefile
@@ -87,6 +87,8 @@ msm-display-$(CONFIG_DRM_MSM_DCP) += \
 	dcp/dcp_hfi_plane.o \
 	dcp/dcp_power.o \
 	dcp/dcp_encoder.o \
+	dcp/dcp_drv.o \
+	dcp/dcp_virtio.o \
 	dcp/hfi/hfi_packer.o \
 	dcp/hfi/hfi_unpacker.o \
 	dcp/hfi/hfi_utils.o
diff --git a/drivers/gpu/drm/msm/dcp/dcp_drv.c b/drivers/gpu/drm/msm/dcp/dcp_drv.c
new file mode 100644
index 000000000000..11ef1255e83c
--- /dev/null
+++ b/drivers/gpu/drm/msm/dcp/dcp_drv.c
@@ -0,0 +1,215 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ * DCP VirtIO driver.
+ */
+
+#include <linux/component.h>
+#include <linux/device.h>
+#include <linux/dma-mapping.h>
+#include <linux/of.h>
+#include <linux/of_platform.h>
+#include <linux/panic_notifier.h>
+#include <linux/pm_runtime.h>
+
+#define DCP_DPU_AUTOSUSPEND_DELAY_MS	5000
+
+#include "dcp_drv.h"
+#include "dcp_dpu_kms.h"
+#include "dcp_hfi.h"
+#include "dcp_power.h"
+#include "dcp_virtio.h"
+#include "msm_drv.h"
+#include "msm_kms.h"
+
+int dcp_subsystem_dev_init(struct dcp_drv *drv)
+{
+	struct virtio_device *vdev = drv->vdev;
+	struct device_node *dcp_subsystem_node;
+	struct platform_device *pdev;
+	struct device *dev;
+	char busid[32];
+	bool iommu_mapped;
+	int ret;
+
+	dcp_subsystem_node = of_node_get(vdev->dev.of_node);
+	if (!dcp_subsystem_node) {
+		dev_err(&vdev->dev, "no DCP subsystem DT node\n");
+		return -ENODEV;
+	}
+
+	snprintf(busid, sizeof(busid), "display-subsystem.%s",
+		 dev_name(vdev->dev.parent));
+
+	/*
+	 * DMA APIs accept a generic device, but MSM's component-master callbacks
+	 * still require a platform device and use its driver data. Create one for
+	 * the display-subsystem node and configure it with the display function's
+	 * IOMMU identity for DMA and msm_kms_init_vm().
+	 */
+	pdev = of_platform_device_create(dcp_subsystem_node, busid, vdev->dev.parent);
+	if (!pdev) {
+		dev_err(&vdev->dev, "dcp_subsystem_dev creation failed\n");
+		of_node_put(dcp_subsystem_node);
+		return -ENODEV;
+	}
+	dev = &pdev->dev;
+
+	dev->dma_parms = &drv->dcp_subsystem_dma_parms;
+	dma_set_max_seg_size(dev, UINT_MAX);
+
+	ret = of_dma_configure_id(dev, dcp_subsystem_node, true, NULL);
+	if (ret) {
+		dev_err(dev, "of_dma_configure_id failed: %d\n", ret);
+		goto err_destroy;
+	}
+
+	iommu_mapped = device_iommu_mapped(dev);
+	if (!iommu_mapped) {
+		dev_err(dev, "no IOMMU group attached\n");
+		ret = -ENODEV;
+		goto err_destroy;
+	}
+
+	dev_dbg(dev, "display-subsystem: iommu_mapped=%d iommu_group=%d\n",
+		iommu_mapped,
+		dev->iommu_group ? iommu_group_id(dev->iommu_group) : -1);
+
+	pm_runtime_set_active(dev);
+	pm_runtime_enable(dev);
+	pm_runtime_set_autosuspend_delay(dev, DCP_DPU_AUTOSUSPEND_DELAY_MS);
+	pm_runtime_use_autosuspend(dev);
+
+	drv->dcp_subsystem_dev = pdev;
+	drv->dcp_subsystem_node = dcp_subsystem_node;
+
+	return 0;
+
+err_destroy:
+	of_platform_device_destroy(dev, NULL);
+	of_node_put(dcp_subsystem_node);
+	return ret;
+}
+
+void dcp_subsystem_dev_deinit(struct dcp_drv *drv)
+{
+	if (!drv->dcp_subsystem_dev)
+		return;
+
+	pm_runtime_disable(&drv->dcp_subsystem_dev->dev);
+	of_platform_device_destroy(&drv->dcp_subsystem_dev->dev, NULL);
+	of_node_put(drv->dcp_subsystem_node);
+	drv->dcp_subsystem_dev = NULL;
+}
+
+int dcp_pm_prepare(struct device *vdev_dev)
+{
+	struct dcp_drv *drv = vdev_dev ?
+		dev_to_virtio(vdev_dev)->priv : NULL;
+
+	if (!drv || !drv->dcp_subsystem_dev)
+		return 0;
+
+	return msm_kms_pm_prepare(&drv->dcp_subsystem_dev->dev);
+}
+
+void dcp_pm_complete(struct device *vdev_dev)
+{
+	struct dcp_drv *drv = vdev_dev ?
+		dev_to_virtio(vdev_dev)->priv : NULL;
+
+	if (!drv || !drv->dcp_subsystem_dev)
+		return;
+
+	msm_kms_pm_complete(&drv->dcp_subsystem_dev->dev);
+}
+
+int dcp_component_register(struct dcp_drv *drv)
+{
+	struct device *dev = &drv->dcp_subsystem_dev->dev;
+	struct component_match *match = NULL;
+	int ret;
+
+	ret = dcp_dpu_kms_init_dsi_bridges(drv->kms, &match);
+	if (ret) {
+		dev_err(dev, "DSI host initialization failed: %d\n", ret);
+		dcp_dpu_kms_cleanup_bridges(drv->kms);
+		return ret;
+	}
+
+	/* A GPU is optional for the DCP display-only DRM device. */
+	ret = msm_add_gpu_components(dev, NULL, &match);
+	if (ret)
+		dev_err(dev, "failed to add GPU components: %d\n", ret);
+
+	ret = component_master_add_with_match(dev, &msm_drm_ops, match);
+	if (ret) {
+		dev_err(dev, "component_master_add_with_match failed: %d\n",
+			ret);
+		dcp_dpu_kms_cleanup_bridges(drv->kms);
+		return ret;
+	}
+
+	return 0;
+}
+
+void dcp_component_unregister(struct dcp_drv *drv)
+{
+	struct device *dev = &drv->dcp_subsystem_dev->dev;
+
+	component_master_del(dev, &msm_drm_ops);
+	dcp_dpu_kms_cleanup_bridges(drv->kms);
+}
+
+static int dcp_panic_notifier_cb(struct notifier_block *nb,
+				 unsigned long action, void *data)
+{
+	struct dcp_drv *drv = container_of(nb, struct dcp_drv, panic_notifier);
+
+	if (drv->hfi)
+		atomic_set(&drv->hfi->shutdown_in_progress, 1);
+
+	return NOTIFY_OK;
+}
+
+void dcp_panic_notifier_register(struct dcp_drv *drv)
+{
+	drv->panic_notifier.notifier_call = dcp_panic_notifier_cb;
+	atomic_notifier_chain_register(&panic_notifier_list, &drv->panic_notifier);
+}
+
+void dcp_panic_notifier_unregister(struct dcp_drv *drv)
+{
+	atomic_notifier_chain_unregister(&panic_notifier_list, &drv->panic_notifier);
+}
+
+static bool dcp_drivers_registered;
+
+void __init msm_dcp_register(void)
+{
+	int ret;
+
+	ret = dcp_virtio_register();
+	if (ret) {
+		pr_err("DCP: failed to register VirtIO driver: %d\n", ret);
+		return;
+	}
+
+	ret = dcp_power_register();
+	if (ret) {
+		dcp_virtio_unregister();
+		pr_err("DCP: failed to register power provider: %d\n", ret);
+		return;
+	}
+
+	dcp_drivers_registered = true;
+}
+
+void __exit msm_dcp_unregister(void)
+{
+	if (!dcp_drivers_registered)
+		return;
+
+	dcp_virtio_unregister();
+	dcp_power_unregister();
+}
diff --git a/drivers/gpu/drm/msm/dcp/dcp_drv.h b/drivers/gpu/drm/msm/dcp/dcp_drv.h
index 44d9b2cd5171..b19f8027aa3a 100644
--- a/drivers/gpu/drm/msm/dcp/dcp_drv.h
+++ b/drivers/gpu/drm/msm/dcp/dcp_drv.h
@@ -12,7 +12,9 @@
 
 #include "dcp_hfi.h"
 
+struct virtio_device;
 struct dcp_dpu_kms;
+struct component_match;
 
 struct dcp_drv {
 	struct virtio_device	*vdev;
@@ -23,6 +25,19 @@ struct dcp_drv {
 	struct dcp_dpu_kms	*kms;
 	struct dcp_caps		 caps;
 	struct notifier_block	 panic_notifier;
+	bool			 vqs_allocated;
 };
 
+int dcp_subsystem_dev_init(struct dcp_drv *drv);
+void dcp_subsystem_dev_deinit(struct dcp_drv *drv);
+
+int dcp_component_register(struct dcp_drv *drv);
+void dcp_component_unregister(struct dcp_drv *drv);
+
+int dcp_pm_prepare(struct device *vdev_dev);
+void dcp_pm_complete(struct device *vdev_dev);
+
+void dcp_panic_notifier_register(struct dcp_drv *drv);
+void dcp_panic_notifier_unregister(struct dcp_drv *drv);
+
 #endif /* __DCP_DRV_H__ */
diff --git a/drivers/gpu/drm/msm/dcp/dcp_virtio.c b/drivers/gpu/drm/msm/dcp/dcp_virtio.c
new file mode 100644
index 000000000000..880445e8369c
--- /dev/null
+++ b/drivers/gpu/drm/msm/dcp/dcp_virtio.c
@@ -0,0 +1,325 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ * DCP VirtIO device driver.
+ */
+
+#include <linux/err.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/pci_ids.h>
+#include <linux/pm_runtime.h>
+#include <linux/slab.h>
+#include <linux/virtio.h>
+#include <linux/virtio_config.h>
+#include <linux/virtio_ids.h>
+
+#include "dcp_drv.h"
+#include "dcp_dpu_kms.h"
+#include "dcp_hfi.h"
+#include "dcp_power.h"
+#include "dcp_virtio.h"
+#include "msm_drv.h"
+#include "msm_kms.h"
+
+static void dcp_virtio_hfi_cleanup(struct dcp_drv *drv);
+
+static const unsigned int dcp_virtio_features[] = {
+	VIRTIO_F_VERSION_1,
+	VIRTIO_F_NOTIFICATION_DATA,
+	VIRTIO_F_RING_RESET,
+	VIRTIO_F_ACCESS_PLATFORM,
+};
+
+static int dcp_virtio_find_vqs(struct virtio_device *vdev,
+			       struct virtqueue *vqs[DCP_NUM_VQS])
+{
+	struct virtqueue_info vqs_info[DCP_NUM_VQS] = {
+		[DCP_VQ_CMD]  = { .name = "cmd",  .callback = dcp_hfi_cmd_callback },
+		[DCP_VQ_RESP] = { .name = "resp", .callback = dcp_hfi_resp_callback },
+	};
+	int ret;
+
+	ret = virtio_find_vqs(vdev, DCP_NUM_VQS, vqs, vqs_info, NULL);
+	if (ret)
+		return ret;
+
+	ret = dcp_power_set_resp_vq(&vdev->dev, vqs[DCP_VQ_RESP]);
+	if (ret)
+		vdev->config->del_vqs(vdev);
+
+	return ret;
+}
+
+static void dcp_virtio_del_vqs(struct virtio_device *vdev)
+{
+	dcp_power_set_resp_vq(&vdev->dev, NULL);
+	vdev->config->del_vqs(vdev);
+}
+
+/*
+ * The VirtIO core owns transport discovery. This driver owns HFI setup and
+ * creates the DRM component only after firmware capabilities are available.
+ */
+static int dcp_virtio_probe(struct virtio_device *vdev)
+{
+	struct dcp_drv *drv;
+	struct virtqueue *vqs[DCP_NUM_VQS];
+	struct dcp_dpu_kms *dcp_kms;
+	struct msm_drm_private *priv;
+	int ret;
+
+	/* The VirtIO function node identifies DCP on the generic MMIO host. */
+	if (!vdev->dev.of_node ||
+	    !of_device_is_compatible(vdev->dev.of_node, "virtio,device34"))
+		return -ENODEV;
+
+	dev_dbg(&vdev->dev, "DCP VirtIO probe started\n");
+
+	drv = devm_kzalloc(&vdev->dev, sizeof(*drv), GFP_KERNEL);
+	if (!drv)
+		return -ENOMEM;
+
+	drv->vdev = vdev;
+	vdev->priv = drv;
+
+	if (!virtio_has_feature(vdev, VIRTIO_F_VERSION_1)) {
+		dev_err(&vdev->dev, "VIRTIO_F_VERSION_1 not negotiated\n");
+		return -ENODEV;
+	}
+
+	/* Access-platform is required for the firmware-visible IOVA mappings. */
+	if (!virtio_has_feature(vdev, VIRTIO_F_ACCESS_PLATFORM)) {
+		dev_err(&vdev->dev, "VIRTIO_F_ACCESS_PLATFORM not negotiated\n");
+		return -ENODEV;
+	}
+
+	ret = dcp_subsystem_dev_init(drv);
+	if (ret)
+		return ret;
+
+	ret = dcp_virtio_find_vqs(vdev, vqs);
+	if (ret) {
+		dev_err(&vdev->dev, "virtqueue allocation failed: %d\n", ret);
+		goto err_fn_dev;
+	}
+
+	drv->vqs_allocated = true;
+	ret = dcp_hfi_init(drv, vdev, vqs[DCP_VQ_CMD], vqs[DCP_VQ_RESP],
+			   vdev->dev.parent);
+	if (ret) {
+		dev_err(&vdev->dev, "HFI init failed: %d\n", ret);
+		goto err_del_vqs;
+	}
+
+	/*
+	 * Keep the device unready until HFI state and virtqueues are initialized.
+	 * KMS registration below depends on synchronous firmware initialization.
+	 */
+	virtio_device_ready(vdev);
+	virtqueue_kick(drv->hfi->resp_vq);
+
+	ret = dcp_hfi_send_device_init(drv->hfi);
+	if (ret) {
+		dev_err(&vdev->dev, "HFI DEVICE_INIT failed: %d\n", ret);
+		goto err_hfi_deinit;
+	}
+
+	ret = dcp_hfi_get_capabilities(drv->hfi, &drv->caps);
+	if (ret) {
+		dev_err(&vdev->dev, "HFI GET_CAPS failed: %d\n", ret);
+		goto err_hfi_deinit;
+	}
+
+	dev_dbg(&vdev->dev,
+		"DCP caps: %u displays, max %ux%u, %u planes\n",
+		drv->caps.num_displays, drv->caps.max_width, drv->caps.max_height,
+		drv->caps.max_planes);
+
+	dcp_kms = devm_kzalloc(&drv->dcp_subsystem_dev->dev, sizeof(*dcp_kms), GFP_KERNEL);
+	if (!dcp_kms) {
+		ret = -ENOMEM;
+		goto err_hfi_deinit;
+	}
+
+	dcp_kms->drv       = drv;
+	dcp_kms->pm_dev    = &drv->dcp_subsystem_dev->dev;
+	dcp_kms->hfi       = drv->hfi;
+	dcp_kms->caps      = &drv->caps;
+	dcp_kms->dpus_np   = drv->dcp_subsystem_node;
+	dcp_kms->iommu_dev = &drv->dcp_subsystem_dev->dev;
+	drv->kms        = dcp_kms;
+
+	ret = msm_kms_init(&dcp_kms->base, &dcp_dpu_kms_funcs);
+	if (ret) {
+		dev_err(&vdev->dev, "msm_kms_init failed: %d\n", ret);
+		goto err_hfi_deinit;
+	}
+
+	priv = msm_drm_alloc_priv(&drv->dcp_subsystem_dev->dev);
+	if (!priv) {
+		ret = -ENOMEM;
+		goto err_hfi_deinit;
+	}
+
+	priv->kms      = &dcp_kms->base;
+	priv->kms_init = dcp_kms_init;
+	dcp_kms->rpm_enabled = true;
+
+	/* Component binding now sees initialized HFI, capabilities, and IOMMU state. */
+	ret = dcp_component_register(drv);
+	if (ret) {
+		dev_err_probe(&vdev->dev, ret, "component register failed\n");
+		goto err_hfi_deinit;
+	}
+
+	dcp_panic_notifier_register(drv);
+
+	dev_dbg(&vdev->dev, "DCP VirtIO probe complete\n");
+	return 0;
+
+err_hfi_deinit:
+	dcp_virtio_hfi_cleanup(drv);
+	goto err_fn_dev;
+err_del_vqs:
+	virtio_reset_device(vdev);
+	dcp_virtio_del_vqs(vdev);
+	drv->vqs_allocated = false;
+err_fn_dev:
+	dcp_subsystem_dev_deinit(drv);
+	return ret;
+}
+
+static void dcp_virtio_hfi_cleanup(struct dcp_drv *drv)
+{
+	struct virtio_device *vdev = drv->vdev;
+
+	if (!drv->hfi)
+		return;
+
+	dcp_hfi_stop(drv->hfi);
+	virtio_reset_device(vdev);
+	virtio_synchronize_cbs(vdev);
+	if (drv->vqs_allocated) {
+		dcp_hfi_quiesce_queues(drv->hfi);
+		dcp_virtio_del_vqs(vdev);
+		drv->vqs_allocated = false;
+	}
+	drv->hfi->cmd_vq = NULL;
+	drv->hfi->resp_vq = NULL;
+	dcp_hfi_deinit(drv->hfi);
+}
+
+#ifdef CONFIG_PM_SLEEP
+static int dcp_virtio_freeze(struct virtio_device *vdev)
+{
+	struct dcp_drv *drv = vdev->priv;
+
+	dcp_hfi_stop(drv->hfi);
+	virtio_reset_device(vdev);
+	virtio_synchronize_cbs(vdev);
+	if (drv->vqs_allocated) {
+		dcp_hfi_quiesce_queues(drv->hfi);
+		dcp_virtio_del_vqs(vdev);
+		drv->vqs_allocated = false;
+	}
+	drv->hfi->cmd_vq = NULL;
+	drv->hfi->resp_vq = NULL;
+
+	return 0;
+}
+
+static int dcp_virtio_restore(struct virtio_device *vdev)
+{
+	struct dcp_drv *drv = vdev->priv;
+	struct virtqueue *vqs[DCP_NUM_VQS];
+	int ret;
+
+	ret = dcp_virtio_find_vqs(vdev, vqs);
+	if (ret)
+		return ret;
+	drv->vqs_allocated = true;
+
+	ret = dcp_hfi_restore_queues(drv->hfi, vqs[DCP_VQ_CMD],
+				     vqs[DCP_VQ_RESP]);
+	if (ret) {
+		virtio_reset_device(vdev);
+		virtio_synchronize_cbs(vdev);
+		dcp_hfi_quiesce_queues(drv->hfi);
+		drv->vqs_allocated = false;
+		dcp_virtio_del_vqs(vdev);
+		drv->hfi->cmd_vq = NULL;
+		drv->hfi->resp_vq = NULL;
+		return ret;
+	}
+
+	virtio_device_ready(vdev);
+	virtqueue_kick(vqs[DCP_VQ_RESP]);
+
+	return 0;
+}
+#endif
+
+/* Remove DRM users before tearing down HFI and the VirtIO queues. */
+static void dcp_virtio_remove(struct virtio_device *vdev)
+{
+	struct dcp_drv *drv = vdev->priv;
+
+	dev_dbg(&vdev->dev, "DCP VirtIO remove\n");
+
+	dcp_component_unregister(drv);
+	dcp_panic_notifier_unregister(drv);
+
+	dcp_virtio_hfi_cleanup(drv);
+
+	dcp_subsystem_dev_deinit(drv);
+}
+
+/* KMS shutdown must complete while the firmware transport is available. */
+static void dcp_virtio_shutdown(struct virtio_device *vdev)
+{
+	struct dcp_drv *drv = vdev->priv;
+
+	pm_runtime_get_sync(&drv->dcp_subsystem_dev->dev);
+	msm_kms_shutdown(drv->dcp_subsystem_dev);
+	pm_runtime_put_noidle(&drv->dcp_subsystem_dev->dev);
+}
+
+static const struct virtio_device_id dcp_virtio_id_table[] = {
+	{ VIRTIO_ID_VENDOR, PCI_VENDOR_ID_QCOM },
+	{ 0 },
+};
+MODULE_DEVICE_TABLE(virtio, dcp_virtio_id_table);
+
+static const struct dev_pm_ops dcp_virtio_pm_ops = {
+	.prepare = dcp_pm_prepare,
+	.complete = dcp_pm_complete,
+};
+
+static struct virtio_driver dcp_virtio_driver = {
+	.driver = {
+		.name  = "qcom-dcp-hfi",
+		.owner = THIS_MODULE,
+		.pm    = &dcp_virtio_pm_ops,
+	},
+	.id_table           = dcp_virtio_id_table,
+	.feature_table      = dcp_virtio_features,
+	.feature_table_size = ARRAY_SIZE(dcp_virtio_features),
+	.probe              = dcp_virtio_probe,
+	.remove             = dcp_virtio_remove,
+	.shutdown           = dcp_virtio_shutdown,
+#ifdef CONFIG_PM_SLEEP
+	.freeze             = dcp_virtio_freeze,
+	.restore            = dcp_virtio_restore,
+#endif
+};
+
+int dcp_virtio_register(void)
+{
+	return register_virtio_driver(&dcp_virtio_driver);
+}
+
+void dcp_virtio_unregister(void)
+{
+	unregister_virtio_driver(&dcp_virtio_driver);
+}
diff --git a/drivers/gpu/drm/msm/dcp/dcp_virtio.h b/drivers/gpu/drm/msm/dcp/dcp_virtio.h
new file mode 100644
index 000000000000..c9cda98d4496
--- /dev/null
+++ b/drivers/gpu/drm/msm/dcp/dcp_virtio.h
@@ -0,0 +1,12 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __DCP_VIRTIO_H__
+#define __DCP_VIRTIO_H__
+
+int dcp_virtio_register(void);
+void dcp_virtio_unregister(void);
+
+#endif /* __DCP_VIRTIO_H__ */
diff --git a/drivers/gpu/drm/msm/msm_drv.h b/drivers/gpu/drm/msm/msm_drv.h
index eb41b3d97bf2..94e38632ea24 100644
--- a/drivers/gpu/drm/msm/msm_drv.h
+++ b/drivers/gpu/drm/msm/msm_drv.h
@@ -420,6 +420,14 @@ static inline void msm_dpu_register(void) {}
 static inline void msm_dpu_unregister(void) {}
 #endif
 
+#ifdef CONFIG_DRM_MSM_DCP
+void msm_dcp_register(void);
+void msm_dcp_unregister(void);
+#else
+static inline void msm_dcp_register(void) {}
+static inline void msm_dcp_unregister(void) {}
+#endif
+
 #ifdef CONFIG_DRM_MSM_MDSS
 void msm_mdss_register(void);
 void msm_mdss_unregister(void);

-- 
2.43.0

