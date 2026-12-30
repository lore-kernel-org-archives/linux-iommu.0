Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611328;
	b=nBaD/HqNMUNMs/wE77feLErTUdA4Qwy9g2WYnW5DLSJjCc+AYNZojYrOmmJEGb0iT8Zd
	 OxshnIFsWdArdj262DOT7gjtNZgPeTF5Tv9L3cx1UO1+oR3ZlHngRH91yEx1DO90FUKlB
	 QMTuuhSe1weZ31RyApH11FOEf9iwv0HZQcxUl2bBOe3qToakTIdawjGQri35b8oPdT76U
	 JGB5nWcuez6ZGpI1421eJDVMf/C6ia7k55uaxssaamAy3RtK5lUVXyZw4dPvd7HKiMjG6
	 FyroxywvplLZAXonWH7zx0D8tyOrVaExBny2oyYlbyjOae62uwk0CDZxjgwrbwRayBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611328;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=J2dOij809IxW7ftqFX97S57TaZv+s2twX333UwOWErE=;
	b=jW8jQTa1CErpkMCxcWyRoyLMV8FsH2Jv9ys46MssvZDfyZuKFYG/lnAVSLVNLKLgVTnc
	 +JG1656o1km896AzoHnnpE2+mW5/7qb8QUJYj3RErX8vWM8u9og5b7uX4FCzK7eS8WO4S
	 HoGyV21lQNXqmpotmJ9Pt4izPlJfR3JXJAkAePoiaj3R9nZ0ZasfZbuk5G1nT/Tym6zy0
	 ByiEd3sr7KKTk6t1zRHr9Wb1YSozSC6Pr0XwjpxVsuBIH7cf6imESr8k1OKzGcsay5rbZ
	 mgxafi0tQTBWbP02Cpye2ehzj55Ly4SqouLFF5kDWyj32pcybWzXClFusd8xbOoAhXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="TRj/gGeE";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aH2jSVjj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CCA7606A68D
	for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 06:15:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CCA7606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TRj/gGeE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aH2jSVjj
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNbD9w402391
	for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 06:15:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	J2dOij809IxW7ftqFX97S57TaZv+s2twX333UwOWErE=; b=TRj/gGeEveQdaxf1
	292czyGjbF2enLKthn44QzPnMm6z2glgYVZlCF9q32+Bco3cDeSsA3x9yaM8eU/Y
	WylagGuCjj27Tz4XWsbqmGKzXzsrtoaQl21yeS/VMaCPn8gE0vwb4UP1i95B10cX
	DHtJ59Ydt60KOjkQ+BLEELGob017NTbvxbQjfFfG7ajro+Yrihcpyf6NbUCgfO6S
	y6Ey2Cob/5jbjo0VWH9o/qXgYXE+Zzamybuu0+swhY++f+/w/QCNjLNo1vuJTwqK
	7PSoOJqeq0UppbSESkTr+LfeIVkd1UTlVveAE0Qo+9cN17bRaKWiSHmi+pr1SpCQ
	NwSToQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjnm1n35-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 06:15:26 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bbf18761e5so4213054a91.3
        for <iommu@lists.linux.dev>; Tue, 29 Dec 2026 22:15:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798611325; x=1799216125; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J2dOij809IxW7ftqFX97S57TaZv+s2twX333UwOWErE=;
        b=aH2jSVjj5CsNDNWBW3vXGGkE0ttPJ0UFfRwLYGTCt3eMCZkgaeyciGTm7QI3VFcsPJ
         B861WNG/eGbLWSmIOD6s1eBNTTwgr79nAYEUloSk8n+ax9ZtoM1Z4BGscmI1RKm0fbNb
         ey2qAwVPqdbOBUhzg0AbYb5LAgtOFue910IeKPGbsI+G3qrfRl+HhlXkJs3cRYk5Upnb
         seIKPQBORZ1YaNMx9KY1P+1J2BNa3ZfYyhYUhCiX5zPcpBedj5BJyp72Vj56eeuPxZ8T
         UtVlQfqPcccQmeKipekxfzWXlvt9re3GrYrTLAt1bbdqg4iQlB8qNb4R24dJEIDDiDj1
         xing==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611325; x=1799216125;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J2dOij809IxW7ftqFX97S57TaZv+s2twX333UwOWErE=;
        b=BZkw4YswGPIMI1bCBhK3toMHIM3mM49ZGunRqjxnzEHd3See0Ur60xuN+FgrIRNCqF
         Wwpz1WvDFr6O4LwOTnu8oxl17LKOheBQxxAXLvv+5GdHXHQ6a5KfhcBz0/QdAzcz0Yzf
         JniUvwVdxc4Eeb0GAPf/MzvDr9U3YTW678qtrEgD4YbagKUVpX2cnzqeJLLEdCuclgf2
         AVjXZTnKf8Yp7SGkYZUmAKB2rU2c2z64qY5u6wrEJtnP6JpCuXC8V68JV0dbMRU9qU7P
         HggGqEsEJQ/gEuMn8ojqVq4zAMwas7pfwMqOoQjCfRyud1QgA8shHPvoobTJoWHnKE8o
         wHZQ==
X-Forwarded-Encrypted: i=1; AL+hErGVtnnSmFXqaCx9qa0vTKtwmnmCg0ELHDCseJ+JkUU3rV5JXeZ7qM4SDeDAddJ0IxeulwG85g==@lists.linux.dev
X-Gm-Message-State: AB4q+uEnOuhXV33sOs+OVasgKsf8qhLo2GO81Rwe9TKXeiTCLKxJ3Yt8
	lUbgROLSOq2UIQ9C0muaRK8oCfiFKFSRBn29vzVFEfvvnC2f2k86OSa8lOsjxu3WN5zBscZaHBU
	pfQDAgHC6Ks8zdXnS2ASl1+xoET0kHLz6V9SLAclWeulw+e8Qdtty8tkGnw==
X-Gm-Gg: AZFdTZdMre9P3HWr4z6zFAxbFd0RW2UBuDF5PkWiUCkfW3+r/pmAflDeHiGfmR9L7hV
	o7oWznt5WVynxm/Kr76n5XaiatWoOFSGzO3jLrwrRJAcufvXu4BjCJcOUd+UbwsFuunjFC3gR72
	9HK7JkHwhFp9daUxRWNQ5ZEn9AaImo5mT5Px6BX7KsDrOzK81cs6HerQ19GtyKMYxOPLrEzAwxy
	18ib2NErluFmznoc9kQ9PnZJOeI/N3cJWV+n5zhYRUm8r0h+yleA+o//m7sugd99NNeR96OG9H7
	L5T4Z4eTKIGkWr+TtgvVLvcTHvRiEQXgbrQgr7fcqV4WZH2WWVtpFIkTcDZANFa36rq1BT6vvtv
	NqMD3dv/fIV83//HICPJ66ZQgLO1m7l1AtlBONUFlcb+61Ihpd433jtwCAmKc2YxxcFI9bFFLdT
	ZeSID2wDFXa7rMBuIOwVk=
X-Received: by 2002:a17:90b:4a12:b0:3b9:7cd0:2eac with SMTP id 98e67ed59e1d1-3bbbb0e89bbmr18177006a91.9.1798611325328;
        Tue, 29 Dec 2026 22:15:25 -0800 (PST)
X-Received: by 2002:a17:90b:4a12:b0:3b9:7cd0:2eac with SMTP id 98e67ed59e1d1-3bbbb0e89bbmr18176974a91.9.1798611324807;
        Tue, 29 Dec 2026 22:15:24 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.15.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:15:24 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:48 +0530
Subject: [PATCH v5 14/25] drm/msm/dcp: Route HFI display events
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
Message-Id: <20261230-jshekhar-dcp-v4-v5-14-a036104d5bbf@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=3977;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=O9FZqj4a84klm1g9S/m5t7TszQ5ZIdTW2uOqb5/RiYg=;
 b=OghWXFsqzVokJv6ULmdyYosBKXDzNxCz+Xw60amruzZPi6cTeR2RtMqSyUuZDXeS3qqKM4Jq4
 zVB40xfwDcBDljF/cFgCR9svsVX+3FKh8SFIXGV82dgOc9lkrukJhSi
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX5LZJgBn7krmk
 ETIXRKAcNT/5z5YoCcRx5l8o4q2GFTm/holHmw97cnAeNKeDbXzwECsWvKfJJb6H4vINerwZ8lc
 wSrNxvSn27ZGVEWdGKhaR9Gd9JLscGo=
X-Proofpoint-ORIG-GUID: aHg4MgWaTIgGOidHi6gpWxOpAM_2wokX
X-Authority-Analysis: v=2.4 cv=WNDqzXsR c=1 sm=1 tr=0 ts=6b34a17e cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=qPt4B6ajvCSo5NWf_noA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: aHg4MgWaTIgGOidHi6gpWxOpAM_2wokX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX2ib7+p2g1C0K
 tsNgXVVNzxpIl97AsvQDTtO7Ij1DA2S0SnPxHk/RGvdLOuFo4DAO/MxSgVGigntFfei2hAsnD+1
 QkqxqLp50M2xYHBW5p6QRDu3Rsf2xNAWE+nG3Klqd+F2EqkHlGsp89EiW0jJcQX18Lpm8PdVOQH
 PCqXk11J7sk566pVgYCWans+Q7f+4DZNTa3YeVK55nIJlt/IhXctUaO7cpLy+hLjY4RdVTL/U+I
 00nkRj5ZQVXiuVIw4p8H4brYIue1gZtvLV96JpUhYtHuv0Js7dKhyJ6fhpNcyUZwZYSyyBJavTm
 v48jxw5CC2/ndAj2vbVyRqVmTyTtQJU5RvfhGDOss+cwHTSkzxI2YekYhuocHbJ1E+rEimghrwt
 m0GQ4nd9yZ5yS1yP09FrDji2DF/j2b2LwQ2cD07ZPM+ZJhehJib657Rmc4CoF4AgVVHBvebbHI6
 Ndmc0WmvjAseRJ1QpMA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 priorityscore=1501 suspectscore=0 impostorscore=0
 phishscore=0 bulkscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300024

Route asynchronous display events from DCP firmware into the DRM CRTC
objects. Without this mapping, VSYNC and frame-scan completion cannot
drive DRM vblank and page-flip completion.

Match firmware display events to the corresponding CRTC session and
deliver VSYNC and frame-scan completion notifications through the
MSM DRM callbacks.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dcp/dcp_crtc.c     |  2 ++
 drivers/gpu/drm/msm/dcp/dcp_hfi_core.c | 49 ++++++++++++++++++++++++++++++++++
 2 files changed, 51 insertions(+)

diff --git a/drivers/gpu/drm/msm/dcp/dcp_crtc.c b/drivers/gpu/drm/msm/dcp/dcp_crtc.c
index 55286ef2a8b1..527a73fb566a 100644
--- a/drivers/gpu/drm/msm/dcp/dcp_crtc.c
+++ b/drivers/gpu/drm/msm/dcp/dcp_crtc.c
@@ -708,6 +708,7 @@ static void dcp_crtc_atomic_enable(struct drm_crtc *crtc,
 	u32 session_id;
 	int ret;
 
+	dcp_crtc_clear_vblank_timestamp(to_dcp_crtc(crtc));
 	if (dcp_crtc_get_session(crtc, &session_id)) {
 		ret = dcp_hfi_crtc_set_power_mode(dcp_kms->hfi, session_id,
 						  HFI_MODE_DPMS_ON);
@@ -751,6 +752,7 @@ static void dcp_crtc_atomic_disable(struct drm_crtc *crtc,
 	}
 
 	drm_crtc_vblank_off(crtc);
+	dcp_crtc_clear_vblank_timestamp(to_dcp_crtc(crtc));
 }
 
 static const struct drm_crtc_funcs dcp_crtc_funcs = {
diff --git a/drivers/gpu/drm/msm/dcp/dcp_hfi_core.c b/drivers/gpu/drm/msm/dcp/dcp_hfi_core.c
index c33cb1e70828..9b976cfccffc 100644
--- a/drivers/gpu/drm/msm/dcp/dcp_hfi_core.c
+++ b/drivers/gpu/drm/msm/dcp/dcp_hfi_core.c
@@ -19,6 +19,7 @@
 #include "dcp_hfi.h"
 #include "dcp_hfi_priv.h"
 #include "dcp_drv.h"
+#include "dcp_crtc.h"
 #include "hfi/hfi_packet.h"
 #include "hfi/hfi_packer.h"
 #include "hfi/hfi_unpacker.h"
@@ -287,19 +288,67 @@ static void dcp_hfi_mark_pipe_caps_received(struct dcp_hfi_caps_cache *cache,
 		complete(&cache->pipe_done);
 }
 
+static void dcp_hfi_dispatch_frame_event(struct dcp_hfi *hfi,
+					 const struct hfi_packet_info *pkt_info,
+					 bool scan_start)
+{
+	const struct hfi_display_frame_event_data *frame;
+	u32 sequence_id;
+	u64 timestamp_ns;
+
+	if (!pkt_info->payload_ptr ||
+	    pkt_info->payload_size < sizeof(*frame)) {
+		dev_warn_ratelimited(hfi->dev,
+				     "dropping malformed frame event cmd=0x%x size=%u\n",
+				     pkt_info->cmd, pkt_info->payload_size);
+		return;
+	}
+
+	frame = pkt_info->payload_ptr;
+	sequence_id = frame->bufferflip_index;
+	timestamp_ns = ((u64)frame->timestamp_hi << 32) |
+		       frame->timestamp_lo;
+	if (scan_start)
+		dcp_crtc_hfi_frame_scan_start_cb(hfi->drv,
+						 pkt_info->id & 0xFFFF,
+						 sequence_id, timestamp_ns);
+	else
+		dcp_crtc_hfi_frame_scan_complete_cb(hfi->drv,
+						    pkt_info->id & 0xFFFF,
+						    sequence_id, timestamp_ns);
+}
+
 /* Route asynchronous events and capability packets before flag handling. */
 static bool dcp_hfi_dispatch_event(struct dcp_hfi *hfi,
 				   const struct hfi_packet_info *pkt_info)
 {
 	switch (pkt_info->cmd) {
 	case HFI_COMMAND_DISPLAY_EVENT_VSYNC: {
+		const struct hfi_display_vsync_data *vsync;
+		u64 timestamp_ns;
+
+		if (!pkt_info->payload_ptr ||
+		    pkt_info->payload_size < sizeof(*vsync)) {
+			dev_warn_ratelimited(hfi->dev,
+					     "dropping malformed VSYNC payload size=%u\n",
+					     pkt_info->payload_size);
+			return true;
+		}
+
+		vsync = pkt_info->payload_ptr;
+		timestamp_ns = ((u64)vsync->timestamp_hi << 32) |
+			       vsync->timestamp_lo;
+		dcp_crtc_hfi_vblank_cb(hfi->drv, pkt_info->id & 0xFFFF,
+				       timestamp_ns);
 		return true;
 	}
 
 	case HFI_COMMAND_DISPLAY_EVENT_FRAME_SCAN_START:
+		dcp_hfi_dispatch_frame_event(hfi, pkt_info, true);
 		return true;
 
 	case HFI_COMMAND_DISPLAY_EVENT_FRAME_SCAN_COMPLETE:
+		dcp_hfi_dispatch_frame_event(hfi, pkt_info, false);
 		return true;
 
 	case HFI_COMMAND_DISPLAY_EVENT_HPD_STATUS:

-- 
2.43.0

