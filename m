Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798091853;
	b=s9DcVpQ6yezKK+5ypu4qnMR2QVxqZilJHBx1W7YXy8YxOPYqy4LSAw26AxIGPQzkTe54
	 LpcoCRTkE+6pZAQPOpFNHxJ3Q04DunTAPtEwWsM77rhAXNFWjz1XOTl1qRttjuykFJ2N3
	 oXlC0zyFBKQ1WSjkbQ5MPWShSC0z3dQWUpeQsijc1iDPQMEDHaafVPry1/ko1Rhw7Ko1H
	 UAPh9RaDzDAYkYukyevClpjxPtpgCQHBbyoPYp1ILPTPS/fmV+YDRkFp6bEnvAIDZkXju
	 8M361I4mLYSq2RaIfZxDYCqF70H5IfZSzseMVmQ9W0Qhpj2rjpSir6g0DvJKd1kqsww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798091853;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VRWFQMmfOhAdXsj6YFM6m5s/YKM/cmFaiuqWjca59kY=;
	b=UVKB/qmJ1rJUmynJNzaJAbsIaBnVOnM6FDtXcCGTS4m6NSgswOsMgdZRJ0sjY/kp1w2l
	 80TB9KnpITzpMPNQcmDvuQukAUFDxsdzQfRuKJUgkjpTTX+cdRjYwNlk1oYz2bokkqTaG
	 AWRWCsfdpY98oMmgBDKrBKXzqZ83ebA+kAxHQDJVkxKl61rM619ud6p7xzICrobY6Wndx
	 HJKgTAyqYerNtsg2Rl7caPwmMMlv0eimyotehiUJk3JL3TgUa1LjNzGD4SyuFB3G1GGyT
	 /k5kzB9ajGqs6QaKtVxrSs3TA3CCY2OuXl8YPcaF2UaeIRMzLwecPcTr9Zo9FCF/Y/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f8naPzHt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PAJsxijc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E20E606A31A
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 05:57:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E20E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f8naPzHt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PAJsxijc
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SOkW741339
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 05:57:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VRWFQMmfOhAdXsj6YFM6m5s/YKM/cmFaiuqWjca59kY=; b=f8naPzHt5idwRPmw
	U4ZBZNAATvKRYQvJHruDGHE4nEMS5RqtCRTpQ38bRn0QUDmrekGwDTZWczsuNfcK
	CpQbBeOHwpko6S57zbqBpHObjioQXRhbVPX4KUBbep1Ohow6NbAw/mMgunTN5AvN
	7BmyweFWav5tYd+pY12N86pYhVS6sLl7sE8IgBBLlVA5xWupxvRAg0jAPqVUgJQ1
	GQV+bdgAPaXfqtJbKaDvYUYydhZEkxuAlwPgV7Vg0G/8kl/yZP5qHuMvVcr3BLcD
	DFoKmtngCLnwJn5E8RsboBhf04v5j8yMLQQ2kHHSexbn/P6ryG6NLbk0yzEcTSXD
	Njk8Yw==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfxnjbp2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 05:57:32 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8f2299aeab4so1383979b3a.2
        for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 21:57:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798091852; x=1798696652; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VRWFQMmfOhAdXsj6YFM6m5s/YKM/cmFaiuqWjca59kY=;
        b=PAJsxijcM9ohLtFi3T7UgGDkZQif/FRNWcH/kjU0E2h4MTiQbXvymHTetW5tTQ3kgE
         fWToxHgSSWxC80sHJWtRGxvOYdCLz7j9bVujQb17xkXaU+C84s1Uiaw2ob7IZjnWp6iN
         Jo8HuLUDHOWpmWvXfABjaD5a8nSDtk8wRvGatlUq7R5PzJLAa2juKhLp6Fqx+HUBlRMe
         15wGs9+ujyRHv/+/KcZqKywhK9ouKZL9+/ZwiLIJS+vuZH73EtEW6mIVx9Xz6uLMLPjS
         oI+HhSl2/1z7GOKbG7rfHLw/HIylwy/JA/D9OL09Yocnk+yLFDKRuOVpfSRkoIXD29zp
         Yq0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798091852; x=1798696652;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VRWFQMmfOhAdXsj6YFM6m5s/YKM/cmFaiuqWjca59kY=;
        b=swsdBvHslh27cm4Yt31ebI1MjdtXHvII6jE4VhOrAD23jkcGXc/R53ZK7sMCsZiFTO
         KZqbjVWd+6pEY6On4mV0md9GlrFbfAVoopPiZPdxDzqqunc0xsFcUoA64b7PjyLx8S1I
         n9wnzacQaf3Fenh6ykHT/ETmHNXP2IfsRqYJPNWUsCHHtPz8pr/CSvdJxQKgSdsTpx5W
         jknCtudJ5Njojyqz348UFzY6oBti1S1X4O9SFeyq7ELxg38SvyZyA77TV6+yWtjrjbau
         kNoMOVqoyLXaLfs8PWWsyCUubnQYaxC6VkdlooWIgi+GTqlqV5cHlJjadjrE3x83Bz27
         S4fg==
X-Forwarded-Encrypted: i=1; AL+hErF9CnEV76a2NDdCul/7vaB/4VV5TwbOuo2HpKLhbgt7q6Aqh79kbn5qhUoOuPOkXaknaQku3A==@lists.linux.dev
X-Gm-Message-State: AB4q+uGZ1gMOFZMIujCtlthk+EHZ6GGS+murxnERHXVDvoEVi7x62eQQ
	EoEmNcA3RCMOOChQxn85UL8j88e3SBwsMRELAv4eGyh22W9417KVkewNUztDAqHEBSKcORd3jk/
	0Tn4plyH87T/aQ/RAgjLswxT1Du4tr5DETxh6Nq6P//F1qgDX62OCPWAdgw==
X-Gm-Gg: AZFdTZdIn1dicjN/LaYLIa8bT5O8sQVmPNpzlwVQHhcMddKqkhIxJoB/Ug9jAyjHr5V
	k+XaOX7/wqULl7arw4AgQnliB7MLniON07yc1MT2z4KDlmhqjsdl+6e/fzOkfmIyOT1WvfwoiCM
	rqt41197CUqfBxpR825e3MlYjXkKNJ7iui+MPVpExHq7aXSz4Btrlz0RAHoFxv1xI1MF4DHouiE
	W/pRIEtVxR9H+gPEA78s2AeTomMFT+942ZT8jOiOcc3AhtusFu/XpG0XNjRtv/qgFL7IbSWnz1S
	mlSQeveuYboQr8fcKq9JrNwfhDMNAkxhbzh7YvsJqi7VCBbYHTKjfRdFSEvmZjxu+obWCiZeFsm
	Tyozd0PkKSHirzsO5ISWWgDqlUkZHWAbQa9siEFlvKCRBjUgIGe+8mlZPFKYck3XXPJHElSGMFp
	OJeROmc2eCClhqFFkkwPQ=
X-Received: by 2002:a05:6a00:f8b:b0:8ef:1d06:75d2 with SMTP id d2e1a72fcca58-8f274dfbae4mr6193883b3a.47.1798091851737;
        Wed, 23 Dec 2026 21:57:31 -0800 (PST)
X-Received: by 2002:a05:6a00:f8b:b0:8ef:1d06:75d2 with SMTP id d2e1a72fcca58-8f274dfbae4mr6193843b3a.47.1798091851227;
        Wed, 23 Dec 2026 21:57:31 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm12490778b3a.21.2026.12.23.21.57.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:57:30 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 11:27:01 +0530
Subject: [PATCH v4 01/25] virtio: Add vendor-specific device ID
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
Message-Id: <20261224-jshekhar-dcp-v4-v4-1-cc623f1deaa0@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091829; l=1122;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=GarfczuQMc+vTCQFOwF20nMoLmGibGyTdxH8fgzaj4Y=;
 b=mjuTU8sOv7RxsoIPJv8wpKpTuPIOWobERPQEeiyXFB1hZL+Kjx3s1jMSaCH64qzBd2N15Y5dO
 X7QihErcitCDO0RToAs+lm2qHRD28YKx1DtOnOhgNE0YvI2Ng/Y+dfk
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-GUID: A_YbQtR_F4c5m0wMWHMwOCPP5hI2OdHC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX0qN7wXjb8h/y
 AwT38c78rNSxkWewMbhIPWUajXDopFghQranmFlwusMQaGs/D0kN/KcgndhUtkMDu6m9Klu80aa
 Ue0mcdxMTmqXiIFJXDvteF4sCGx16xVTLF7DSVeHjbWqOxNCs4Vq6Kvv69AQZ59ZLDwHvlgMnj6
 oUoCmWA07P3HwZedZnz2gsWkPzym6q/6oUnNdydb12+/r4qN7otqmP3KeSn5bD6kAzPQrxzetsw
 KEaVDlMW9xoUQ0RLyP1fks5d9Ti6od15BnjwJO6KDRkSMZ5h796NQw15OfZh/HIgz1LNCFHrsZO
 SEBdpyAMTRixByd4/G3YDKjRpr+aHDtr/ac33yQn5hh11SrQSy2GYBQqHetoSeH5WoJFhqUvk3b
 dxJasSeNAHPHtu7ejDc5VaiBYOsCdIlX7S8czCeGNCvZacJnYneaJ/MIA77q9hTfCVDwzj07QH6
 mDKOSowv8XTjI5y6pDg==
X-Proofpoint-ORIG-GUID: A_YbQtR_F4c5m0wMWHMwOCPP5hI2OdHC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX2U1pGWWLTUAJ
 NAl0cKiwXVpfqjF8VG+JrZMlmek7NA98tK9zU/muQubqcfg65Me8+vhFfWxHuCPhhrP19FEgl3Z
 txnkIW0g72JhPBEP+nygP/HH1npFGjE=
X-Authority-Analysis: v=2.4 cv=J4U/fwnS c=1 sm=1 tr=0 ts=6b2cb44c cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=Gva-buRrl8eeyeTSwpAA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240023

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

