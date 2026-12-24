Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798091996;
	b=t3Zkjm9z6cwGfcyk4mUhS3GcxVVXgCq62z/+S7m57kCj0znQy60nVdGG2j/KZ4cENE2z
	 Jw8tsIAcQkBsxfLaxisoEougjbHtl8L7ypoOmv1g3c2qjSiOhpe3XWHYtHzZ5oQ7vXwaO
	 oBJ5nRUleY/ChMN2O+J9YGWaOgjnoJ9j8EsrATDxCz+mmvPG6/bM+nXniVRt7FVyJWnvZ
	 tbGadDUmrLVfDPoGyJLuWkg92E4XBGrxtoFS2xW0Kor8/9CCFwICDIljJlsyBVTqdPRgw
	 /OWM0kLkp/URxfnR5lmwY+UecCyqogWgPJgF5WNPRP6c5yLFtz6w8gl3UwTdKi3T76w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798091996;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=duc7aiwqdDQEjbNOIR6ZYc2tSS7ddRL9YXI+QERU6h8=;
	b=nrgh0XTS8n09VCXlH1CCb097DUAVvvIgMEP1ISOYZNyRjJ3qYTWDn0w8kpNee/k1mivS
	 Nb/FTkff+0ZhUWTU3FLpYZr1BmEwsQla3ROGHbzlb8hOPoI0nIQAPA4QirjVWI93qMzKF
	 Di55978UGA0RlXjVJZNptXbmDf+xmYRKISaLA6B6Gl+jI0YqfDk1EFAqJnwuwBzHJUhx6
	 ZJuA6KOM9zRwarV5ozclGLKnZ7Vr7GCX50HZ5s/Vr75v5978GXhfYiXN0Fu7RfLdvbT33
	 9PF6zJgPrdwyI3eCWmpcQYZ2wZDHoKPiJvDWP8TgU4EoaBG18a+6YRMuJdcWJrFbnFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pkb1P9QS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eaZ0JR10;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A14E2606A334
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 05:59:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A14E2606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pkb1P9QS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eaZ0JR10
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SSQ53721993
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 05:59:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	duc7aiwqdDQEjbNOIR6ZYc2tSS7ddRL9YXI+QERU6h8=; b=pkb1P9QSz74JnkB5
	IV+CBzUOvgZ5IHaUsAURaf8hfv6yakZ3VoE9Yr7r5yeUC7ewK4hWzqnHmdEVmFm3
	JjjIakLr5AvjAItZbG+J+cAmYR06MOhC8xa3BPU97qhZJiclZ5FUGRIT07an/xwC
	Esd898BZavJh2wUZaGCT55f2k/aULfKEH6lQK+3zwCOOBpuk6doJSA3VqjQtlKcV
	DUjP7WwAkIKBTt9dTAlmwYccrnqlqQ09GFZDsuFlihDTTYaYluwVOlw+EMymmspH
	54BcCWcT0DlTHzV+kxIF2ael9HJm3Cle60QQbsbFPjV7QI0+0xij4QlhieGk7Ckq
	UcBfFg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfbctgne-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 05:59:54 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8f245ba4efdso1375328b3a.1
        for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 21:59:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798091994; x=1798696794; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=duc7aiwqdDQEjbNOIR6ZYc2tSS7ddRL9YXI+QERU6h8=;
        b=eaZ0JR10aWHU90s4JEG/vGhfcIXCXOE8Dsu54SW0D1FjHah1aI25WggFZC7xGUx2OV
         FmfVJ5Oay7JDIATFHsufaNKneKX9oDTc76jC50wd7R84Oqk0UWpa0mlRXZl3zKkuB21c
         2DduMSf3q7mTU7We4LoTGuIchNywXfrtyQtTGXrMNssM0EmpgRjP/7+kHLzMaLfX8ZFi
         tclzfvMVrKuo/GH4r3zeyzjDjGIr9oUaNrXTJsM+iDYLP2HgUOmEkGbX7q2PRRlsc38c
         ixAnunAzrLY1qMLF4muYvF00HA76FK7ZGH74HyZEtIMoOZ2323COUhmnuEI1nT29bKP3
         TEkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798091994; x=1798696794;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=duc7aiwqdDQEjbNOIR6ZYc2tSS7ddRL9YXI+QERU6h8=;
        b=Jq7rl+sNY6rBb8hrOYR11+97gVZ07ampk8absGUewgNPtEcOFXNI9FgOxquAP//dyx
         S81H144vdUAUKD/EKmMe3LYM9VtTk2IveJDr+LTiHLY2QfsoTxYmqHJe8CqCcVbSAwAP
         1IrY74aHto2MrbMNN7rD+M2rGJuzWaMEkM7rc9z2RswIl1Zv9RiwPlzbpo8T4UBPXX7Q
         abtyRbgSjkLTD2AEBURXnPk56hhWQFFtOsGp8vnajQlDXDIcYVa6/GwwBikbh5QPVl0M
         afkk9DdXLgeKOQQy/rBTduQ1ggGsBPsLWHsdIp6psRmNA+o6UtvSWuUqT78VN1O64dL1
         Uaog==
X-Forwarded-Encrypted: i=1; AL+hErHwPYlgiH/M0qE4ZnajezrWWRPpTA8nelSr/nkVVpCGxrkF2pxxy7gkxtxtzV8UKog2FU2W2Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uHHhLPReEGmpoKU1nlHkak5XLdEomgHGR8716Zv45ym1i1BrmKS
	p70LQh235pv87okq1lU9ih4ktF4vsX8etifiGJzrhiHpo7nDc4WbaJdK8bBfhM+ejAwDekDIO2h
	Y8UX4GuHGkcbiZvxDDh45QF6ggGnVhwagLGAzlXY9ofkECjl082R4mTWq0Q==
X-Gm-Gg: AZFdTZfQX+ZDSS2j/DMY/NQlIpLNzndsbEA+nIhzhKIeNe+HBPUfMnj4mv/cPhzYbd2
	kkQCiO4AqaWGYE4o2ZF6GMQcwMI2mGHQNS4ZcrwxT621Jwug8exHrzeaO7TpSq75aR1FqqpLhec
	cXfWDwfvFOHjPTIVaoRnuwWOzTPdxBr9U8TdZJiw14ak+F8+WQiKVTqbW6ErlhwcLK5dCNFkt7a
	C8jenS9MBzs0NRQiA6qwCt/EmOboixpDr7Txbe4jRd5hh/4PzZkyTQUyXMJP/mf4/oYYU18SDX3
	/SwE04ECxv+1vXDJ1yRJvHGSbII4lkHank9gXPDoVuDrEsJJZTe/vn82X9UQ2BLDKinMaT6czLX
	YPg1oxoPwYJT/FIWdDKfSDNTzrco4b1YGWiDHltn+ZZl3hMo2BtS5IzIrJvFvf8I8zgbg11i+yw
	oft+l5Dfugsk2cq+cC7r4=
X-Received: by 2002:a05:6a00:801a:b0:8f2:453b:5b5e with SMTP id d2e1a72fcca58-8f274e224a2mr6198171b3a.50.1798091993635;
        Wed, 23 Dec 2026 21:59:53 -0800 (PST)
X-Received: by 2002:a05:6a00:801a:b0:8f2:453b:5b5e with SMTP id d2e1a72fcca58-8f274e224a2mr6198127b3a.50.1798091993138;
        Wed, 23 Dec 2026 21:59:53 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm12490778b3a.21.2026.12.23.21.59.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:59:52 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 11:27:14 +0530
Subject: [PATCH v4 14/25] drm/msm/dcp: Route HFI display events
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
Message-Id: <20261224-jshekhar-dcp-v4-v4-14-cc623f1deaa0@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091829; l=3125;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=qs2rmaNvH655UI6gF3Ri2Sgb2R6IOZfAmg7n+9sJqAo=;
 b=vWU7DUl0bEa2Yw3RSPnsnXR6bwzryYiogbQ+/G34J9v5+qLJAFCdrS8ZOyUTwn9DjbVXj2jMV
 VyVoqElM1M8BeOHXikCtRjRhE1zB1j17DRKNy5NShpXKNEQP3cT+JVN
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfXzZe4TtpQB9vY
 Yj/P0enKDr/nj0IcMHxSjYEXOfhDzwR29W2xgNJMg+Vf6HfRghsDEceqKJ8u1JVQra1dlUOI0Gb
 uK4U6QeUe/CjTXrpY5mc5666oU5HOVc=
X-Proofpoint-ORIG-GUID: M4fvnLOg99dS0i1Bb6CHEPQSrq4BLtj3
X-Proofpoint-GUID: M4fvnLOg99dS0i1Bb6CHEPQSrq4BLtj3
X-Authority-Analysis: v=2.4 cv=fp9J914f c=1 sm=1 tr=0 ts=6b2cb4da cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=toYrUcbckEjHTJYCA90A:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfXyfwGxev2R+gY
 4HzmDBSTr+LAt4I8EgWh6FBNr5L0VvPexk/w56XGxsn5wWh2SXlCdeBVrPTkCCYIJLGbzgDYSrl
 dMkbYXoqbks680wnloC1h3/24+nlkbTFRsZGIk8WVHHk+Y/vJTK9DELZUGpRwLHjp+Iw4YmPO1z
 G6RxWA9sp4oWruzRLj8bSwKl7gcyxe16qP6h0dgViHJtdxjIkbyCnct/UpDNeTEwzR4fn+g8QNk
 JHG53iMR2pyGirsV++/ZyIWavYldROAbwurzwdb/YlR+Z2tVtO8Cj74ZYRkCndRwYbGvTfKhZKu
 SgFKhiGWtUmXFCPo56T0PScq7AEASjPQredbZTGAg5LYZgwdwH41U0VkmoRDL3IZ8eMh+cty5I4
 wGAxdbL/2TQK8MlWD+dO94mJeMnpMVgBGCUPfLr05weCVpnxIoUo27ce0EDFxCFwNkFeAO849bx
 eswBQHAVT/ojsOz1Gsg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 malwarescore=0 lowpriorityscore=0
 priorityscore=1501 impostorscore=0 phishscore=0 spamscore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240023

Route asynchronous display events from DCP firmware into the DRM CRTC
objects. Without this mapping, VSYNC and frame-scan completion cannot
drive DRM vblank and page-flip completion.

Match firmware display events to the corresponding CRTC session and
deliver VSYNC and frame-scan completion notifications through the
MSM DRM callbacks.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dcp/dcp_hfi_core.c | 42 ++++++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)

diff --git a/drivers/gpu/drm/msm/dcp/dcp_hfi_core.c b/drivers/gpu/drm/msm/dcp/dcp_hfi_core.c
index 75261de74b20..506c7d792dda 100644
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
@@ -260,19 +261,57 @@ static void dcp_hfi_store_caps_payload(struct dcp_hfi *hfi,
 	dev_dbg(hfi->dev, "%s: stored %u bytes\n", name, n);
 }
 
+static void dcp_hfi_dispatch_frame_event(struct dcp_hfi *hfi,
+					 const struct hfi_packet_info *pkt_info,
+					 bool scan_start)
+{
+	const struct hfi_display_frame_event_data *frame = NULL;
+	u32 sequence_id = 0;
+	u64 timestamp_ns = 0;
+
+	if (pkt_info->payload_ptr &&
+	    pkt_info->payload_size >= sizeof(*frame)) {
+		frame = pkt_info->payload_ptr;
+		sequence_id = frame->bufferflip_index;
+		timestamp_ns = ((u64)frame->timestamp_hi << 32) |
+			       frame->timestamp_lo;
+	}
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
+		const struct hfi_display_vsync_data *vsync = NULL;
+		u64 timestamp_ns = 0;
+
+		if (pkt_info->payload_ptr &&
+		    pkt_info->payload_size >= sizeof(*vsync)) {
+			vsync = pkt_info->payload_ptr;
+			timestamp_ns = ((u64)vsync->timestamp_hi << 32) |
+				       vsync->timestamp_lo;
+		}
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
@@ -960,6 +999,9 @@ int dcp_hfi_init(struct dcp_drv *drv,
 	struct dcp_hfi *hfi;
 	int i, ret;
 
+	if (!dma_dev)
+		return -ENODEV;
+
 	hfi = devm_kzalloc(&vdev->dev, sizeof(*hfi), GFP_KERNEL);
 	if (!hfi)
 		return -ENOMEM;

-- 
2.43.0

