Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798091865;
	b=Z19JlBlApxIvYmjuFcXh3yzvjMJadpaJx1d5RXufOJIZFfqZkFf3xUOaC71yLHvuP1Is
	 n9R4jjJeN65EQU8zCe6+hN767tWfCintqvu+h0H3JNF0NUnGpMxGT0MxH2tIBfDJza//W
	 1QtHpXkzdWWyGun1zDVeKhTVzqi7pr2Q+1BXCLFL+GHvpXsTzkAZKOCUBEPeXvk9pSDRp
	 wTmnIJi14UHhSLjKaB0OqK/FbhBdfvoXIv6yasdBIV+6MW6I42mluafMxaiAtYKfoc0++
	 B6GvznSjBYQgtxJh+Nyh1kjqNGAaJUKZcnzs1IyNldOiq3xLJYZ4TO990mtUw25swqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798091865;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cHVRoTlvd8RJnH3JMFSzCvqFGEiSMJ+/AbWsN1JfwUY=;
	b=MCrOB2uUIagUTiZ3BiC4IL9MlbpQ5KsF80Q8s+1a+x6w8edSTnFJW3nfkBCKf+S/nvf1
	 Jsg2rbwzvv4PP502v7MhT0jxykdH/ndfCCc+ME8QG2pEtyW7GhZXM11h1GHAzJbEm3DJ4
	 AKWeCwawE2ZM93Yc4mgP/G4SqK2tYQ7/rqfcn4v5VKekS2RxTZfWFrGOq7hYIAlEsG3qv
	 mXFGdglncHB02X25m++qq+3lKrBUTUIHbO4E2ZXf1fJC0/D+g4FWQov3Xaud3EMFDl8RX
	 y7d0Sm1z9slcXpD34+5zQ1OJFcg1yLY2q/dsksxVLgB2wCS1QgeKVahHkZO3CMB+GGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QNqcSiPq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E2IHHlSJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43366606A333
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 05:57:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43366606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QNqcSiPq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E2IHHlSJ
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5ShKY1470896
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 05:57:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cHVRoTlvd8RJnH3JMFSzCvqFGEiSMJ+/AbWsN1JfwUY=; b=QNqcSiPq8RaXGPUj
	n1tliBudGwwJtCxE/laPTRqgzUqoejlPK5u1p+wj6gxcKZiGL52RE201l1ZmRakM
	gOhUSQsGN4QTU0WAPF8zjjdLug21r6sXHR2Lud1FDpdqfDpwTm5XelJcFHG2Ekrf
	emceiCXe9nY6P7w1pHVxUWcb9K25dYr16X+zpLdNwSlq+q1jAxjjyg+pyS7s5isJ
	kdq9iaeB6ueoGi1tjBxZsHM0UXGDliZRkMTNPAifwJZnMyrf/06peLjhur8GdZj6
	NVeCXF4bNf085s1PcHuLjnCiIKunndmVCW1zp37mbzyBNk/tkEYMW9TcI4d06mUw
	gOnpvg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrrpd8tr9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 05:57:43 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e1b177df04so1899864b3a.0
        for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 21:57:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798091863; x=1798696663; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cHVRoTlvd8RJnH3JMFSzCvqFGEiSMJ+/AbWsN1JfwUY=;
        b=E2IHHlSJes7ZdfeDnHzqkE73oF84v1Q+I99yo2TgaUe9Eh+Ualb05iOrQrvom/ppyy
         TCwWiqAGSNfwZInHIDu68o/jem1q6KN2gtaZ0d/Ek3iVbNfZ6g+SQrPGR36imwSTbqp2
         d+F8Ytxz17TGKf3WQiE1ddKpqXnW5WeNCIB8RstYBSu5oiMkYzTdYlaLZJriH04dtInl
         wk8Zk+Y1Ui+Eeu9t/yC+sSYj9GtalQki3urYEg65SyF6IbcEbcE1YpKIbCUDnvOTeVIU
         lTDemw3Z188McjK4xCU7rx1hJGO4zvmm1mQUZ9hEzShx+EScdsRhowRhVOjOmckaP+sM
         cyfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798091863; x=1798696663;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cHVRoTlvd8RJnH3JMFSzCvqFGEiSMJ+/AbWsN1JfwUY=;
        b=g3EKwSCuu6mzih3ayPhahWiINvU/y8D4wUp6vBgMoSTze3ZgTD4welnV+HevuPiSXa
         AJoLNsKDGbTC4i7h8DFPhG9urwAfVlKogfwzpfXfGzfn7Ep63E1ZX5FgedPoMgpIO7qt
         oLpIFyiN2k1bOLPaIqCoymkYMfar0yM4j4xgoLnoTrtyzUFB0Q16cmhEsPT0Ea49JtG3
         aaJYe5w1Cn1wd2RChvdahKF3+X+umtY3qHBjx9cmPtjCN+1idmyFn9fuospsg73i9iGQ
         Hy1oszD0NIPSr9IGXf769sHVnjSOeZk6nNaQtruX4myEvEtpG4OXg3i/aKUVv2jLZUTA
         sHnw==
X-Forwarded-Encrypted: i=1; AL+hErFHpQdman8kIeXEmXN5yEX5gyf4WyJP+M3Stw1hQDmjZCq3lG47WdvdBcfNc8KTh/lVaR0reA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEI5ZXD0OxAOPiOl4PDWDfBrz3EU6ccsa2tPWgI+QSdL1Jzpo7R
	9o8EvvWbjrHQsAkQ/YkUU2jSFAUZM7Kz9U0BJ8lpyaSonUy1ubGaAu/ItKcdrfmZy3Dke6R2jph
	tRd71EnGplQ9yUUqJ7dVFe5hHuQRxjAPr5/VLH05naQXAtKhD1nd2/wI71A==
X-Gm-Gg: AZFdTZdzull/zF8hGNIKnESl/LiH5xC9P7aXjKx5xUbRFJ4fNx+ctYd+TIglNsBAU4F
	5iH608tGTHjv6QiqYR76FvQwR4oCCPYAGBPdJjnEM2jqBtaMo+pFRlBnX+wSDyHxDOk7Y4uFzJM
	7WLe8sl1ymbK0hEWuYfuIkZ5TTNrSIL9/rseicJzirO3RzAmbD9829HL+ny3BFYRQ4QqjIaJmE9
	cYIrxo5SWApRFSXHjbKAzHBMKjwzj98MtklCb6GrReLu9B2K4DfpghOCBeNyGl29GvN6slV1l0s
	vKEHncMmPRH2XrkPNaWb3GdqwjtAX35Lfu1Rj1DGuna52WgCyY4CnNCf8boZOQw7wV9KzcRzKYz
	GUXD1kMM2ZsVD614k3/aK/uXboQYsYOg5owThERgCJwkHB2g6pAlVGUHIac6x5GD26sjMiLko4/
	B5Urgncr5msooR7E4kc50=
X-Received: by 2002:a05:6a00:189a:b0:8f2:4125:192d with SMTP id d2e1a72fcca58-8f274dfcdb7mr6286431b3a.33.1798091862564;
        Wed, 23 Dec 2026 21:57:42 -0800 (PST)
X-Received: by 2002:a05:6a00:189a:b0:8f2:4125:192d with SMTP id d2e1a72fcca58-8f274dfcdb7mr6286383b3a.33.1798091862021;
        Wed, 23 Dec 2026 21:57:42 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm12490778b3a.21.2026.12.23.21.57.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:57:41 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 11:27:02 +0530
Subject: [PATCH v4 02/25] dt-bindings: virtio: mmio: add optional
 power-domains and iommu-ranges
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
Message-Id: <20261224-jshekhar-dcp-v4-v4-2-cc623f1deaa0@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091829; l=1393;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=AoAnXnxGGolysJoiIlDy99yRq1930JTTF0vTJ7Q8vBw=;
 b=bO5fXnfLqxb/QIqpsE98vUWkHAUfT1IDMnLvGfxL7mRxaZL+vLuhK+Lu3e6IJLaaIVKuhGifa
 qpRK+/j9ay3CXHMj6CbwYE3RyVCnykKQpqSjpbhnYl0TmEsDDp0BN1V
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-ORIG-GUID: kh9ET-hKj6nZbV-k6YKyC3hAZ3YYCIFU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX7DWDG5VL1Skv
 SP2E4wmWYZUxtq2iZF3uDOYJKHEfIq/ZRWE4tWHd4E0Ul6eL+Unl1Mca01Nz+itbKeEotcOOmp+
 +IisAObf+NrFcf8t7XK6+WuuSvQ23/kwuXJvjHdrC48lOvcd5coQ7oV7KxsLTn3rPMxJmGTNnh7
 JewFsZBUA7EOyBQGUK8GGRfLeHbSouu5gPWm2y75J45ulWZM9n6DDOqRE6W9cAAQGRgUXBzbDkD
 RZ0vHkgwNyOVm6i/QYqXFGp7S4WEbouUJjz17Li3WTSFapSkMvahqtrT/y4xh5MQywTwD5Ai6rY
 9n1TWwFJvhV0M8uwxdjVNpLjYAdHSaYmCZ0CYQvDikYdgSpx6pOz0dPOKT4EFxi9Dv2HkHLzRKP
 fYNfXrqePGPBWDDZNjMwAd/Ey4q75e7BWpjN/0ww0nJR9COEfoDV0pcfxZSC+3ijIgAD+rQ6cdr
 7o+lX1Tc416IgqaquQg==
X-Authority-Analysis: v=2.4 cv=ALtcAUhV c=1 sm=1 tr=0 ts=6b2cb457 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=x1HAkEAbD1Cq_DHxxPwA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX7hCWstb3gHyG
 /gXpPmkEDVRSJwsBLt4YkgP01sh32qCfPGkpNBSfCDoUIQRH/XT1766MjYu/LiJmBzImEhHRFVu
 NJqjfC7uVRucdS3ExpbLGKTz1jTvG+o=
X-Proofpoint-GUID: kh9ET-hKj6nZbV-k6YKyC3hAZ3YYCIFU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 malwarescore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240023

Document the optional power domain for accessing VirtIO-MMIO
registers and the optional IOVA ranges available to devices behind an
IOMMU.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/virtio/mmio.yaml | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/Documentation/devicetree/bindings/virtio/mmio.yaml b/Documentation/devicetree/bindings/virtio/mmio.yaml
index 0aa8433f0a5e..f71c8487a50c 100644
--- a/Documentation/devicetree/bindings/virtio/mmio.yaml
+++ b/Documentation/devicetree/bindings/virtio/mmio.yaml
@@ -33,6 +33,19 @@ properties:
     description: Required for devices making accesses thru an IOMMU.
     maxItems: 1
 
+  iommu-ranges:
+    $ref: /schemas/types.yaml#/definitions/uint32-array
+    description: |
+      Usable I/O virtual address ranges for the device. Each range is
+      encoded as an address followed by a size, using the parent bus's
+      #address-cells and #size-cells values. The address is translated
+      through the device tree bus hierarchy.
+
+  power-domains:
+    $ref: /schemas/types.yaml#/definitions/phandle-array
+    description:
+      Power domain required to access the VirtIO-MMIO registers.
+
   wakeup-source:
     type: boolean
     description: Required for setting irq of a virtio_mmio device as wakeup source.

-- 
2.43.0

