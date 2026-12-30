Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611196;
	b=oHUvH/GTkbPgVTO33MLrBxlOF6PnEV31dQ0QjRyluJnUppVdCVOiMvd66soFSGbygdj3
	 gxxWeY8Okn5I9fq06KtC3AEtktyV59lVxFkwow2QYQY7H2EOETtXeriIPicZUL9I1S4GG
	 ftFEgnd7GsICDXWIaH7Wm300DHV0vgOsyFpqY/FPQb9XLtmVNe7Tx50spuNB7lJhcmOpK
	 YF+3yOf8pIDCxACw3YG+9FgsO86OJT56eUww/KBeavcdTCen4ZSis3CiAlkxyiCrcZQfr
	 1TAIoriY0XfEz0NCtNV/4B/vvT2IB3r3PmVZBXr8ag5mgTzvZwQ31sY1LDvwbu4LU9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611196;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=n3n9IJKXUjCK/FZ/rTdm1QcxxbMJBnwwGB3G2dnx+pw=;
	b=CDwIoXeZrtYc4GPzjwkQfJJtd9qlzZ7RYa0JoQe+0GVy8DUFYX3o4QeCXa3iq9mGyC/j
	 TN+rfVNIoFu4OrU/dJABSPuZpHDxjJMehNoVQ+Ib9Q3xIMf2YIM6UQD5wQ8cUCOBR6rXN
	 DxOvcTW6tUPQkggzB0ORQKh387vjQNFcSs06z0FLyy9T4Tgy013AOmnnhDj8Fd9en+dti
	 zPdvz6oGziV4xuSBzSUerUbw5qY1N9HoOM9U0EmbsLHa0nD14kWbQgSRZI8eSPKaBdoru
	 v+N9Mi5QitY1varOG/fOT+SliqiJ3wjAsLceq5yTfaYuNEnRR/WWgCyg8DDbA5Hh5Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cJrBuRJD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UCLWPB8K;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 450F5606A683
	for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 06:13:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 450F5606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cJrBuRJD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UCLWPB8K
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNbT443092522
	for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 06:13:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	n3n9IJKXUjCK/FZ/rTdm1QcxxbMJBnwwGB3G2dnx+pw=; b=cJrBuRJDVJmL+y4K
	6up4RRsgxZ8BmlQ1Qr9JHTJUeLl2dthjdAZ5DNdmHq6ZfJBAsBTKUtGmQCaWN0QJ
	hJpay01rSwI/I4eu4BPDlFl6VATQt+Dx7KwauOVl2ONSO4OKWISgv9OE+wSmxCsN
	e1u+GGEqrVpMOlSnxHoK0nakc8Q+b97kiVbOPj8BJF28zHxu5eg1mrexS7zu/eTr
	tYWoUm+Fgzd9yxy+x0PARKITcKNjfXUbnheGyI+UVJ+IXVsreataZ7MbbS4Aj1oz
	0uWNIQrvR0BwuGaiEGxPQWbROpBcX4wBXANIMQOzxW7EisbnZBgpiCh1tbUC6IgB
	F8tllw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvmawh8s1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 06:13:15 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bba327a527so9450576a91.3
        for <iommu@lists.linux.dev>; Tue, 29 Dec 2026 22:13:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798611194; x=1799215994; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n3n9IJKXUjCK/FZ/rTdm1QcxxbMJBnwwGB3G2dnx+pw=;
        b=UCLWPB8Kbed8ScZwIToEtYhyQ8Di/ReM1SOkRjuQIp4Ueh9WhJdZ9STGpsUhlDe5DN
         wyKFIod06Hhi8WbDyv2b6DZ6bOqCaxuwnlOgVk2OwMOnHzr3AfmRCJKiyOavqIztnrAj
         3/naRK5VKGJCSCbSSX4vRseY2YCKs9O6z0SDSYpFeq3N4/v4lD6jeVsYpqhaTUj06FSS
         /avSHA460uvCSQAZWCrLR58xX44d20YFPYG3rGB328dOGv24ZgdU4bXmRnbk3tNgrXl9
         fCti+EjA2YqMzFtVCuRH3nirhHPZGYYzpML6I+PJFuKLy2FHH2P9ki9vL+u68sJAhqAu
         fcnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611194; x=1799215994;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n3n9IJKXUjCK/FZ/rTdm1QcxxbMJBnwwGB3G2dnx+pw=;
        b=BWhjapbZhyAWBZbNgFdmvbb2d52kLZn18C8LNVK6tHeiyMUA+oz3SwuOs3HNCLq0zL
         UgyUmAC591UPr7VxqRRgcdl1eu7nycXmspBMcNiAuDn0SYbBgSJ7Q4P8u3+09uQQUzwX
         Lpt79GUv1O/8yINXbeJLKKmQos+TDVJbqlZPbRTMihqrSjCzYFfWxXwQfY1IJa7x5DJ2
         o8Wl7+y4iwd/XHjssMC74avUaUIZiS4pvOCnaurPO4e0YP84qmhiYNwgkQ4OWDypSERP
         j+zk0uzX8yG1gPSIxxgmuTnGeJdDNPhjklk5I092Dmb9JrCQtVif35r8Fup+xPsFgSpT
         VbFg==
X-Forwarded-Encrypted: i=1; AL+hErF4CLxyK4tvjXsSSBLKAMoRoPBeVmFIE/VF/3qpPB0m5ClvzSNe2PT++KyJFBBZgXyuYwkzNg==@lists.linux.dev
X-Gm-Message-State: AB4q+uE0ZiaO51eBn1NoazbTqZyDNRzzsW0n5pqph/V8WZC0Egl43mwg
	NZ3zyDzto/uxm4y0Aft/+lnu36ThTB1tvD/+CRq4QbeSgnShqJsQMYmheLDCIbsNQ7whwSFE7kc
	yGJhnCVy443o3I70Cf34CqH4KaKyCkiDD7ytLql+GMDh4Srzfqsml7s0j2Q==
X-Gm-Gg: AZFdTZd/pQ8wE1O2eZBEg79FKEgFV8ErQF15EYYEz4kO5ISpqxGnXDnlHl9PioNgtVh
	ZYhI8kQ/BPz0jxee9xg7sypJNo3gmbAC20D4g4pH5Fx9xtRfag2xBYxmH+uP+yL5z65Zb/IExXp
	l6GRL5Wj4/kXnJO3d9li6GS2c0GHq6ut9biQ9HLo5+Gzq9Ie6H1E1zh8DnBfsdzIH77aVILYwC3
	8/JPGYa71iIdgkhqvF+XDpn1N1+TkN0I/S6Mtao9CnAhE3Q4gObUEbEpGuUArkX3roVR+YtbGm1
	qBWp/SbiasErBMi7eyrLkEIePh4d+2zpR8fjwAfmA9xy+HbyuBeDjp/BbvbnYZEUaPsRJ5qfDBD
	GUT6CBqqTeTzx25p8W6bx2EPGthHMvYsVU00lWFFErmtWTP6wtyR9fuRQpBVtIX8aWGD50zvSWD
	weHRYGJkKm8K9VaAO/ydo=
X-Received: by 2002:a17:90b:3941:b0:3bb:7f6e:138d with SMTP id 98e67ed59e1d1-3bbbb9d9b63mr19075147a91.59.1798611194278;
        Tue, 29 Dec 2026 22:13:14 -0800 (PST)
X-Received: by 2002:a17:90b:3941:b0:3bb:7f6e:138d with SMTP id 98e67ed59e1d1-3bbbb9d9b63mr19075123a91.59.1798611193781;
        Tue, 29 Dec 2026 22:13:13 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.13.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:13:13 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:36 +0530
Subject: [PATCH v5 02/25] dt-bindings: virtio: mmio: add iommu-ranges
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
Message-Id: <20261230-jshekhar-dcp-v4-v5-2-a036104d5bbf@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=1165;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=e0Id8PsYYzL03huoOapZ+iECthEFsk5wFvgXRljiNzw=;
 b=yREL+r/AHPrwac3bH8BciEkNSJnXegSL0pirr9ZoRhNtoDbW7FCmfR6HSvdU61EDOOhkgvjbJ
 8wWStl2N+r8CUlXyVBSGjZpB4uKlBFgdq7CHCS6LNIroxQ7Ayp54vyA
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-GUID: 4e6mutc3zvxTXU6gu18NBNjoRKXS11Bh
X-Proofpoint-ORIG-GUID: 4e6mutc3zvxTXU6gu18NBNjoRKXS11Bh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX5si11xqDElvM
 HSVyJNSiY84LKRG9GcTlRUw3onQzyvQqoosqQWku7UBbrOb6VYJxuWArL+FaxXWVQQqDMFgUMer
 +Cmzp72S2AqU+Cs/JOaJxVhI03kBt0Y=
X-Authority-Analysis: v=2.4 cv=I+/w19gg c=1 sm=1 tr=0 ts=6b34a0fb cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=IZW7KYpaKWbmseoJkFkA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX4k3MuSxT1cLY
 ZgQPFDn3+yg0ksVHSMF51bIySbTWOOOKmmsl2Qr5FjVJFJ7HmeDfBWi4pWM5S2tjaeblyd3nQfO
 y+CyJKfNHPz1mSAXjpQSroV2UPvmiB2+zYqmSezgeZHCp9ZpxGw+cWWiCGS00+KCkCRvH0u727c
 pzZR0tzAZBFZtBgboU5BaqBtMSAYeR/owiM1iXXNPSibbgYVbpI+EN8RqOfFzRnII5pj0udKrRm
 UnJhYgJBhb0/dDFhAPbG2grdo3Tq6RnHYRk5V+EL6nMt2biAQR3TdMeJ+Qw9mxsWuc5FxSVQxiQ
 QtbXMNn/t8s3yTIJ+VIvWat8cdsAR2i4L7PJNw4fDyQVLoVG6v/VPG59Yxd4aHxzyQnFsM2MeAx
 HIK5g1MATZ2RCIDWgmp86aDXnBNLO5mUy+LDQo56Ch9mo7EjwiztKxnG5W5BDlnUbgI5+IA9jLz
 IrW5dUm7IKvlXbpXuhg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0 phishscore=0
 lowpriorityscore=0 impostorscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300024

Document usable I/O virtual address ranges for VirtIO-MMIO devices
behind an IOMMU.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/virtio/mmio.yaml | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/Documentation/devicetree/bindings/virtio/mmio.yaml b/Documentation/devicetree/bindings/virtio/mmio.yaml
index 0aa8433f0a5e..3ecc2ba99cfd 100644
--- a/Documentation/devicetree/bindings/virtio/mmio.yaml
+++ b/Documentation/devicetree/bindings/virtio/mmio.yaml
@@ -33,6 +33,14 @@ properties:
     description: Required for devices making accesses thru an IOMMU.
     maxItems: 1
 
+  iommu-ranges:
+    $ref: /schemas/types.yaml#/definitions/uint32-matrix
+    description: |
+      Usable I/O virtual address ranges for the device. Each range is
+      encoded as an address followed by a size, using the parent bus's
+      #address-cells and #size-cells values. The address is translated
+      through the device tree bus hierarchy.
+
   wakeup-source:
     type: boolean
     description: Required for setting irq of a virtio_mmio device as wakeup source.

-- 
2.43.0

