Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611186;
	b=PRaTaqPhYydyEDnwJ0EusOXccFQHb1JdZA3Wk+gw6O1Y2K14uo+bieMthXV81Vl3n+HM
	 hzn/YbnmLNH1aEm/oT/qfgcT1P61m/m75V5ZFSWqqJHTufDiqWtBoImwWSdrtCubJEIsR
	 lEvDVStC+ieU2S4hTz7pIXrSCCpxGS1heb0F4m4a2e/jVN5o0obEzuJpjV7atRLOMfiNu
	 GtH8pOlisGfa2gxvHoPYr3PHVzxEEZ+pQc0Who7Ca3YH7mqVYGuaTs5FafaJmESk7lwCB
	 8AdfmuCrXNo+9kgZardJFAZOS1sW4YnC4aiZw4eZcVumqGiz3ID0SAYhAWcOkkmD59g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611186;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VRWFQMmfOhAdXsj6YFM6m5s/YKM/cmFaiuqWjca59kY=;
	b=uI11HL8YePc2Sx69BkQuwZvT2yz0QDsC/ncBExsCbYo7frQcKzT/O6nJZsSsiPHnbCwR
	 x7u7Rw6xGCZ2Y62/FzcivjzR7xXF1QGtxr+pijID/9dLzBbzxXL6ca9aCgJUUbX9yNyCp
	 ZeZsdFpggQIrd7RBbHZI0ErweQDRrXwqE98BHHNLwCcNE43EVKi+o5XXxRiktCNSQmBbj
	 15n6VEGPNMfe5fgdnDgMNqBCsPk8+SWuSLTg55llPyDMcKj2HoNufxdxOht8a7sVQcz6F
	 pJj2SepUndyVGNVyIVSB4JnSt/+9rsAUIRG79KB5/81HoW2EschI5srF1Xq3nxz1G6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iWfjRtS6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L1ZCesQN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A91D5606A686
	for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 06:13:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A91D5606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iWfjRtS6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L1ZCesQN
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNcW4L405211
	for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 06:13:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VRWFQMmfOhAdXsj6YFM6m5s/YKM/cmFaiuqWjca59kY=; b=iWfjRtS62+ei1Y92
	PBFsxncUj8YsOrTmnjFrajnRxVHtEOPgBDhpUbKobdPYjTjYjp9t5JxXwgFZZ18M
	UzOHhB7kc7Nmyu09dPQXV+U0TdjvaeBeARVszlJdGzCev4yyNnEtfclsvpVr0Rj8
	B6vK4805xKFwJY01Vjw8/BY8LFncdWl6RiIUVcWV5vhBBVpXZaIOtDQO4nKYSzfB
	p7skjF8mQgQ7iFZQcy0jryvA+b9bupxi2mMH93tFmIwSDVcsHh6bQ4311w2TWMw/
	DK/M/5TCuVnxgFty5kIxST31mYFbWz3KcF+KIOXHlP1NM7eiKPxxTMZZKoLB1YsK
	KtwzCw==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjnm1msh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 06:13:04 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdb8c46e240so4505552a12.1
        for <iommu@lists.linux.dev>; Tue, 29 Dec 2026 22:13:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798611184; x=1799215984; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VRWFQMmfOhAdXsj6YFM6m5s/YKM/cmFaiuqWjca59kY=;
        b=L1ZCesQNd6H5YM35Lb+4I0WyqQrAmIKUMnL/61qFYVB2ua+FrjJkurU6fa6ub0nghm
         xjDDsuzC9WqGT7HLyNftCOak6EoQtM5USZyIJ/nT7GmXfScT0EbIG5OptJOX/aQSDxVF
         66VDzsFNPNEddzIcARxgKhe9C7IKo+YtJA5rgauPhN/TaXyrs4w12HlYH4djugE6NUio
         Q1uKPRnbkjakM+bw6sf3hBDqs0J6PC8aeoJCQr19AMvMD58De6iFSK2LYcklbNZRQDSn
         qJDrYg36LuFG+kya6ZZbd/VEQs788tfEG/w3rF51hSWx15m4q+AgDrTQZ+KtcTAM0hrP
         e2/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611184; x=1799215984;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VRWFQMmfOhAdXsj6YFM6m5s/YKM/cmFaiuqWjca59kY=;
        b=lp7scsiuEgBDXEZ8vG6abkE1UnuUFL0mTVc7ZdbCY+td+t6H7m1Juh4N0gv6GXG3RG
         GTKSCA35VGXxN+Y5XotgPIpSzAlgGcAXxYev/R7MqoOfnnH/6vifym98NqAvMH9X3aGP
         GCrHvL6MiFCrq8DlQD/mUnCvPVIAfGM9Z1PbCl6BW+nKDDC2QnP8A2EemK33pbKqxRP9
         HiW//vPgwE3ntGKy5cdO7x4AdAaqf/AFS/SYmRoyNrTRME/KkvFU6jN1+xpOHKicn3Ki
         gZ/fe9J2K2umnxZgHPaJdKmEC0bJXmrt36c2iJEJHR7QsP6KU0n8IBa768K0n1h/Orni
         iY1w==
X-Forwarded-Encrypted: i=1; AL+hErEX1JUipw/wcFUnrj69qk9wgpgXvdmW7JMve2isb7vF+KvKnvUGEIPDZJt7O26nyaO6DUen9A==@lists.linux.dev
X-Gm-Message-State: AB4q+uE3I9i0P2VtIUVgEjxNbLSOOUQJHc2q3I75m/DQBqewsbgu5Jxn
	l1tnz283QDZGIPDXgSsNLJzmrxv8T9wEMrkrFxJDB4VQDDqmsxTUXmg69HithwUQJz+BDsWzX5Q
	v/F8khUKFsa7CGQorB0h5w+Ap6sLj8QydYvP/1solLMQlZCpnEuJW8AMHyg==
X-Gm-Gg: AZFdTZdqvjEOdHt/rtIc9pWEOreXQylRB19CwcXMNwVRK7CUOrUgyZUSepbB9vBrQJ6
	xUiXschrrEgltR34MIXv8VVFCQplC3C6FnEoLoSFj9jS1EJuMUh11vvvWGWcq4gYUEb5f4Mzzm2
	b1fwD3J+BYQEe/q8uiH7/cP4oR40Oo4+8PXX/wL43gF/hdpProMVOxmSXJYnBon1fYFOkdq8QkI
	3uFC1kMC0UzDTdKmgFpRx6CFWDP+tT/fMwRi9u53724W0MjrU6sMMMRaaLQ5VWhI8YvuJl2hALT
	laO6U+kCcg/ziAJ7fpOj+GA527sGWpbzv75jqVXsWO2yyhb0qGeswK5F2tMbhuLwrsWXg5rtp6x
	eo3hZWIX7dP5rUhPVuWHuAQJM9bLzKf9V4vaB4PwJGUFizs8ikkwp+qG5AWjErUyJUYl5qVdGfm
	SX77jmED2CDz5A8e1L68g=
X-Received: by 2002:a17:90a:1657:b0:3bb:f590:adc0 with SMTP id 98e67ed59e1d1-3bc2105459emr10315646a91.54.1798611183510;
        Tue, 29 Dec 2026 22:13:03 -0800 (PST)
X-Received: by 2002:a17:90a:1657:b0:3bb:f590:adc0 with SMTP id 98e67ed59e1d1-3bc2105459emr10315621a91.54.1798611183017;
        Tue, 29 Dec 2026 22:13:03 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.12.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:13:02 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:35 +0530
Subject: [PATCH v5 01/25] virtio: Add vendor-specific device ID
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
Message-Id: <20261230-jshekhar-dcp-v4-v5-1-a036104d5bbf@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=1122;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=GarfczuQMc+vTCQFOwF20nMoLmGibGyTdxH8fgzaj4Y=;
 b=SwmsF1yrQlQh1psOqDsZvkhUx19/jPxadq+uN+ggJ/bG1ejRFwpRfrT5TydfWX4+ndILRzCZn
 0EztJ+axu1hDlty9hgXzgJVdVaQSbXH8qU3AGp9f4ct3AX2Zy1qr+S1
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX7HBeaKm5sqV+
 cXhfGr2+TgN3SwUcYq3YxUw0EvQdk8nUiO9wMQrmFvzjBjOaXVv+nqjwF0y/4fsA+mC7YNGrgLX
 13YcYo1zfTfRFWhIl1VX1t4A6vqyDMc=
X-Proofpoint-ORIG-GUID: QVZsQyFDyasVFcxkMOEqoMBnCG1rcN3W
X-Authority-Analysis: v=2.4 cv=WNDqzXsR c=1 sm=1 tr=0 ts=6b34a0f0 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=Gva-buRrl8eeyeTSwpAA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-GUID: QVZsQyFDyasVFcxkMOEqoMBnCG1rcN3W
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX4yRXyUxKKmNq
 6UXWHxhsKKbxpuPoMqIUToylOWVq0eYHywQKSqtEf/I46nOJollOpFm/MArw6B+ctWkvmbzmDEe
 YkWm/J0+f2MSIlwn/hlekJO3Vp7J7POUyicyfkMpZ9PzFAe2LXcyf6xy/xuvPkqoTLEuW7s9oqz
 dDkxAL67ZHKVZRkwI+57E9ej6x+9i9vV9YjuDsHE8VQqCssSaaNCN9g8Vqw2FnEWKZ+NcdakctU
 M5V0jWdugGh6HLI7GPrW/NgmE3GWdERVrnQlzDMfZcfLtDDNkCi+wJrtVbhKitRLHKjgkP9u3hm
 i62gtX7DlfR/adMTXSSslvPYwAMIyR2qhFVd0Ji1nCvz3vKX/I765TwP2kgTNszpYUkpIjQ+I6f
 afRqwDXvFJ8CAmfjTIAr3+fBOLx1Z/rd1BcvgTQv0NjBhfmjyQwmJjcPGOQXlH0YHtZupSKedpR
 oWDefwgYuHAD3/woIcg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 priorityscore=1501 suspectscore=0 impostorscore=0
 phishscore=0 bulkscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300024

Define VIRTIO_ID_VENDOR with the proposed device ID value 52 for generic
vendor-specific VirtIO devices. This allows vendor-specific functions to
share one VirtIO device ID and be distinguished using their vendor ID and
platform description.

The value is proposed for VirtIO TC allocation and must not be merged
until the ID is formally allocated. The DCP function driver should match
the generic device ID together with Qualcomm vendor identification and
the DT-described transport.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 include/uapi/linux/virtio_ids.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/include/uapi/linux/virtio_ids.h b/include/uapi/linux/virtio_ids.h
index f9056af0c622..9a8b6a6a03a4 100644
--- a/include/uapi/linux/virtio_ids.h
+++ b/include/uapi/linux/virtio_ids.h
@@ -70,6 +70,7 @@
 #define VIRTIO_ID_GPIO			41 /* virtio gpio */
 #define VIRTIO_ID_SPI			45 /* virtio spi */
 #define VIRTIO_ID_MEDIA			48 /* virtio media */
+#define VIRTIO_ID_VENDOR		52 /* virtio vendor-specific device */
 
 /*
  * Virtio Transitional IDs

-- 
2.43.0

