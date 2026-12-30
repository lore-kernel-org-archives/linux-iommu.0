Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611306;
	b=UelcvEEH12+j+LLfg3bTzPQfulVKeZ7h/XKONDyS0DC0idYd14/+B+OQF9C2cGyd3Nsp
	 JW54oXpnHhJ+koUkvHp9oDBJlhze95ZQWiMBKewRRsjyvYtGrgBKCmukfkSFShQPUzimV
	 ak+vVzwzH2c+xrt+iwlRxw9+pcfLfGvMk1CRrtCn30peH98UEXpF3+fiDOzeetNEjhhx8
	 zhGWXh1ERVd9HriU0dWpc5KqReXPGH7oIGHY/vIcqfU0wviBEjyLo5Zlia4rjCrip/uRW
	 HnRVWwWAKUAn4gsQRAVM5Y7G8kez3fmLoHrdQm1e/D1Aop6ljOI8dy0gqbHRbfIm4kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611306;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3zgsSBF/R0wBumiGSjnsAqXGx1g4gDOszvZGZr9asgA=;
	b=WmzHVPUKbHrBFdsxYgc82A8XZ7VKbh2MaOfZQ6v/cbEAAdAsxe0Z12ux1IXGKJoHHL9f
	 brsdP/1E/I7eA9tatlTd6yV89XD+aAqXyLd1VKUWY8FRVRQAZsEmiWWJu7/13FekALZUQ
	 1KJbEgyaViH6Z11c/mX4wyRkN75ph4eKfXdabd+IS0y6N4R+SNnLH8mMQtaE0JtzDLdD7
	 2PplqT0fbyvFrFhmDCuG07ttDcyy8zfJKd8aMdFYaynwCv0TkujpBe9HsqEALCXo6Q+SZ
	 ygifgIsPQhGXRmzB16mPMiFc05uSmy5KmfmuYA2ahSZLwub0efOnkLd8fmGVed8hFLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hsmgyl2H;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NCZAAHoG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B39E606A684
	for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 06:15:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B39E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hsmgyl2H;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NCZAAHoG
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU4rSrA736602
	for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 06:15:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3zgsSBF/R0wBumiGSjnsAqXGx1g4gDOszvZGZr9asgA=; b=Hsmgyl2H9ULxPuFh
	+hmELL6HWu9mKcnOCCMXN3RtDgkxBhYm/nzHc2gbaikP0xzKHhp9GZ9JrV1MHfA6
	wjjRLOQu4Zblj2fN4x0si2j+lyujFhp5s7vymoF6Y/r13QiKoq2c0S3L3TpHX8zr
	eDjgwyhW0m2A0/MUkxn+GHOtyNvIRbUOqZ4ocbZ+b8LzrFTH+zgDFTJnsN+5HsQi
	enU/wcCp5TgC40+jLjwzkEjPvj1Hn2sq4sLxOmGZUA5xcFxD3D1DGZUtq6nFslKs
	dRIduluHqvGnlCuqWkhN8aimdVfehEETldl1VhaXeZsz+TjyCg26HqVNNjJKCban
	ukpDlg==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvuayr7qr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 06:15:04 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce4300c33eeso3380953a12.1
        for <iommu@lists.linux.dev>; Tue, 29 Dec 2026 22:15:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798611304; x=1799216104; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3zgsSBF/R0wBumiGSjnsAqXGx1g4gDOszvZGZr9asgA=;
        b=NCZAAHoGJ5R9tq7u+8nD/F4r35UkMjBjsibF2WazSb2QOAtYu3P9KSfPuroJBV5xUs
         gew1Twv2WahVGUz0aonGYdhvUGOztjNupc3g8TZs+2peVMogP6I4Yv3IXRTVpXEoi6rj
         lWyaa1ahO8uC4y8/H3Wnx0xthO+R7uy0SIPEtYbrwU8MCaUbjMX1L+fSlV6+hp/DWdju
         NqfSh9CLOyS/SF1Sz/eDXgASVlqCVdWO3fqPrH9zWgy7BuRcvhaizytUqnnhKx+Rbr6M
         THM9DTAlITn9pwN8IyXL+wzm84ZQQ0b3LCl+8kOOtdFeoVfizGfhkO7/WAfeT5dWRUIe
         bQtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611304; x=1799216104;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3zgsSBF/R0wBumiGSjnsAqXGx1g4gDOszvZGZr9asgA=;
        b=fxcfFOYbtpQouoslnDbmkg7ZKBCLhzUOfTR/gmuTD+wsCSs+3bn5b4ElvkodvtiI0l
         qcfbQ6cugauh11loQ6XGT5KFW4w22n5Pvm8PcwogRbjF5a7vynZMYuKVMzQ+koEBKHtv
         UIMtj6fTEnNx92ugNeomTW/Ug1VIILW0I8pTxB1Xy4LpjzeM6RbikvvMzsbcdu38nmPS
         EDB1RbqCxo27ydLo4qTBnrrKUvgnUETmMiYsZlUD1galG4wAXDzBAoS2dyRgava5/Q5F
         iL2Cc4cta9Rzc+cCysBNcNE8ElqYrPJEBGI2VCDlMC1jdtMilPHhHZTWH+dboS/sd5c0
         IqeQ==
X-Forwarded-Encrypted: i=1; AL+hErEM9vJJ/YnhpZPksLMKtsx3p2ThHdZIgpVmmQMC+mbvqfMkZR44ZHCznZJdis/x40zidlOwaw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGHcKNeB1/jSkRZsmgWx52/r2ia/2SrWDIosblPf0mgY7+u2t1c
	+nL8lzreTcAOACZf6p/eJxnzgiOeC9uVSqzD4FHH6hrGkCHsUoSobFjDSgBweUNxCP+6D4bmnrT
	uidwTf0nih/q3zHG+xzIDqFFZLavzBbjkdaSfAIWt9PUAsXgZRMXkWqB1aA==
X-Gm-Gg: AZFdTZd/cinBwCplNEHyOQFiCXTuIgT7ZJUM3DVNwMuf0HQUQBQDmjqKs9L6wNsTigc
	fHd7ZddfoVJmregsRDT7XTq6SQHYejXge46zvEg5guDWlRLfs4YjCqPsd3HgWtxw+1gwHqIHM+D
	QEl99v5tM7eXy7pcKm1dda/7E/YaEw9xzyKdJ6WNJaMInCaZ3bcVEGzSouSALc2u9TAovs+6kyf
	K5ilX133gzv7IXnRuYZsbAtD8AxVk/6yOThMp/nIK+fqa+WZXYVvGpg6mgN8yTSq8bZAsNzWc6l
	ftQOX2DUkJzzwKCVA7REFYHo3wzniYWa6MBx1fub3dg4kVDke4cU3BX8ZAkvlCd4J0CT045AeSN
	IfCBGPgxIAJrDU5srR5G9zluTK0sZmCZCH1PlAYbPPZNF4/tWllIpEJ1ffQD5JtRtInMyF6+hze
	BuzWh/NIUaniU7d/CwVis=
X-Received: by 2002:a17:90b:3b52:b0:3b9:ba67:f476 with SMTP id 98e67ed59e1d1-3bbbb7d39ecmr18336963a91.37.1798611303631;
        Tue, 29 Dec 2026 22:15:03 -0800 (PST)
X-Received: by 2002:a17:90b:3b52:b0:3b9:ba67:f476 with SMTP id 98e67ed59e1d1-3bbbb7d39ecmr18336915a91.37.1798611302973;
        Tue, 29 Dec 2026 22:15:02 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.14.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:15:02 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:46 +0530
Subject: [PATCH v5 12/25] drm/msm/dcp: Add DCP CRTCs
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
Message-Id: <20261230-jshekhar-dcp-v4-v5-12-a036104d5bbf@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=30486;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=EltGAZy7T8psImsBW2XeA4xoxsRs6tQ1dUKmdX9OxKI=;
 b=VAKnMXzGBjAob1ooprr/mitmZi94JlXh4z0XGfHnE4jJPdwPTj6LiZTqNKxWZBSGIT9xUlKHu
 ka6jc58BzD0BnR1amj3gZ4o4+/BjeX6ctMZ3stSXaD8cAElYdeVsNd3
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX7uUSg7fG/JuU
 zCxJbSiPHV5f8IhFCv2gHl2UKA6UyFS5eV+vqp7fEquxAFCxO3+FrAx3pDXvHvGj16SgD47nPwL
 tXuZlGaLxFaovkQLRDF179kFW4bSfa8=
X-Authority-Analysis: v=2.4 cv=cMx1IVeN c=1 sm=1 tr=0 ts=6b34a168 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=n3vQpY6bVAMRFVnukZEA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-GUID: 0owb091IK3niCBN3Ri00IxYinaBLusDb
X-Proofpoint-ORIG-GUID: 0owb091IK3niCBN3Ri00IxYinaBLusDb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX9QI7VqyWSgK3
 1qCKthDhuN7eh5i/KkI5VYcLGXQKgUA2r+fIvGxBOEQDsOerngado6plFtbBkv2omoLwLvDZQDE
 t+0mCkOGD0qGMP5v8iuoR4l8UFFog9cYGDM+f8Iktzk5RDnGDsBlFkHyA2r1iQfsyMgwbKIIxfo
 QfPW+jIhoXcTGkFhPq0oO/WJ0en28km7FyAYp0ZJEkz1n9Pm6QRurjNhT5kK6Yk2u307KC5AeTp
 +h7WAV97GaGOeRrjM0Qajuz2aQT5uexTZOK6khsDTY9ny0ro9nmIdwLJAVMbHUtZexo+I1OoID7
 F6XAeasE10OjhK9USlC+71CpeVkXa+Pl/Ocq1iyZ08tK7uxRQxu8973I/7BF1NXmcOE6+Pi4uH3
 zkUmukmaeCLwOxEPfs18r9R/TyY8NhqNvKziviW+6PLNhtTQQBKbhzImq3CFx6c1cjgIDoNFOo0
 IUWCr8J7+SJ7X78wTXw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300024

Create DRM CRTC objects to expose firmware-owned displays through the
MSM DRM driver. Track display topology and firmware sessions so atomic
modesetting and frame completion can be handled per display.

Implement CRTC objects, display lookup, session state, and vblank handling.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/Makefile          |   2 +
 drivers/gpu/drm/msm/dcp/dcp_crtc.c    | 771 ++++++++++++++++++++++++++++++++++
 drivers/gpu/drm/msm/dcp/dcp_crtc.h    |  87 ++++
 drivers/gpu/drm/msm/dcp/dcp_dpu_kms.c |  21 +
 drivers/gpu/drm/msm/dcp/dcp_dpu_kms.h |  54 +++
 drivers/gpu/drm/msm/dcp/dcp_drv.h     |   3 +
 6 files changed, 938 insertions(+)

diff --git a/drivers/gpu/drm/msm/Makefile b/drivers/gpu/drm/msm/Makefile
index 377b584e06ae..b9eda64f7346 100644
--- a/drivers/gpu/drm/msm/Makefile
+++ b/drivers/gpu/drm/msm/Makefile
@@ -74,6 +74,8 @@ msm-display-$(CONFIG_DRM_MSM_MDP5) += \
 	disp/mdp5/mdp5_smp.o \
 
 msm-display-$(CONFIG_DRM_MSM_DCP) += \
+	dcp/dcp_crtc.o \
+	dcp/dcp_dpu_kms.o \
 	dcp/dcp_hfi_core.o \
 	dcp/dcp_hfi_crtc.o \
 	dcp/dcp_hfi_dsi.o \
diff --git a/drivers/gpu/drm/msm/dcp/dcp_crtc.c b/drivers/gpu/drm/msm/dcp/dcp_crtc.c
new file mode 100644
index 000000000000..05f699ae3bef
--- /dev/null
+++ b/drivers/gpu/drm/msm/dcp/dcp_crtc.c
@@ -0,0 +1,771 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ * DCP CRTC implementation.
+ */
+
+#include <linux/slab.h>
+#include <linux/spinlock.h>
+#include <linux/wait.h>
+
+#include <drm/drm_atomic.h>
+#include <drm/drm_atomic_helper.h>
+#include <drm/drm_blend.h>
+#include <drm/drm_crtc.h>
+#include <drm/drm_framebuffer.h>
+#include <drm/drm_rect.h>
+#include <drm/drm_vblank.h>
+
+#include <drm/drm_managed.h>
+
+#include "msm_drv.h"
+
+#include "dcp_crtc.h"
+#include "dcp_drv.h"
+#include "dcp_hfi.h"
+#include "dcp_dpu_kms.h"
+
+#include "hfi/hfi_defs_display.h"
+#include "hfi/hfi_properties_display.h"
+
+#define DCP_FRAME_DONE_TIMEOUT_MS	500
+
+static struct dcp_dpu_kms *dcp_crtc_get_kms(struct drm_crtc *crtc)
+{
+	struct msm_drm_private *priv = crtc->dev->dev_private;
+
+	return to_dcp_dpu_kms(priv->kms);
+}
+
+static struct drm_crtc_state *
+dcp_crtc_atomic_duplicate_state(struct drm_crtc *crtc)
+{
+	struct dcp_crtc_state *cstate;
+
+	if (WARN_ON(!crtc->state))
+		return NULL;
+
+	cstate = kzalloc_obj(*cstate, GFP_KERNEL);
+	if (!cstate)
+		return NULL;
+
+	__drm_atomic_helper_crtc_duplicate_state(crtc, &cstate->base);
+
+	cstate->topology_mixer_count =
+		to_dcp_crtc_state(crtc->state)->topology_mixer_count;
+	cstate->topology_bits_per_component =
+		to_dcp_crtc_state(crtc->state)->topology_bits_per_component;
+	memcpy(cstate->mixer_roi, to_dcp_crtc_state(crtc->state)->mixer_roi,
+	       sizeof(cstate->mixer_roi));
+	return &cstate->base;
+}
+
+static void dcp_crtc_atomic_destroy_state(struct drm_crtc *crtc,
+					  struct drm_crtc_state *state)
+{
+	struct dcp_crtc_state *cstate = to_dcp_crtc_state(state);
+
+	__drm_atomic_helper_crtc_destroy_state(state);
+	kfree(cstate);
+}
+
+static struct drm_crtc_state *
+dcp_crtc_atomic_create_state(struct drm_crtc *crtc)
+{
+	struct dcp_crtc_state *cstate;
+
+	cstate = kzalloc_obj(*cstate, GFP_KERNEL);
+	if (!cstate)
+		return ERR_PTR(-ENOMEM);
+
+	__drm_atomic_helper_crtc_state_init(&cstate->base, crtc);
+	cstate->topology_mixer_count = 1;
+	cstate->topology_bits_per_component = 8;
+	return &cstate->base;
+}
+
+static enum drm_mode_status
+dcp_crtc_mode_valid(struct drm_crtc *crtc,
+		    const struct drm_display_mode *mode)
+{
+	struct dcp_dpu_kms *kms = dcp_crtc_get_kms(crtc);
+
+	if (mode->hdisplay > kms->caps->max_width)
+		return MODE_BAD_WIDTH;
+
+	if (mode->vtotal <= mode->vdisplay)
+		return MODE_BAD_VVALUE;
+
+	return MODE_OK;
+}
+
+static void dcp_crtc_atomic_begin(struct drm_crtc *crtc,
+				  struct drm_atomic_commit *state)
+{
+	struct dcp_crtc *dcp_crtc = to_dcp_crtc(crtc);
+	struct dcp_crtc_state *cstate = to_dcp_crtc_state(crtc->state);
+	struct dcp_dpu_kms *dcp_kms = dcp_crtc_get_kms(crtc);
+	u32 mixer_count;
+	u32 session_id;
+	u32 i;
+	int ret;
+
+	/*
+	 * MSM commits pass flags=0 to drm_atomic_helper_commit_planes().
+	 * ACTIVE_ONLY would also skip atomic_flush() for inactive CRTCs, where
+	 * this driver still needs to capture pending DRM events.
+	 */
+	if (!crtc->state->active)
+		return;
+	if (!dcp_kms->commit_pm_active) {
+		cstate->hfi_error = -EIO;
+		return;
+	}
+
+	if (!dcp_crtc_get_session(crtc, &session_id)) {
+		cstate->hfi_error = -ENODEV;
+		return;
+	}
+
+	if (cstate->core_clk > 0 || cstate->dram_ib > 0) {
+		ret = dcp_hfi_crtc_set_bw(dcp_kms->hfi, session_id,
+					  cstate->dram_ib,  cstate->dram_ab,
+					  cstate->llcc_ib,  cstate->llcc_ab,
+					  cstate->core_clk);
+		if (ret) {
+			cstate->hfi_error = ret;
+			return;
+		}
+	}
+
+	mixer_count = cstate->topology_mixer_count;
+	if (mixer_count < 1 || mixer_count > DCP_MAX_MIXERS) {
+		cstate->hfi_error = -EINVAL;
+		return;
+	}
+	for (i = 0; i < mixer_count; i++) {
+		struct drm_rect *roi = &cstate->mixer_roi[i];
+
+		if (drm_rect_width(roi) <= 0 || drm_rect_height(roi) <= 0) {
+			drm_err(crtc->dev, "CRTC%u: invalid zero-sized LM%u ROI\n",
+				dcp_crtc->display_id, i);
+			cstate->hfi_error = -EINVAL;
+			return;
+		}
+
+		ret = dcp_hfi_crtc_set_resource(dcp_kms->hfi, session_id,
+						i, drm_rect_width(roi),
+						drm_rect_height(roi));
+		if (ret) {
+			cstate->hfi_error = ret;
+			return;
+		}
+	}
+
+	ret = dcp_hfi_crtc_set_dest_roi(dcp_kms->hfi, session_id, 0, 0,
+					crtc->state->adjusted_mode.hdisplay,
+					crtc->state->adjusted_mode.vdisplay);
+	if (ret) {
+		cstate->hfi_error = ret;
+		return;
+	}
+}
+
+static void dcp_crtc_atomic_flush(struct drm_crtc *crtc,
+				  struct drm_atomic_commit *state)
+{
+	struct dcp_crtc *dcp_crtc = to_dcp_crtc(crtc);
+	struct dcp_crtc_state *cstate = to_dcp_crtc_state(crtc->state);
+	struct dcp_dpu_kms *dcp_kms = dcp_crtc_get_kms(crtc);
+	unsigned long flags;
+	u32 session_id, sequence_id;
+	int ret;
+
+	/* Inactive CRTCs may carry an event but must not receive HFI updates. */
+	if (!crtc->state->enable || !crtc->state->active)
+		goto flush_done;
+	drm_dbg_driver(crtc->dev, "DCP_FLUSH CRTC%u mask=0x%x err=%d\n",
+		       dcp_crtc->display_id, crtc->state->plane_mask,
+		       cstate->hfi_error);
+
+	if (!dcp_crtc_get_session(crtc, &session_id)) {
+		drm_dbg_driver(crtc->dev,
+			       "CRTC%u: atomic flush without HFI session\n",
+			       dcp_crtc->display_id);
+		goto flush_done;
+	}
+
+	if (cstate->hfi_error)
+		goto flush_done;
+
+	spin_lock_irqsave(&dcp_crtc->spin_lock, flags);
+	sequence_id = ++dcp_crtc->commit_seq_id;
+	spin_unlock_irqrestore(&dcp_crtc->spin_lock, flags);
+
+	ret = dcp_hfi_crtc_set_scan_sequence_id(dcp_kms->hfi, session_id,
+						sequence_id);
+	if (ret)
+		goto flush_error;
+
+	goto flush_done;
+
+flush_error:
+	cstate->hfi_error = ret;
+
+flush_done:
+	spin_lock_irqsave(&crtc->dev->event_lock, flags);
+	dcp_crtc->event = crtc->state->event;
+	crtc->state->event = NULL;
+	spin_unlock_irqrestore(&crtc->dev->event_lock, flags);
+}
+
+void dcp_crtc_set_session(struct drm_crtc *crtc, u32 session_id)
+{
+	struct dcp_crtc *dcp_crtc;
+	unsigned long flags;
+
+	dcp_crtc = to_dcp_crtc(crtc);
+	spin_lock_irqsave(&dcp_crtc->spin_lock, flags);
+	dcp_crtc->session_id = session_id;
+	dcp_crtc->session_valid = true;
+	spin_unlock_irqrestore(&dcp_crtc->spin_lock, flags);
+}
+
+void dcp_crtc_clear_session(struct drm_crtc *crtc)
+{
+	struct dcp_crtc *dcp_crtc;
+	unsigned long flags;
+
+	dcp_crtc = to_dcp_crtc(crtc);
+	spin_lock_irqsave(&dcp_crtc->spin_lock, flags);
+	dcp_crtc->session_valid = false;
+	dcp_crtc->session_id = 0;
+	spin_unlock_irqrestore(&dcp_crtc->spin_lock, flags);
+}
+
+bool dcp_crtc_get_session(struct drm_crtc *crtc, u32 *session_id)
+{
+	struct dcp_crtc *dcp_crtc;
+	unsigned long flags;
+	bool valid;
+
+	dcp_crtc = to_dcp_crtc(crtc);
+	spin_lock_irqsave(&dcp_crtc->spin_lock, flags);
+	valid = dcp_crtc->session_valid;
+	if (valid)
+		*session_id = dcp_crtc->session_id;
+	spin_unlock_irqrestore(&dcp_crtc->spin_lock, flags);
+
+	return valid;
+}
+
+void dcp_crtc_set_topology_state(struct drm_crtc_state *state,
+				 u32 mixer_count,
+				 u32 bits_per_component)
+{
+	struct dcp_crtc_state *cstate = to_dcp_crtc_state(state);
+
+	cstate->topology_mixer_count = mixer_count;
+	cstate->topology_bits_per_component = bits_per_component;
+}
+
+void dcp_crtc_commit_kickoff(struct drm_crtc *crtc)
+{
+	struct dcp_crtc *dcp_crtc = to_dcp_crtc(crtc);
+	struct dcp_dpu_kms *dcp_kms = dcp_crtc_get_kms(crtc);
+	struct dcp_crtc_state *cstate = to_dcp_crtc_state(crtc->state);
+	unsigned long flags;
+	u32 session_id, sequence_id, pending_seq_id;
+	bool already_pending, wake = false;
+	int ret;
+
+	if (cstate->hfi_error) {
+		drm_err(crtc->dev,
+			"DCP_TRIGGER CRTC%u suppressed after HFI error %d\n",
+			dcp_crtc->display_id, cstate->hfi_error);
+		return;
+	}
+
+	if (!dcp_crtc_get_session(crtc, &session_id)) {
+		drm_warn(crtc->dev,
+			 "CRTC%u: no active session, skipping FRAME_TRIGGER\n",
+			 dcp_crtc->display_id);
+		return;
+	}
+
+	spin_lock_irqsave(&dcp_crtc->spin_lock, flags);
+	sequence_id = dcp_crtc->commit_seq_id;
+	already_pending = atomic_read(&dcp_crtc->pending_kickoff_cnt) != 0;
+	if (!already_pending) {
+		dcp_crtc->pending_seq_id = sequence_id;
+		atomic_set(&dcp_crtc->pending_kickoff_cnt, 1);
+	}
+	pending_seq_id = dcp_crtc->pending_seq_id;
+	spin_unlock_irqrestore(&dcp_crtc->spin_lock, flags);
+
+	if (already_pending) {
+		drm_err(crtc->dev,
+			"CRTC%u: frame scan-start already pending (dropped commit_seq_id=%u, in-flight pending_seq_id=%u)\n",
+			dcp_crtc->display_id, sequence_id, pending_seq_id);
+		cstate->hfi_error = -EBUSY;
+		return;
+	}
+
+	ret = dcp_hfi_display_commit(dcp_kms->hfi, session_id);
+	if (ret) {
+		drm_err(crtc->dev,
+			"HFI commit failed for CRTC%u (session=%u): %d\n",
+			dcp_crtc->display_id, session_id, ret);
+		spin_lock_irqsave(&dcp_crtc->spin_lock, flags);
+		if (dcp_crtc->pending_seq_id == sequence_id &&
+		    atomic_read(&dcp_crtc->pending_kickoff_cnt) == 1) {
+			atomic_set(&dcp_crtc->pending_kickoff_cnt, 0);
+			wake = true;
+		}
+		spin_unlock_irqrestore(&dcp_crtc->spin_lock, flags);
+		if (wake)
+			wake_up(&dcp_crtc->frame_done_wq);
+	}
+}
+
+void dcp_crtc_wait_for_commit_done(struct drm_crtc *crtc)
+{
+	struct dcp_crtc *dcp_crtc = to_dcp_crtc(crtc);
+	unsigned long timeout = msecs_to_jiffies(DCP_FRAME_DONE_TIMEOUT_MS);
+	unsigned long flags;
+	u32 pending_seq_id, commit_seq_id;
+	bool pending;
+
+	if (!atomic_read(&dcp_crtc->pending_kickoff_cnt))
+		return;
+
+	if (!wait_event_timeout(dcp_crtc->frame_done_wq,
+				atomic_read(&dcp_crtc->pending_kickoff_cnt) == 0,
+				timeout)) {
+		spin_lock_irqsave(&dcp_crtc->spin_lock, flags);
+		pending = atomic_read(&dcp_crtc->pending_kickoff_cnt) != 0;
+		pending_seq_id = dcp_crtc->pending_seq_id;
+		commit_seq_id = dcp_crtc->commit_seq_id;
+		if (pending)
+			atomic_set(&dcp_crtc->pending_kickoff_cnt, 0);
+		spin_unlock_irqrestore(&dcp_crtc->spin_lock, flags);
+
+		if (pending)
+			drm_err(crtc->dev,
+				"frame scan-start timeout for CRTC%u pending_seq_id=%u commit_seq_id=%u\n",
+				dcp_crtc->display_id, pending_seq_id, commit_seq_id);
+	}
+}
+
+void dcp_crtc_complete_commit(struct drm_crtc *crtc)
+{
+	struct dcp_crtc *dcp_crtc = to_dcp_crtc(crtc);
+	struct dcp_crtc_state *cstate = to_dcp_crtc_state(crtc->state);
+	unsigned long flags;
+	u32 commit_seq_id, pending_seq_id;
+
+	spin_lock_irqsave(&dcp_crtc->spin_lock, flags);
+	commit_seq_id = dcp_crtc->commit_seq_id;
+	pending_seq_id = dcp_crtc->pending_seq_id;
+	spin_unlock_irqrestore(&dcp_crtc->spin_lock, flags);
+
+	spin_lock_irqsave(&crtc->dev->event_lock, flags);
+	if (dcp_crtc->event) {
+		drm_dbg_driver(crtc->dev,
+			       "DCP_TS CRTC%u: page-flip event send time=%lld vblank_count=%llu commit_seq_id=%u pending_seq_id=%u hfi_error=%d%s\n",
+			       dcp_crtc->display_id, ktime_to_ns(ktime_get()),
+			       drm_crtc_vblank_count(crtc),
+			       commit_seq_id, pending_seq_id,
+			       cstate->hfi_error,
+			       commit_seq_id != pending_seq_id ?
+			       " MISMATCH-UNCONFIRMED-FRAME" : "");
+		drm_crtc_send_vblank_event(crtc, dcp_crtc->event);
+		dcp_crtc->event = NULL;
+	}
+	spin_unlock_irqrestore(&crtc->dev->event_lock, flags);
+}
+
+static void dcp_crtc_clear_vblank_timestamp(struct dcp_crtc *dcp_crtc)
+{
+	unsigned long flags;
+
+	spin_lock_irqsave(&dcp_crtc->spin_lock, flags);
+	dcp_crtc->hw_vblank_timestamp_ns = 0;
+	spin_unlock_irqrestore(&dcp_crtc->spin_lock, flags);
+}
+
+int dcp_crtc_vblank(struct drm_crtc *crtc, bool enable)
+{
+	struct dcp_dpu_kms *dcp_kms = dcp_crtc_get_kms(crtc);
+	u32 session_id;
+	int ret;
+
+	if (!enable)
+		dcp_crtc_clear_vblank_timestamp(to_dcp_crtc(crtc));
+
+	/* A published session implies KMS/HFI setup has completed. */
+	if (!dcp_crtc_get_session(crtc, &session_id))
+		return -ENODEV;
+
+	if (enable)
+		ret = dcp_hfi_display_event_register_async(dcp_kms->hfi,
+							   session_id, HFI_EVENT_VSYNC);
+	else
+		ret = dcp_hfi_display_event_deregister_async(dcp_kms->hfi,
+							     session_id, HFI_EVENT_VSYNC);
+	if (ret)
+		return ret;
+
+	return 0;
+}
+
+static void dcp_crtc_vblank_callback(struct drm_crtc *crtc, u64 timestamp_ns)
+{
+	struct dcp_crtc *dcp_crtc = to_dcp_crtc(crtc);
+	unsigned long flags;
+
+	/* Serialize the timestamp with disable and recheck after taking the lock. */
+	spin_lock_irqsave(&dcp_crtc->spin_lock, flags);
+	if (!READ_ONCE(drm_crtc_vblank_crtc(crtc)->enabled)) {
+		spin_unlock_irqrestore(&dcp_crtc->spin_lock, flags);
+		return;
+	}
+	dcp_crtc->hw_vblank_timestamp_ns = timestamp_ns;
+	spin_unlock_irqrestore(&dcp_crtc->spin_lock, flags);
+
+	if (ktime_compare(dcp_crtc->vblank_cb_time, ktime_set(0, 0)) == 0)
+		dcp_crtc->vblank_cb_time = ktime_get();
+	else
+		dcp_crtc->vblank_cb_count++;
+
+	drm_dbg_driver(crtc->dev,
+		       "DCP_TS CRTC%u: HFI VSYNC time=%lld hw_time=%llu vblank_count=%llu (pre-handle)\n",
+		       dcp_crtc->display_id, ktime_to_ns(ktime_get()),
+		       timestamp_ns, drm_crtc_vblank_count(crtc));
+	drm_crtc_handle_vblank(crtc);
+}
+
+static struct drm_crtc *dcp_crtc_find_by_session_id(struct dcp_dpu_kms *dcp_kms,
+						    u32 session_id)
+{
+	struct drm_crtc *crtc;
+	u32 active_session_id;
+	unsigned int i;
+
+	for (i = 0; i < dcp_kms->num_crtcs; i++) {
+		crtc = dcp_kms->crtcs[i].crtc;
+		if (crtc && dcp_crtc_get_session(crtc, &active_session_id) &&
+		    active_session_id == session_id)
+			return crtc;
+	}
+
+	return NULL;
+}
+
+/* Returns KMS with drv->hfi_cb_lock held; callers must unlock it. */
+static struct dcp_dpu_kms *dcp_crtc_hfi_kms_lock(struct dcp_drv *drv)
+{
+	if (!drv)
+		return NULL;
+
+	down_read(&drv->hfi_cb_lock);
+	if (!drv->hfi_cb_enabled || !drv->kms) {
+		up_read(&drv->hfi_cb_lock);
+		return NULL;
+	}
+
+	return drv->kms;
+}
+
+void dcp_crtc_hfi_vblank_cb(struct dcp_drv *drv, u32 session_id, u64 timestamp_ns)
+{
+	struct dcp_dpu_kms *dcp_kms = dcp_crtc_hfi_kms_lock(drv);
+	struct drm_crtc *crtc;
+
+	if (!dcp_kms)
+		return;
+
+	crtc = dcp_crtc_find_by_session_id(dcp_kms, session_id);
+	if (!crtc) {
+		drm_err_ratelimited(dcp_kms->dev,
+				    "unknown CRTC for HFI VSYNC session %u\n",
+				    session_id);
+		goto out;
+	}
+
+	dcp_crtc_vblank_callback(crtc, timestamp_ns);
+out:
+	up_read(&drv->hfi_cb_lock);
+}
+
+void dcp_crtc_hfi_frame_scan_start_cb(struct dcp_drv *drv, u32 session_id,
+				      u32 sequence_id, u64 timestamp_ns)
+{
+	struct dcp_dpu_kms *dcp_kms = dcp_crtc_hfi_kms_lock(drv);
+	struct dcp_crtc *dcp_crtc;
+	struct drm_crtc *crtc;
+	unsigned long flags;
+	u32 expected_seq_id;
+	bool stale, wake = false;
+
+	if (!dcp_kms)
+		return;
+
+	crtc = dcp_crtc_find_by_session_id(dcp_kms, session_id);
+	if (!crtc) {
+		drm_err_ratelimited(dcp_kms->dev,
+				    "unknown CRTC for HFI frame-scan-start session %u seq=%u\n",
+				    session_id, sequence_id);
+		goto out;
+	}
+
+	dcp_crtc = to_dcp_crtc(crtc);
+	spin_lock_irqsave(&dcp_crtc->spin_lock, flags);
+	expected_seq_id = dcp_crtc->pending_seq_id;
+	stale = sequence_id != expected_seq_id;
+	if (!stale && atomic_read(&dcp_crtc->pending_kickoff_cnt) == 1) {
+		atomic_set(&dcp_crtc->pending_kickoff_cnt, 0);
+		wake = true;
+	}
+	spin_unlock_irqrestore(&dcp_crtc->spin_lock, flags);
+
+	if (stale) {
+		drm_warn(crtc->dev,
+			 "CRTC%u: ignoring stale FRAME_SCAN_START seq=%u expected=%u\n",
+			 dcp_crtc->display_id, sequence_id, expected_seq_id);
+		goto out;
+	}
+	drm_dbg_driver(crtc->dev,
+		       "DCP_TS CRTC%u: FRAME_SCAN_START seq=%u time=%lld hw_time=%llu vblank_count=%llu\n",
+		       dcp_crtc->display_id, sequence_id,
+		       ktime_to_ns(ktime_get()), timestamp_ns,
+		       drm_crtc_vblank_count(crtc));
+	/* Scan start retires the buffers from the previous frame. */
+	if (wake)
+		wake_up(&dcp_crtc->frame_done_wq);
+out:
+	up_read(&drv->hfi_cb_lock);
+}
+
+void dcp_crtc_hfi_frame_scan_complete_cb(struct dcp_drv *drv, u32 session_id,
+					 u32 sequence_id, u64 timestamp_ns)
+{
+	struct dcp_dpu_kms *dcp_kms = dcp_crtc_hfi_kms_lock(drv);
+	struct drm_crtc *crtc;
+
+	if (!dcp_kms)
+		return;
+
+	crtc = dcp_crtc_find_by_session_id(dcp_kms, session_id);
+	if (!crtc) {
+		drm_err_ratelimited(dcp_kms->dev,
+				    "unknown CRTC for HFI frame-scan-complete session %u seq=%u\n",
+				    session_id, sequence_id);
+		goto out;
+	}
+
+	/* Scan complete is independent of commit retirement at scan start. */
+	drm_dbg_driver(crtc->dev,
+		       "DCP_TS CRTC%u: FRAME_SCAN_COMPLETE seq=%u time=%lld hw_time=%llu vblank_count=%llu\n",
+		       to_dcp_crtc(crtc)->display_id, sequence_id,
+		       ktime_to_ns(ktime_get()), timestamp_ns,
+		       drm_crtc_vblank_count(crtc));
+out:
+	up_read(&drv->hfi_cb_lock);
+}
+
+static int dcp_crtc_setup_mixer_rois(struct drm_crtc *crtc,
+				     struct drm_crtc_state *crtc_state,
+				     struct dcp_crtc_state *cstate)
+{
+	const struct drm_display_mode *mode = &crtc_state->adjusted_mode;
+	u32 mixer_count = cstate->topology_mixer_count;
+	u32 mixer_width = mode->hdisplay / mixer_count;
+	u32 i;
+
+	if (!mixer_width)
+		return -EINVAL;
+
+	for (i = 0; i < mixer_count; i++) {
+		struct drm_rect *roi = &cstate->mixer_roi[i];
+
+		roi->x1 = (mode->hdisplay * i) / mixer_count;
+		roi->y1 = 0;
+		roi->x2 = (mode->hdisplay * (i + 1)) / mixer_count;
+		roi->y2 = mode->vdisplay;
+		drm_dbg_driver(crtc->dev,
+			       "DCP_CHECK CRTC%u LM%u roi=(%d,%d %dx%d)\n",
+				to_dcp_crtc(crtc)->display_id, i,
+				roi->x1, roi->y1,
+				drm_rect_width(roi), drm_rect_height(roi));
+	}
+
+	return 0;
+}
+
+static int dcp_crtc_atomic_check(struct drm_crtc *crtc,
+				 struct drm_atomic_commit *state)
+{
+	struct dcp_dpu_kms *dcp_kms = dcp_crtc_get_kms(crtc);
+	struct drm_crtc_state *crtc_state =
+		drm_atomic_get_new_crtc_state(state, crtc);
+	struct dcp_crtc_state *cstate = to_dcp_crtc_state(crtc_state);
+	u32 mixer_count;
+	int ret;
+
+	drm_dbg_atomic(crtc->dev, "CRTC%u: atomic_check enable=%d active=%d mode=%s\n",
+		       crtc->base.id, crtc_state->enable, crtc_state->active,
+		       crtc_state->mode.name[0] ? crtc_state->mode.name : "none");
+
+	if (!crtc_state->enable || !crtc_state->active)
+		return 0;
+
+	mixer_count = cstate->topology_mixer_count;
+	if (mixer_count < 1 || mixer_count > DCP_MAX_MIXERS) {
+		drm_dbg_atomic(crtc->dev,
+			       "CRTC%u: invalid mixer count %u (limit 1..%u)\n",
+				crtc->base.id, mixer_count, DCP_MAX_MIXERS);
+		return -EINVAL;
+	}
+
+	ret = dcp_crtc_setup_mixer_rois(crtc, crtc_state, cstate);
+	if (ret)
+		return ret;
+
+	if (crtc_state->adjusted_mode.hdisplay > dcp_kms->caps->max_width) {
+		drm_dbg_atomic(crtc->dev,
+			       "CRTC%u: mode width %d exceeds DCP max width %u\n",
+			       crtc->base.id,
+			       crtc_state->adjusted_mode.hdisplay,
+			       dcp_kms->caps->max_width);
+		return -E2BIG;
+	}
+
+	return 0;
+}
+
+static bool dcp_crtc_get_vblank_timestamp(struct drm_crtc *crtc, int *max_error,
+					  ktime_t *vblank_time, bool in_vblank_irq)
+{
+	struct dcp_crtc *dcp_crtc = to_dcp_crtc(crtc);
+	unsigned long flags;
+	u64 timestamp_ns;
+
+	if (!in_vblank_irq)
+		return false;
+
+	spin_lock_irqsave(&dcp_crtc->spin_lock, flags);
+	timestamp_ns = dcp_crtc->hw_vblank_timestamp_ns;
+	spin_unlock_irqrestore(&dcp_crtc->spin_lock, flags);
+	if (!timestamp_ns)
+		return false;
+
+	*vblank_time = ns_to_ktime(timestamp_ns);
+	return true;
+}
+
+static void dcp_crtc_atomic_enable(struct drm_crtc *crtc,
+				   struct drm_atomic_commit *state)
+{
+	struct dcp_dpu_kms *dcp_kms = dcp_crtc_get_kms(crtc);
+	struct dcp_crtc_state *cstate = to_dcp_crtc_state(crtc->state);
+	u32 session_id;
+	int ret;
+
+	if (dcp_crtc_get_session(crtc, &session_id)) {
+		ret = dcp_hfi_crtc_set_power_mode(dcp_kms->hfi, session_id,
+						  HFI_MODE_DPMS_ON);
+		if (ret) {
+			drm_err(crtc->dev, "CRTC%u: DPMS ON failed: %d\n",
+				to_dcp_crtc(crtc)->display_id, ret);
+			cstate->hfi_error = ret;
+		}
+	} else {
+		cstate->hfi_error = -ENODEV;
+	}
+
+	/* Always balance vblank_off's modeset reference, even without a session. */
+	drm_crtc_vblank_on(crtc);
+}
+
+static void dcp_crtc_atomic_disable(struct drm_crtc *crtc,
+				    struct drm_atomic_commit *state)
+{
+	struct dcp_dpu_kms *dcp_kms = dcp_crtc_get_kms(crtc);
+	struct dcp_crtc_state *cstate = to_dcp_crtc_state(crtc->state);
+	u32 session_id;
+	int ret;
+
+	if (dcp_crtc_get_session(crtc, &session_id)) {
+		ret = dcp_hfi_crtc_set_bw(dcp_kms->hfi, session_id, 0, 0, 0, 0, 0);
+		if (ret) {
+			drm_err(crtc->dev,
+				"CRTC%u: clearing bandwidth vote failed: %d\n",
+				to_dcp_crtc(crtc)->display_id, ret);
+			cstate->hfi_error = ret;
+		}
+
+		ret = dcp_hfi_crtc_set_power_mode(dcp_kms->hfi, session_id,
+						  HFI_MODE_DPMS_OFF);
+		if (ret) {
+			drm_err(crtc->dev, "CRTC%u: DPMS OFF failed: %d\n",
+				to_dcp_crtc(crtc)->display_id, ret);
+			cstate->hfi_error = ret;
+		}
+	}
+
+	drm_crtc_vblank_off(crtc);
+}
+
+static const struct drm_crtc_funcs dcp_crtc_funcs = {
+	.set_config             = drm_atomic_helper_set_config,
+	.page_flip              = drm_atomic_helper_page_flip,
+	.atomic_create_state    = dcp_crtc_atomic_create_state,
+	.atomic_duplicate_state = dcp_crtc_atomic_duplicate_state,
+	.atomic_destroy_state   = dcp_crtc_atomic_destroy_state,
+	.enable_vblank          = msm_crtc_enable_vblank,
+	.disable_vblank         = msm_crtc_disable_vblank,
+	.get_vblank_timestamp   = dcp_crtc_get_vblank_timestamp,
+};
+
+static const struct drm_crtc_helper_funcs dcp_crtc_helper_funcs = {
+	.atomic_check         = dcp_crtc_atomic_check,
+	.atomic_enable        = dcp_crtc_atomic_enable,
+	.atomic_disable       = dcp_crtc_atomic_disable,
+	.atomic_begin         = dcp_crtc_atomic_begin,
+	.atomic_flush         = dcp_crtc_atomic_flush,
+	.mode_valid           = dcp_crtc_mode_valid,
+};
+
+struct drm_crtc *dcp_crtc_init(struct dcp_dpu_kms *kms,
+			       struct drm_plane *primary_plane,
+			       u32 display_id)
+{
+	struct drm_device *dev = kms->dev;
+	struct dcp_crtc *dcp_crtc;
+	int ret;
+
+	dcp_crtc = drmm_kzalloc(dev, sizeof(*dcp_crtc), GFP_KERNEL);
+	if (!dcp_crtc)
+		return ERR_PTR(-ENOMEM);
+
+	dcp_crtc->display_id = display_id;
+
+	spin_lock_init(&dcp_crtc->spin_lock);
+	init_waitqueue_head(&dcp_crtc->frame_done_wq);
+	atomic_set(&dcp_crtc->pending_kickoff_cnt, 0);
+
+	ret = drmm_crtc_init_with_planes(dev, &dcp_crtc->base,
+					 primary_plane, NULL,
+					 &dcp_crtc_funcs,
+					 NULL);
+	if (ret) {
+		drm_err(dev, "CRTC%u init failed: %d\n", display_id, ret);
+		return ERR_PTR(ret);
+	}
+
+	drm_crtc_helper_add(&dcp_crtc->base, &dcp_crtc_helper_funcs);
+
+	drm_dbg_driver(dev, "CRTC%u initialized\n", display_id);
+	return &dcp_crtc->base;
+}
diff --git a/drivers/gpu/drm/msm/dcp/dcp_crtc.h b/drivers/gpu/drm/msm/dcp/dcp_crtc.h
new file mode 100644
index 000000000000..5866670da1e8
--- /dev/null
+++ b/drivers/gpu/drm/msm/dcp/dcp_crtc.h
@@ -0,0 +1,87 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ *
+ * DCP CRTC implementation.
+ */
+
+#ifndef __DCP_CRTC_H__
+#define __DCP_CRTC_H__
+
+#include <linux/completion.h>
+#include <linux/spinlock.h>
+
+#include <drm/drm_crtc.h>
+#include <drm/drm_rect.h>
+
+struct dcp_dpu_kms;
+struct drm_plane;
+
+#define DCP_MAX_MIXERS 6
+#define DCP_MAX_BLEND_STAGES 12
+
+struct dcp_crtc {
+	struct drm_crtc base;
+	u32 display_id;
+	u32 session_id;
+	/* Set after DISPLAY_ENABLE; cleared after display teardown. ID zero is valid. */
+	bool session_valid;
+
+	struct drm_pending_vblank_event *event;
+	wait_queue_head_t frame_done_wq;
+	atomic_t          pending_kickoff_cnt;
+	/* Protects CRTC-local vblank and commit state. */
+	spinlock_t        spin_lock;
+	u32     vblank_cb_count;
+	ktime_t vblank_cb_time;
+	/* Latest firmware-reported VSYNC timestamp; 0 until the first HFI VSYNC. */
+	u64     hw_vblank_timestamp_ns;
+	bool    enabled;
+	u32 commit_seq_id;
+	u32 pending_seq_id;
+};
+
+struct dcp_crtc_state {
+	struct drm_crtc_state base;
+
+	u32 topology_mixer_count;
+	u32 topology_bits_per_component;
+	struct drm_rect mixer_roi[DCP_MAX_MIXERS];
+
+	int hfi_error;
+	u64 bw_ctl;
+
+	u64 dram_ib;
+	u64 dram_ab;
+	u64 llcc_ib;
+	u64 llcc_ab;
+	u64 core_clk;
+};
+
+#define to_dcp_crtc(x)       container_of(x, struct dcp_crtc, base)
+#define to_dcp_crtc_state(x) container_of(x, struct dcp_crtc_state, base)
+
+struct drm_crtc *dcp_crtc_init(struct dcp_dpu_kms *kms,
+			       struct drm_plane *primary_plane,
+			       u32 display_id);
+
+void dcp_crtc_commit_kickoff(struct drm_crtc *crtc);
+void dcp_crtc_wait_for_commit_done(struct drm_crtc *crtc);
+void dcp_crtc_complete_commit(struct drm_crtc *crtc);
+int dcp_crtc_vblank(struct drm_crtc *crtc, bool enable);
+
+struct dcp_drv;
+void dcp_crtc_hfi_vblank_cb(struct dcp_drv *drv, u32 session_id, u64 timestamp_ns);
+void dcp_crtc_hfi_frame_scan_start_cb(struct dcp_drv *drv, u32 session_id,
+				      u32 sequence_id, u64 timestamp_ns);
+void dcp_crtc_hfi_frame_scan_complete_cb(struct dcp_drv *drv, u32 session_id,
+					 u32 sequence_id, u64 timestamp_ns);
+
+void dcp_crtc_set_session(struct drm_crtc *crtc, u32 session_id);
+void dcp_crtc_clear_session(struct drm_crtc *crtc);
+bool dcp_crtc_get_session(struct drm_crtc *crtc, u32 *session_id);
+void dcp_crtc_set_topology_state(struct drm_crtc_state *state,
+				 u32 mixer_count,
+				 u32 bits_per_component);
+
+#endif /* __DCP_CRTC_H__ */
diff --git a/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.c b/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.c
new file mode 100644
index 000000000000..44b1c2200aee
--- /dev/null
+++ b/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.c
@@ -0,0 +1,21 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ * DCP KMS driver.
+ */
+
+#include <drm/drm_crtc.h>
+
+#include "dcp_dpu_kms.h"
+
+struct drm_crtc *dcp_dpu_kms_get_crtc(struct dcp_dpu_kms *dcp_kms,
+				      u32 display_id)
+{
+	unsigned int i;
+
+	for (i = 0; i < dcp_kms->num_crtcs; i++)
+		if (dcp_kms->crtcs[i].display_id == display_id)
+			return dcp_kms->crtcs[i].crtc;
+
+	return NULL;
+}
diff --git a/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.h b/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.h
new file mode 100644
index 000000000000..82a356f6dedf
--- /dev/null
+++ b/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.h
@@ -0,0 +1,54 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ * DCP KMS state.
+ */
+
+#ifndef __DCP_DPU_KMS_H__
+#define __DCP_DPU_KMS_H__
+
+#include <linux/spinlock.h>
+
+#include "msm_drv.h"
+#include "msm_kms.h"
+
+struct dcp_hfi;
+struct dcp_caps;
+struct dcp_dsi_bridge;
+struct dcp_drv;
+struct drm_crtc;
+
+#define DCP_DPU_AUTOSUSPEND_DELAY_MS	5000
+#define DCP_DPU_MAX_CRTCS	4
+#define DCP_DPU_MAX_PLANES	12
+#define DCP_DPU_MAX_DSI	2
+
+struct dcp_dpu_kms {
+	struct msm_kms		 base;
+	struct drm_device	*dev;
+	struct device		*pm_dev;
+	struct dcp_drv		*drv;
+	struct dcp_hfi		*hfi;
+	struct dcp_caps		*caps;
+	struct device_node	*dpus_np;
+	struct device		*iommu_dev;
+	bool			 commit_pm_active;
+	struct dcp_dsi_bridge	*dsi_bridge[DCP_DPU_MAX_DSI];
+	struct {
+		struct drm_crtc *crtc;
+		u32 display_id;
+	} crtcs[DCP_DPU_MAX_CRTCS];
+	unsigned int num_crtcs;
+};
+
+#define to_dcp_dpu_kms(x) container_of(x, struct dcp_dpu_kms, base)
+struct drm_crtc *dcp_dpu_kms_get_crtc(struct dcp_dpu_kms *dcp_kms,
+				      u32 display_id);
+int dcp_dpu_kms_prepare_crtc_session(struct dcp_dpu_kms *dcp_kms,
+				     struct drm_crtc *crtc);
+
+int dcp_dpu_drm_obj_init(struct dcp_dpu_kms *dcp_kms);
+extern const struct msm_kms_funcs dcp_dpu_kms_funcs;
+int dcp_kms_init(struct drm_device *ddev);
+
+#endif /* __DCP_DPU_KMS_H__ */
diff --git a/drivers/gpu/drm/msm/dcp/dcp_drv.h b/drivers/gpu/drm/msm/dcp/dcp_drv.h
index 44d9b2cd5171..4584f4edbc7e 100644
--- a/drivers/gpu/drm/msm/dcp/dcp_drv.h
+++ b/drivers/gpu/drm/msm/dcp/dcp_drv.h
@@ -9,6 +9,7 @@
 #include <linux/init.h>
 #include <linux/notifier.h>
 #include <linux/platform_device.h>
+#include <linux/rwsem.h>
 
 #include "dcp_hfi.h"
 
@@ -21,6 +22,8 @@ struct dcp_drv {
 	struct device_node	*dcp_subsystem_node;
 	struct dcp_hfi		*hfi;
 	struct dcp_dpu_kms	*kms;
+	struct rw_semaphore	 hfi_cb_lock;
+	bool			 hfi_cb_enabled;
 	struct dcp_caps		 caps;
 	struct notifier_block	 panic_notifier;
 };

-- 
2.43.0

