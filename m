Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798091844;
	b=NkjU46KMhXAK7EXcwP7qvg7n4hImjkwLOe94MopegEJLqkJ9NPjU2F0Q0AjbQa5nGv4g
	 KH1BxKVhFIBvWp696I3IlJjbDKi8Up39HkwuQ9NLssUjCAdTdzJoNEoeWhvl4U12Z6rRa
	 QXDb7oEuT4XaJcqu00uaRrhQsd+30dtERw3fwykbHa99zMM9CavqbKi+FhxCuE+pRHVoY
	 GE7p2ltj7HZkWc/gBcphIF5/fHFQA63D6TGVEmYwnibirbYH8qrT/lv3wmuVFQTL8rR+F
	 jVUyvp/gVRJodUBhs3FM9RAGEahTwWayj1pOPv25cgtvl5gik18D8IvUM4t0+QsaFkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798091844;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=t/LPVB1GqUTMwcruUjd/BJnPSnxulckeC5Y5fW5aMzU=;
	b=HQ28xo3Vj8h7l2TdNOeXyL26u5ReEEAu78x1iAhXT72wLAMPjNEx2OzQTw7eDOIrZprq
	 dHdMBFjxZIedFSet1N+UX3mHUjM3+R8fD32o19qG0wzpOFa0YDKAqtBKzww1IqacUqzw5
	 /WxZq0Gn7YbQQgYFLgTzeUFURYJHGXoRuM8Dlt00gn/pJWnMZgXg9ZA94vHDJc0Cpoo2k
	 0M4KLjGE7si7XptkL7FHZppfY2Z/zcJabqANiR+le27Tul17pIUbbn/8Sv8GFMWFZceVe
	 LZ1+fqsiGcgfyb71tJUT6GWc1yXy5Y3fNLtnbZlChXy0X15fLkGvJYWUeVKTvactpeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YzWFTxvp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UaUXhIMC;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C600606A336
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 05:57:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C600606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YzWFTxvp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UaUXhIMC
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5Sb3l274603
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 05:57:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=t/LPVB1GqUTMwcruUjd/BJ
	nPSnxulckeC5Y5fW5aMzU=; b=YzWFTxvpIBfPWFMP6vQ2MSMYiu/g7UQabAsiis
	HozSvlHS35D/3CCFke+CEjla0t6j1DbD49B/lE28hOxWWOR73vhk0INXcJfXytbb
	BCiocnWqhoBk5WL1JChA9HC34MGKlcFIcsK9WBD+yxlaZojeoQeDg2yxQFwsXqRM
	qREaXAdPDu0DIAbrvr5MpGxNRkdIOilG+cyyhtbAtfdWB7bQ99Yii0yauxk20PgY
	P+deY9xdhuZhcfQ4UjwHjDWSdI/5eWtug5vTkSHOUFOdjJnYhyTyKyhbq8C5iMMg
	TUJCG9k3jQxLjM1N4GM2PQvEOEP9DvtfbLwI4u8mlanDspag==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbaxbbum-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 05:57:22 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e18bcbd9d7so2070749b3a.0
        for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 21:57:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798091841; x=1798696641; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=t/LPVB1GqUTMwcruUjd/BJnPSnxulckeC5Y5fW5aMzU=;
        b=UaUXhIMC6Ud4ZfVilctLvBNUldZ31VQAcMT6BNGJgG1QG/j5Ct+uYYLg5pODj/QM8o
         6wKelcwDG4tGtFuTlF/Xn6jxDKUslqirHsqT9mG2M/4N9AWQU/iZiQX9vRun/jYBJwAd
         H7eMqoqypvIV8ApddUT0nH2LGm9lWktGQ1d+LQ1A3sWBrRfLQaJyBKlEdZ6iOp/dkBUa
         vJXONSbxhmdf65kIGxcTRF9t+0vwEs+bmhz9Ecm+nCAnw4iV9vXmXU7n5xaRh4mr7Vei
         sYGd5xdFSAb+Rd/AM3Dqmw4ONFJrMYTUFFJDcdTebBjqr5UEV4pM8CeYIpZV3Ru4Utdg
         eY8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798091841; x=1798696641;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=t/LPVB1GqUTMwcruUjd/BJnPSnxulckeC5Y5fW5aMzU=;
        b=l3PRsZcaP2YFxAFtw7AcAH5XCQkwdQhTTYWUiEaiKfiGcAgCkI2hInJrJ63YKMK88D
         hs5TqBkQJvbmvkHD92PW0Iel1g/Rku7J6KkskHaGHXz4qj+DKrwJVr9J9PkFnOB8CShk
         W837DKL9CzowrtJmRiKjfSPFSUf0iisVGps+cQoI9OdM1p/k6AMTSA5fFl8fgdQ2O+DY
         ENzyIbY5CithKWPO1ty9uWe2OdhDI1wh7ajjhSJ4BSr4xoL8Jays1KmsSXF0JAdYiNxe
         mDqJWhr4fcE7+HXziDJB6b3gVxzpJTlSc/yEDISL/nXU6issgG/YsgwYeaZzGZfshFtY
         0nyA==
X-Forwarded-Encrypted: i=1; AL+hErGZx/Geih3Po9POK6KduUgiCEPpUhjyyAUz46FuGHrg9d6jlAkk0nFKJ17TcxQCxlbHbZ5uIQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uErP9GsReHGBUpPwtdab2xyk/m3XsYAp00NLXwO0GCexBxgapWU
	YGvMAvk7aQOh4AOQGJAL8OIe65b2+kQerd03kxXHhYh/wtrsm+al+KSmli+t1IDh7a/AbXwm3dr
	5Mc1eK/b3HbcTArrvieDBQKmVnFwYTWjU1tsqN7qm464aSDBsHDIljjaVgQ==
X-Gm-Gg: AZFdTZfyKp5eQ0K2ZtxCU3Xq6G0W93zHDyHqbVLP6mNk0Z/n8UxqgXldG8r7g/LFlWZ
	Ba9RPcIM0j3dLxcHvP5Fjc1hwRBecDwstXgDRhgSoO+V2o8OrfJ6TI6pzzoFDCFcyWlMkuJkDLY
	qgBViccY8fOBR9X1p+Rl8VINc9Cf1lIDe4flUQz5fS41I45nv5jGqzd99HJmE5uBOn3cWWzGB4a
	q0nWHQK6KtMmOICRNo1cjjSLXMVUvm5BUaeN/YShXpkfvem+PcpWMK7qpcV2kuXKc4QyjWToggQ
	tPHn2CeLhfEgknibFjoGFTMTO8+mTsyVPoJesROL695eld9JBtQGhHP8vauoCQBfHzpQcNprjxa
	s18tlOP+ztryBDQpqBjS6++0WW+D3vCBSXlhdR7Ad88cyBcvA1Z/zJEoXGCKyQsViXJ2D2GVg7l
	z1KDvaJ6VgW5N6awkmFiY=
X-Received: by 2002:a05:6a00:4219:b0:8df:f722:c19c with SMTP id d2e1a72fcca58-8f274e0dafdmr6660142b3a.57.1798091841008;
        Wed, 23 Dec 2026 21:57:21 -0800 (PST)
X-Received: by 2002:a05:6a00:4219:b0:8df:f722:c19c with SMTP id d2e1a72fcca58-8f274e0dafdmr6660099b3a.57.1798091840418;
        Wed, 23 Dec 2026 21:57:20 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm12490778b3a.21.2026.12.23.21.57.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:57:20 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Subject: [PATCH v4 00/25] drm/msm/dcp: Add Qualcomm DCP display support
Date: Thu, 24 Dec 2026 11:27:00 +0530
Message-Id: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIACy0LGsC/y2Ny64CIRAFf2XC+pIA8hjmV4yLpul28EYdYTQmx
 n8XH8tK6tR5iEa1UBPT8BCVbqWV86mD/RsEznDakyy5szDKeG20lYc20/8MVWZc5M1KlckBhE1
 QHkVfLZW43D/F7e7L7ZoOhOs78zMqXa79av1qYoEV5340DUTI2XtwLo1sUkiGMeTg86gdAyIoO
 8as1LuToJHE8/FY1mlIkTw5Y73D6INOrJTfaKushsgjZ2dC4Ji02D2fL9iiQwv1AAAA
X-Change-ID: 20261214-jshekhar-dcp-v4-0de5aa73706c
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
        iommu@lists.linux.dev,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091829; l=12207;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=l4hx+HUF1Q9ZccMJYMxPtZoG0N7wmpZpoQJvxL3Nj0k=;
 b=PRJNwfsddZRTmrwLo6i2LC6JdnKogjEWUnH/SvpX984l3M9B9rsXFucZNPXdtqtuF9OjBs9K6
 RDFSRFfQuH0B0oNfCW9jxa6wQLRSCVMRRiR9fZm3Xw4mKKgITUBVH8Y
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-GUID: IEfLgEUzfyee2PDMc0t-LspgTSaI_vdH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX/+0tWK3EttWQ
 ReGWE2sc8aMbp+hFLzV9+ERwnNhodB3xCBEgM7mfNf43mpXxkwCvnMHJaZHstZ9hFdmlfUVVDhY
 1AMrABjP0ppcSsyGyB7wMhZRzJZqCK4=
X-Authority-Analysis: v=2.4 cv=Q+NHcI2a c=1 sm=1 tr=0 ts=6b2cb442 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=bC-a23v3AAAA:8 a=20KFwNOVAAAA:8
 a=pGLkceISAAAA:8 a=SRrdq9N9AAAA:8 a=tVI0ZWmoAAAA:8 a=QyXUC8HyAAAA:8
 a=zd2uoN0lAAAA:8 a=tA7aZXjiAAAA:8 a=7CQSdrXTAAAA:8 a=hD80L64hAAAA:8
 a=e5mUnYsNAAAA:8 a=KKAkSRfTAAAA:8 a=gt-p2393iOkd2VtRUM4A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=zc0IvFSfCIW2DFIPzwfm:22 a=FO4_E8m0qiDe52t0p3_H:22
 a=-BPWgnxRz2uhmvdm1NTO:22 a=kIIFJ0VLUOy1gFZzwZHL:22 a=a-qgeE7W1pNrGK8U0ZQC:22
 a=Vxmtnl_E_bksehYqCbjh:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: IEfLgEUzfyee2PDMc0t-LspgTSaI_vdH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX/mMsBF6V2UdN
 PRhh+q7IkD4m37wjc+0BPaZG91zFssOwi+evHAkZnuRuMezD1+cUw9rgcVmqRvS3csinsGDpfN7
 uJpuMhbeZwhuvIhrSYR72LfX67mlSP3ww1F28Ki++OMDtU5iUYGr7wUBbPYbHKkWujgA/H7sbla
 4tcb2qUoUl1e433bpe5ExEh/EFaTPw2U1Etta7kBoQl+4eCtMX0upXpJ5+g8U9yJgj6Vhcj9dIX
 qa0BKuyZiU8o3KaHyOwV1aLHzjBpviriOrMJ232rGudh25ZQBsaZEvyLHySFqVK6kKB+oW9mCo7
 lkHs9/rekXxbFgAjFf1urBlgqPNq6TU8AfzwSF21TyysaTAjeL5R2+k+vT2DQxAKED7a5ORlhMo
 Xe/pgkX1VuOr1fnU3TnMgx+mh27sS+X2l/BVxe+o6MLRLFSJYxd4SzmD20a8nz9Vp72Bs1eTYa1
 9noS2pN3ty2jS3i4UwA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 adultscore=0
 priorityscore=1501 phishscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240023

On Qualcomm platforms using the Display Co-Processor (DCP), firmware owns
and programs the display hardware. Linux cannot directly access the display
controller, DSI controller or PHY, display clocks, or pipeline registers.

This series adds a DCP display-function driver as an MSM DRM/KMS backend.
It discovers display capabilities through HFI over VirtIO and translates
DRM atomic operations into firmware commands, while preserving the existing
MSM DRM device and userspace interfaces.

The series adds:

- HFI protocol definitions, packet helpers, command and response handling,
  capability discovery, and asynchronous display-event processing.
- DRM planes, CRTCs, an encoder, a DSI host and bridge, and KMS integration
  for firmware-owned display resources.
- HFI-based DSI mode validation, display power and session management,
  bridge configuration, and DCS transfers.
- A DCP VirtIO function driver that carries HFI traffic over VirtIO queues
  and handles the display function's DMA and IOMMU requirements.
- A DCP power provider for IPCC notifications and power-domain sequencing.
  It creates the virtio-mmio child after power setup.
- Device-tree bindings and Hawi device-tree support for the DCP display
  function, framebuffer IOMMU context, and DSI connections.

The series uses the generic virtio-mmio transport instead of a separate
Qualcomm-specific host-transport series. The DCP power provider handles IPCC
power notifications and power-domain sequencing before creating the
virtio-mmio device. The DCP function driver initializes HFI, discovers
firmware resources, and registers the display backend with MSM DRM.

DCP is integrated as an MSM KMS backend rather than a separate DRM device.
Firmware reports the available display resources and owns the display
pipeline. Linux retains standard DRM/KMS atomic, framebuffer, bridge, and
event handling. Firmware delivers display events over HFI, so the display
backend does not require a host-visible display IRQ.

The initial implementation supports the DSI output described below.
Split-pipe, multirect, cursor-pipe, partial-update, DisplayPort, and
writeback support are deferred.

Testing/Validation:
 - Platform: Qualcomm Hawi MTP with an NT37801 DSC command-mode panel:
 - Display console screen comes up after kernel boots.
 - Panel initialization and DCS transfers complete successfully.
 - Suspend/resume works.
 - modetest -M msm-kms -s 36:#0 -v runs at 120 fps.

Device-tree topology
====================

qcom,dcp-power
  └── virtio@N (virtio,mmio; power-domains = <&dcp>)
        └── display-subsystem (virtio,device34)
              ├── framebuffer IOMMU context
              ├── port@N ──────────────────> downstream display endpoint
              └── dsi@N ───────────────────> DSI peripheral

The INTF graph endpoint connects directly to the downstream display
endpoint. Firmware-internal paths, including the INTF-to-DSI connection,
are discovered and managed by firmware rather than described in DT.

Runtime architecture
====================

Linux DRM/KMS
  └── MSM DCP KMS backend
        ├── planes, CRTCs, encoder, and DSI bridge
        └── HFI command and event handling
              │
              │ VirtIO queues
              ▼
        VirtIO core / DCP function driver
              │
              ▼
        generic virtio-mmio device
              │
              ▼
        DCP firmware
          ├── display pipeline and resources
          ├── DSI controller and PHY
          └── display clocks

Probe and initialization
========================

DCP power provider initializes IPCC notification and power sequencing
  │
  ▼
Provider creates the virtio-mmio child
  │
  ▼
VirtIO core binds the DCP function driver
  │
  ▼
Initialize HFI queues, send DEVICE_INIT, and query capabilities
  │
  ▼
Register the MSM DRM/KMS backend

The VPU IOMMU series provides IOVA handling required for firmware-visible
DMA mappings:
https://lore.kernel.org/all/20260926-vpu_iommu_iova_handling-v5-4-0322ca5dc10c@oss.qualcomm.com/

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
Changes in v4:
 - Use generic virtio-mmio instead of a separate Qualcomm-specific
   host-transport series; add an in-series DCP power provider for IPCC
   notifications, power-domain sequencing, and virtio-mmio device creation.
 - Update the Hawi DTS with the DCP power provider, virtio-mmio device,
   display function topology, and panel connection.
 - Register MSM DRM private data through devres and use the exported GPU
   component-matching helper for the DCP backend.
 - Split the DT binding updates into separate DCP display and VirtIO-MMIO
   patches.

Link to v1:
https://patch.msgid.link/20261015-jshekhar-drm-msm-dcp-v1-v1-0-48aad0fe4f72@oss.qualcomm.com

Link to v2:
https://lore.kernel.org/dri-devel/20261026-jshekhar-dcp-hlos-v2-0-7cf014efdee1@oss.qualcomm.com/

Link to v3:
https://lore.kernel.org/all/20261126-jshekhar-v3-dcp-v3-0-f1e9d7505039@oss.qualcomm.com/

To: "Michael S. Tsirkin" <mst@redhat.com>
To: Jason Wang <jasowangio@gmail.com>
To: Eugenio Pérez <eperezma@redhat.com>
To: Xuan Zhuo <xuanzhuo@linux.alibaba.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>
To: Dmitry Baryshkov <lumag@kernel.org>
To: Abhinav Kumar <abhinav.kumar@linux.dev>
To: Jessica Zhang <jesszhan0024@gmail.com>
To: Sean Paul <sean@poorly.run>
To: Marijn Suijten <marijn.suijten@somainline.org>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
To: Maxime Ripard <mripard@kernel.org>
To: Thomas Zimmermann <tzimmermann@suse.de>
To: David Airlie <airlied@gmail.com>
To: Simona Vetter <simona@ffwll.ch>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
To: Jean-Philippe Brucker <jpb@kernel.org>
To: Sumit Semwal <sumits@kernel.org>
To: Christian König <christian.koenig@amd.com>
To: Philipp Stanner <phasta@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: "Joerg Roedel (AMD)" <joro@8bytes.org>
To: Will Deacon <will@kernel.org>
To: Robin Murphy <robin.murphy@arm.com>
To: Saravana Kannan <saravanak@kernel.org>
To: Marek Szyprowski <m.szyprowski@samsung.com>
Cc: virtualization@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-media@vger.kernel.org
Cc: linaro-mm-sig@lists.linaro.org
Cc: iommu@lists.linux.dev

---
Jayant Shekhar (25):
      virtio: Add vendor-specific device ID
      dt-bindings: virtio: mmio: add optional power-domains and iommu-ranges
      dt-bindings: display: msm: Add Qualcomm DCP
      drm/msm/dcp: Add HFI packet helpers
      drm/msm/dcp: Add HFI device definitions
      drm/msm/dcp: Add HFI display definitions
      drm/msm/dcp: Add HFI panel definitions
      drm/msm/dcp: Add HFI VirtIO transport
      drm/msm/dcp: Handle asynchronous HFI responses
      drm/msm/dcp: Add generic HFI display commands
      drm/msm/dcp: Add HFI DSI and panel commands
      drm/msm/dcp: Add DCP CRTCs
      drm/msm/dcp: Add DCP planes
      drm/msm/dcp: Route HFI display events
      drm/msm/dcp: Add DCP encoder
      drm/msm/dcp: Add DCP DSI host and panel support
      drm/msm/dcp: Integrate the DSI bridge with KMS
      drm/msm/dcp: Register DCP display pipeline
      drm/msm: Export GPU component matching helper
      drm/msm: Register DRM private data through devres
      drm/msm/dcp: Add DCP power provider
      drm/msm/dcp: Add DCP VirtIO driver
      drm/msm: Support KMS backends without a display IRQ
      drm/msm: Register the DCP backend
      arm64: dts: qcom: hawi: Add DCP support

 .../bindings/display/msm/qcom,dcp-power.yaml       |  115 ++
 .../devicetree/bindings/display/msm/qcom,dcp.yaml  |  177 +++
 Documentation/devicetree/bindings/virtio/mmio.yaml |   13 +
 arch/arm64/boot/dts/qcom/hawi-mtp.dts              |  108 ++
 arch/arm64/boot/dts/qcom/hawi.dtsi                 |   54 +
 drivers/gpu/drm/msm/Kconfig                        |   25 +
 drivers/gpu/drm/msm/Makefile                       |   21 +
 drivers/gpu/drm/msm/dcp/dcp_crtc.c                 |  744 +++++++++++++
 drivers/gpu/drm/msm/dcp/dcp_crtc.h                 |   87 ++
 drivers/gpu/drm/msm/dcp/dcp_dpu_kms.c              |  721 ++++++++++++
 drivers/gpu/drm/msm/dcp/dcp_dpu_kms.h              |   60 +
 drivers/gpu/drm/msm/dcp/dcp_drv.c                  |  215 ++++
 drivers/gpu/drm/msm/dcp/dcp_drv.h                  |   43 +
 drivers/gpu/drm/msm/dcp/dcp_dsi_bridge.c           |  978 ++++++++++++++++
 drivers/gpu/drm/msm/dcp/dcp_dsi_bridge.h           |   73 ++
 drivers/gpu/drm/msm/dcp/dcp_dsi_config.h           |   72 ++
 drivers/gpu/drm/msm/dcp/dcp_encoder.c              |   29 +
 drivers/gpu/drm/msm/dcp/dcp_encoder.h              |   16 +
 drivers/gpu/drm/msm/dcp/dcp_hfi.h                  |  263 +++++
 drivers/gpu/drm/msm/dcp/dcp_hfi_core.c             | 1174 ++++++++++++++++++++
 drivers/gpu/drm/msm/dcp/dcp_hfi_crtc.c             |  169 +++
 drivers/gpu/drm/msm/dcp/dcp_hfi_dsi.c              |  166 +++
 drivers/gpu/drm/msm/dcp/dcp_hfi_dsi_config.c       |  633 +++++++++++
 drivers/gpu/drm/msm/dcp/dcp_hfi_encoder.c          |   60 +
 drivers/gpu/drm/msm/dcp/dcp_hfi_kms.c              |  325 ++++++
 drivers/gpu/drm/msm/dcp/dcp_hfi_plane.c            |   63 ++
 drivers/gpu/drm/msm/dcp/dcp_hfi_priv.h             |   47 +
 drivers/gpu/drm/msm/dcp/dcp_plane.c                | 1042 +++++++++++++++++
 drivers/gpu/drm/msm/dcp/dcp_plane.h                |   36 +
 drivers/gpu/drm/msm/dcp/dcp_plane_state.h          |   37 +
 drivers/gpu/drm/msm/dcp/dcp_power.c                |  358 ++++++
 drivers/gpu/drm/msm/dcp/dcp_power.h                |   17 +
 drivers/gpu/drm/msm/dcp/dcp_virtio.c               |  325 ++++++
 drivers/gpu/drm/msm/dcp/dcp_virtio.h               |   12 +
 drivers/gpu/drm/msm/dcp/hfi/hfi_commands_device.h  |   78 ++
 drivers/gpu/drm/msm/dcp/hfi/hfi_commands_display.h |  105 ++
 .../drm/msm/dcp/hfi/hfi_commands_display_events.h  |   90 ++
 drivers/gpu/drm/msm/dcp/hfi/hfi_commands_panel.h   |   27 +
 drivers/gpu/drm/msm/dcp/hfi/hfi_defs_common.h      |  182 +++
 drivers/gpu/drm/msm/dcp/hfi/hfi_defs_device.h      |   61 +
 drivers/gpu/drm/msm/dcp/hfi/hfi_defs_display.h     |  464 ++++++++
 .../gpu/drm/msm/dcp/hfi/hfi_defs_display_color.h   |  247 ++++
 drivers/gpu/drm/msm/dcp/hfi/hfi_defs_panel.h       |  287 +++++
 .../gpu/drm/msm/dcp/hfi/hfi_pack_unpack_common.h   |   79 ++
 drivers/gpu/drm/msm/dcp/hfi/hfi_packer.c           |  106 ++
 drivers/gpu/drm/msm/dcp/hfi/hfi_packer.h           |   65 ++
 drivers/gpu/drm/msm/dcp/hfi/hfi_packet.h           |   76 ++
 .../gpu/drm/msm/dcp/hfi/hfi_properties_device.h    |  102 ++
 .../gpu/drm/msm/dcp/hfi/hfi_properties_display.h   |  480 ++++++++
 drivers/gpu/drm/msm/dcp/hfi/hfi_properties_panel.h |  198 ++++
 drivers/gpu/drm/msm/dcp/hfi/hfi_unpacker.c         |  157 +++
 drivers/gpu/drm/msm/dcp/hfi/hfi_unpacker.h         |   77 ++
 drivers/gpu/drm/msm/dcp/hfi/hfi_utils.c            |   62 ++
 drivers/gpu/drm/msm/dcp/hfi/hfi_utils.h            |   56 +
 drivers/gpu/drm/msm/msm_drv.c                      |   28 +-
 drivers/gpu/drm/msm/msm_drv.h                      |   12 +
 drivers/gpu/drm/msm/msm_kms.c                      |    2 +-
 include/uapi/linux/virtio_ids.h                    |    1 +
 58 files changed, 11312 insertions(+), 8 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261214-jshekhar-dcp-v4-0de5aa73706c
prerequisite-patch-id: eecfd66a55b8f2b7b2fc7d76d815facca0489d00

Best regards,
--  
Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

