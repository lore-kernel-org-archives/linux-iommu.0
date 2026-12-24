Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798092007;
	b=qYUPpXzNAM4awSgy8F9O9vt6nv9+Y9BBxt3lpdkGa/Wuj0adv+0eEVZBez74PmxKKh+Y
	 E3deE9gz4i4hvTzOmpvH+Q1KklUOdDYV9FqVBGrYRlP0j3es20L6NqRH7cRmDyQ2Foa33
	 eNj9Z3xEURNUvj0LnbqmCRM20YIi7U5FRA8r17ndDxziOlnTCG9zxC7HCzDKYcn2v4Gcf
	 eftvj+nygaLoL4815XWMvm2epSxB/sBSn0M2/qCO6gRp6eOGH6W5+ihjwayYBYP8aOMYB
	 uNGNqSWCsw2LVgH1iZCzSCiO7kBY/jvdCdD8b47vuhwRtogwP+lRpoO1OEXvgv1Hc4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798092007;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=leTYqn0X3lAUVVBl7YoUXsxzYQz0pQvGOJcrDkNMllM=;
	b=5sUiSgn2+vANm1XbH+e2ujw51nLdnZSfji1SNbsmI8G6bJ7HRCJixnWTj58rq2E06Dc9
	 rLV/8OzUbKoGwt05yBWUo5d1hSpeXKMDchvDGnZ0QWLmXUm0dnuYnclHXPwxJJfoqMBR4
	 Jup/J/drrASnTPGeihJeq7t3l4KQAi1UgSZ2AEtYVllh0yRmezQHgRbuGj/l1Ft0lMe0d
	 afWzvo92FlYSxCQmcU585qvtW5ZrZX2H/bOO+HrK990WzVSIandZI0Gws6GboxMcf7IdV
	 aHzjO6IgzocL+8nrQicaKFkwkAfMDzQPFopBMKoiYWMAq+Nurx5uDUJA1KxnovzvY5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bW18KE1c;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E0FrO7qD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96C1A606A339
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 06:00:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96C1A606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bW18KE1c;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E0FrO7qD
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5Sb4n274603
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 06:00:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	leTYqn0X3lAUVVBl7YoUXsxzYQz0pQvGOJcrDkNMllM=; b=bW18KE1c1ILUIPU4
	k0+oHoIHmxJZInh9X3JNmqVqhC2twDVaHdmWw3jr7qXAIdR4yFyPZChLJ4tKv26e
	ACPlK6VIDkOsaijAqV2Eb5fraArsFaZT8lXy4XWaaVcg2NBQQFnO/BKE1jUvz6NA
	XJozFNf5BhFLAzha8Qjea0ovSjEdDWKf5zcR1Up6zGqn7r51/N34n6keHsQR410H
	JDzRbHl4vE2GcnJbGtL2gRK18RpNN+bAtYq8R8odcG2ezU2fmVuSYjPNrGcrBTz1
	TNLrXh+bcA8tEuyGew1u5K+viFA6+ZEgSCauKp91+eqpkrVc3pxsL4P31U9A4pbM
	UKuqjA==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbaxbc83-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 06:00:05 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e09abcc92aso1465051b3a.2
        for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 22:00:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798092004; x=1798696804; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=leTYqn0X3lAUVVBl7YoUXsxzYQz0pQvGOJcrDkNMllM=;
        b=E0FrO7qDyB2FZfP6qQlWVgN8I+k/HQJxi+dU/5czQivvcPhbFkHYEnROxV+5zBVF0I
         h8AS9XWzq96KdGorKlLiLV6JjXWFUw//gLfcqDd2lRbb9xPOVGpunvdSgweJAIJYI1DX
         FkohqXqBqnGObL7U9OBdV+XHBZYRWxnZTOoP+54P19DXHezFY0PkTf4mQ7R6zn3KrCuM
         nK4EUkxgDeWoOH7AJAOn0Jyz6eeS1rvYD09EAtDp4XNWjlRg+aPCmdOChiQMP6vtkRAa
         jMmLlGMKpZaj/ScQTHo5+tWBamJVsD0Wdfdmc1xG1RO4SB+8LK5LSjCsavZOkXNLs8y2
         AncA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798092004; x=1798696804;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=leTYqn0X3lAUVVBl7YoUXsxzYQz0pQvGOJcrDkNMllM=;
        b=eGDV0jXs1UohhdrDIt0uowSB8qv2DOOLBMXzWqpe93cA34KNL72xCLWKfsnJr1GGjj
         U4b6fNv3szhmXi/4yQr1GL1uw+JmUpvu3w2J8/cGP6D7aCVcOyw/l4mud5Cp1eBxnbOF
         sVV9P/3urENS1jS4SJXYNvVsIg6KkWPO8FEGHk6n+eAsmG6vAQI/RCs2F8O5RTtX4Z+a
         kv4s9toYSEW/73hbFs3QL1hx/qMvmF4+hZPpP5nrzm6AemN8qGnNcByYqircF2vkXkNn
         +QiEOAhg118DoqOWc1xrze1qKtBB0OZ4HZnGLUGvxB6ebnmdf7KXCvvKbHB8LXuyC2pv
         pGOg==
X-Forwarded-Encrypted: i=1; AL+hErHWapS8GczO66vLiYit4Hhhx2NSrggzmk3K1k3yemRJCs2aDowJvr3dvgsHWx0g3b4aNlQFDQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGJvLlxPs5jdlXRZbdPOiQsaQApS1fpRq52J7/jynnqQUfYEo/I
	ei+S5gKK4yYxtebOH2l61pbBfXGVEktOGtpdJaLHG0yQY8NBhLkbaxFn7dXRdTYknudjitzq/WN
	33WLubjzTe8lHflIXU0YXA4B3f8zgHIfBJOO+Lp5ePx9ByRacCv+bcT7Ajg==
X-Gm-Gg: AZFdTZdhIE2lAbx+ohyZLmLKp7jFd557m/Fqv5IrxqwPOxnubUPKz5Iw7cWeR9DQXVM
	EM2U3Pr2UV8QLFCmZcsZHHGdMHLvVfoe4adr/4m6ANSTtp9RgQ2HWTnImP9fFA5Btr/RB/vx0vc
	GRi0IZMkveea/brLFBgO8ICJFcZrslYWgRHZI+ehyI+3aD2o2BFzyjyq64rh2nLADH/4ixPBPhz
	228o4IDW1OLWxlMc0MY2llFf4379FASk5MkK5tBYuL2rdFP7uoVMVGp0dza6PfEL/0FR8Y7qVv2
	XEqDWwskWOxUHABs46lHSSWgzXtMsfSV66/5dXDxCU+NBkaa54sLRbuXEmK2IYhk8aY+HGqLWpK
	EJ8wI+7sMc+rtPwzmr2vMRIAAemIko6Y60Cl4pVhWThr5NejrqgTOGMLpTvP2qNuW4HahDwjuMl
	+WcqD3pbR46DWZ+Z7Oqfw=
X-Received: by 2002:a05:6a00:4c12:b0:8dd:856:c8a5 with SMTP id d2e1a72fcca58-8f274dadf1emr5919728b3a.47.1798092004399;
        Wed, 23 Dec 2026 22:00:04 -0800 (PST)
X-Received: by 2002:a05:6a00:4c12:b0:8dd:856:c8a5 with SMTP id d2e1a72fcca58-8f274dadf1emr5919707b3a.47.1798092003969;
        Wed, 23 Dec 2026 22:00:03 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm12490778b3a.21.2026.12.23.21.59.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:00:03 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 11:27:15 +0530
Subject: [PATCH v4 15/25] drm/msm/dcp: Add DCP encoder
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
Message-Id: <20261224-jshekhar-dcp-v4-v4-15-cc623f1deaa0@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091829; l=2725;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=cqxqXxDeu6/EytWV/zoYMaQ2AGKtrpSIKLC4sRCGmHc=;
 b=KCESAFknFjb+sBN7akqDoxsPzSQ2d+AhdMeH79qh0AQcKXGqS7y60WE4PO5nasjXWvAFFb5O5
 lw3aSbXnbEADFpxLgR4+6d0gUeHMI2XCcsmrDNKkL+i2jd7LkWHxa29
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-GUID: 6i7JsOO4vo1XJaCtvfKXadu6tpnTpbpL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX2ehleYC1nqd+
 93zAOt9QWKD/2jO3iyUJgP5TAhkfzwA+WWq5ZyP34lUVvETV4Jivr7WEcgQ+fafe7+SM6/c/RjQ
 a4S1eB75SA2eqmeDA5pvIXGeUe0+5DY=
X-Authority-Analysis: v=2.4 cv=Q+NHcI2a c=1 sm=1 tr=0 ts=6b2cb4e5 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=qqiwZq75wgHyRPlt0ZYA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: 6i7JsOO4vo1XJaCtvfKXadu6tpnTpbpL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfXwsOpo0a+cGHK
 X0RJJzpJMeOPCok/RYehetQlKQtLACvhk/+SEEx62W0Uqu69oUNMUN25oQnFhPsfM6i0+P7yPv0
 CpKzDvJwUjfshGLWMb/ae4wKdPE2zR1M3OiwLzBx8HncOCW0aOrWdLuadl/UzMbcOHTjJQkHAcI
 pYdF06SOXp4QsWyRPhlG3/zC/3/n4q8QVNfhOYGeDhAHRHdmFrpykjXZI1P7G5rovPkegRN8x4v
 YOB9y2LomqlwNwWCMHCrS20UYWEOLXZyHSQDIs/hJplzJHCA+f0BaX7M6bk+jd+hYAyyfQ0jHZT
 OD9wjvggX5AP/hFdOEjU73EtBHDF8UJYRAZcF6qaxJZbBdOC3dgJ1M8MWEqX1ZVvVsCpZKGb/o2
 Zqja7RUUTQyDDjWYyi0j/bNsTlPqEGSfCTPztveY6JHDrd9oNZanm3LNVBRW+PFF/0HyDQVaw1e
 OSl5xCQ+YRPdCaC1neA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 adultscore=0
 priorityscore=1501 phishscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240023

Create the DRM encoder required to connect a DCP CRTC to its
firmware-backed output bridge. The encoder must fit the existing MSM
DRM object model while remaining independent of bridge discovery and
KMS registration.

Implement the DCP encoder wrapper, allocation, and DRM object
initialization.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/Makefile          |  1 +
 drivers/gpu/drm/msm/dcp/dcp_encoder.c | 29 +++++++++++++++++++++++++++++
 drivers/gpu/drm/msm/dcp/dcp_encoder.h | 16 ++++++++++++++++
 3 files changed, 46 insertions(+)

diff --git a/drivers/gpu/drm/msm/Makefile b/drivers/gpu/drm/msm/Makefile
index 2c3fe86322e5..795f70f65b22 100644
--- a/drivers/gpu/drm/msm/Makefile
+++ b/drivers/gpu/drm/msm/Makefile
@@ -84,6 +84,7 @@ msm-display-$(CONFIG_DRM_MSM_DCP) += \
 	dcp/dcp_hfi_encoder.o \
 	dcp/dcp_hfi_kms.o \
 	dcp/dcp_hfi_plane.o \
+	dcp/dcp_encoder.o \
 	dcp/hfi/hfi_packer.o \
 	dcp/hfi/hfi_unpacker.o \
 	dcp/hfi/hfi_utils.o
diff --git a/drivers/gpu/drm/msm/dcp/dcp_encoder.c b/drivers/gpu/drm/msm/dcp/dcp_encoder.c
new file mode 100644
index 000000000000..e7a64c960bdc
--- /dev/null
+++ b/drivers/gpu/drm/msm/dcp/dcp_encoder.c
@@ -0,0 +1,29 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ *
+ * DCP encoder wrapper for the CRTC-to-bridge connection.
+ * Hardware programming and mode sequencing are handled by the bridge and HFI.
+ */
+
+#include <drm/drm_encoder.h>
+#include <drm/drm_managed.h>
+
+#include "dcp_encoder.h"
+
+struct drm_encoder *dcp_encoder_init(struct drm_device *dev, int enc_type)
+{
+	struct drm_encoder *encoder;
+	int ret;
+
+	encoder = drmm_kzalloc(dev, sizeof(*encoder), GFP_KERNEL);
+	if (!encoder)
+		return ERR_PTR(-ENOMEM);
+
+	ret = drmm_encoder_init(dev, encoder, NULL, enc_type, "encoder%d",
+				dev->mode_config.num_encoder);
+	if (ret)
+		return ERR_PTR(ret);
+
+	return encoder;
+}
diff --git a/drivers/gpu/drm/msm/dcp/dcp_encoder.h b/drivers/gpu/drm/msm/dcp/dcp_encoder.h
new file mode 100644
index 000000000000..de40c9bca4bb
--- /dev/null
+++ b/drivers/gpu/drm/msm/dcp/dcp_encoder.h
@@ -0,0 +1,16 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ *
+ * DCP encoder interface between the CRTC and bridge chain.
+ * Hardware programming is delegated to DCP firmware.
+ */
+
+#ifndef __DCP_ENCODER_H__
+#define __DCP_ENCODER_H__
+
+#include <drm/drm_encoder.h>
+
+struct drm_encoder *dcp_encoder_init(struct drm_device *dev, int enc_type);
+
+#endif /* __DCP_ENCODER_H__ */

-- 
2.43.0

