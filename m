Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798144313;
	b=F9zHLb0h3m/aP+7mEDFlGSiPs+m5CjG87Tcblcmmu6iLvgMFt/j7mUvGP/jP1iTcabRT
	 m1ATmwPGXi5G8hhhkIYEHZYokEKAl73I2mDHvTgHCUdKx+Zt8nRNP+DqkCvhCQ6PjqHAC
	 upcb4Sd87wr4H8TYrzFGLPSMWtlGDgudCdmIJQ4gAYXiDRqrLB8KTqddw6zBEX+OaJ1RX
	 kSsrAHCKrmhDVus4AsFp2N/y/r3QhcwawjgmJBy6YXZtHhpMkh8s1ox39EeScH3VEU+Ba
	 bi+bWIwaPMaDcGHEu2BvC6wJyfUzuqJ7waMjhXzDlDOyJPQZ6jaNdcbwK+dwdfb0TMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798144313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=1FP/ipJu0lYQCtKuuisE53i+zq95Knn0ppZNgufgpnw=;
	b=ZPtuamJa0xo4oc6XohG1Qsrf6Gb768JamcVFtf9kzHiEtq8Rjmz1MAWuGbMjEBFNyFGp
	 UrgeGNwRgp3ioDqYOwSVfgzKHjKIlaX9OuiwyXXrFXdDLoHV0CPrF+N767BjLMiXjm8vJ
	 WC9jRavjxFiGBCVEpIWscqXXgwg3gU6L5Tu2YN3l3LxI69koVs/MPcWgkuoAm0lkBPIcD
	 auS7AKaUe6OQOlf1Qt7vhKCtBED0mwT1VmgODI+XvX1iZmSgza/4k6YE3DNOtavfmDAbf
	 66hBsVkYsPmw3nsPWzXynQMW8RvggKS/Xm4AT799VwOxqaQhfUz0lMid4krmHuvYqRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tjJJOG20;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0F1F606A31A
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 20:31:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0F1F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tjJJOG20
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f7726a6457so15826435ad.2
        for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 12:31:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798144312; x=1798749112; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1FP/ipJu0lYQCtKuuisE53i+zq95Knn0ppZNgufgpnw=;
        b=tjJJOG20bfksErT8MZSalF059qqpG9ddz6o9mgDGCM5LkoXjzCIZ1m965ftXEwEwRH
         W3OkkSz1Xjr3K/Zn7x9t8X6M4NFUfjOoIUACHhFs/Dd+sO6l0Hwe/i9olRA1XG+d+7C7
         5X46s6gdjuupYBclK+WNXa2GPwivn253p7qnGt51zVWTn0qiVmm/uEA2PiTckkYtQl1F
         wqkKAiBWzTYVXfcRdSrVckyRY8MiXRLS8UFbV0dx3IjKh+WT1gPgRkERMJAxIVOsRxFt
         WO8KYQUCB1LjlIFLptAANkhserQm91q626jkFLnbSC3e9b5WI14+zJXZHueEdPJ65bF2
         TAYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798144312; x=1798749112;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1FP/ipJu0lYQCtKuuisE53i+zq95Knn0ppZNgufgpnw=;
        b=uiqlWRwy6/+icFGCzwf9ZQBs0ozLNCG/EOPB+tNCrUu8LjNMsNXf51iHmKZhlfH0ss
         H/qr4MscjhhY68mqB5z8wJMx191l5thJJpn8jRTY1uDrRNHMNq0OdtugoEf8RpHHvrwZ
         fw2HcgCVgpjkxbin/eAldi1dJdQPZOOlrpyzURCG/vMKiO7UZT/PV6qUfc/Gwu3z3d1y
         dSbvs6DrUEoA1HP1MkEd9Nf62w3mD2MzgihBNRXk0oxd/VDXVTqbpYVtbnr78V95140K
         68ivTUr3vpL2JifjFnrRLuMlo60tIr0thNAY4j/FWnzRwnQcP7kxjfph6YBOTaxcv1e4
         F6lQ==
X-Forwarded-Encrypted: i=1; AL+hErE6foXzsHPF5KHI9FNe1STrDsYeyUFFZRx1C0APvSrsOEYyWOHrYVETlEAia7Ng6WYo706DnA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHLR3IqXMrDTzKu5y3fmpqcMrmXbTyR9W+gTgAw1MuWL2A9dlfo
	093gQKqNJtfbQhFg31Sbb3/JeF2neKiv/Kj2NJX8DQSSerP3D080ymfW
X-Gm-Gg: AZFdTZcdyG5kGf5Bk8MCbAeVDLAp9L1MaFj/qiSRAVBIQ5uy/t5MR+1DfbSf9okvms8
	VlmnNV+FOWIhapo82gh10UwQgWXhNt0MmnEhBKkhW/Ep5QvIJepEy/0mOntvAaIat/UdE7qQIbF
	CIS/swP7amG7Z2yr85Vf3JCNW9qWKAd/kpI4ak7WdYDwesoCXX2K1626U3Ovt8I7Bdd43PoZLim
	M3LEqdGhU4h+7u4JmsKi0Wo59yVfXR3NuUKtyQgNi7cFr/LdXu6Nc4B9OtKIE+NewDzzDOy03TT
	jAIJx0sw3ZWI1876sqfzCYkHzfBpivfsXtxSu5hTs/SY1DC1sgmN47fmjV383jP11r/XrebxqMh
	vuczvUhEW+boVpv+RMDfVyisWAqSoJu4+n5xQnNUgXVY/QuEymdi6b2CdHCYQt6J8PICrOpSPXi
	vRcWcbaMIrsMy4MJ2iHlNVUYMY6zuf0jQKosZ4rlIBA7WlPE9/NDVBHsiH+E9tY7Ywah+0ZWWe+
	5pprQb1qycN13Omg+coMS2qsw1qhwYJsXe6lNOg/Dr9MIWPC3yRYJT38crPkihdeiNhDmqez9wt
	7ARJGr1Ls+DzQZosRvMpBH5YhQ0UyPCoIGGxGcZCm1yJhcCgis5rIaVDhQorUhhoBZ6QGsEpCjE
	ZjqgTyzWZ+wyg+c9BhZblYjIV1e5ijWujZsJu6/6h
X-Received: by 2002:a17:902:c952:b0:2f7:41d6:23ae with SMTP id d9443c01a7336-2f7722cbc25mr88630635ad.29.1798144312006;
        Thu, 24 Dec 2026 12:31:52 -0800 (PST)
Received: from localhost (32.16.125.34.bc.googleusercontent.com. [34.125.16.32])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f594cb6e6fsm119788605ad.30.2026.12.24.12.31.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 12:31:51 -0800 (PST)
From: Chia-I Wu <olvaffe@gmail.com>
Subject: [PATCH 0/3] remoteproc: use identity mapping for Q6V5 on x1
 googlebooks
Date: Thu, 24 Dec 2026 12:31:40 -0800
Message-Id: <20261224-mica-adsp-v1-0-798e8b7f7390@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIACyBLWsC/yXM3wpAMBSA8VfRubaaWbO8ilzMHBzlTztIybsbL
 n/19V3AGAgZyuSCgAcxLXNElibgBzf3KKiNBiWVyZTUYiLvhGt5FbnVVhurTJFLiP0asKPze1X
 1b96bEf32DuC+H5X30MNtAAAA
X-Change-ID: 20261204-mica-adsp-384846826730
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-remoteproc@vger.kernel.org, 
 Chia-I Wu <olvaffe@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1094; i=olvaffe@gmail.com;
 h=from:subject:message-id; bh=XuytmCntHX5Za/ciQuhREz2/MiQWMM3KG8ygZRq5Yic=;
 b=owGbwMvMwCV2uuv6dHcvAWnG02pJDNm6jSbX/le1KVrtu76JS/zQBJOZIftOlbJNnSfS75B01
 eWb24GsjlIWBjEuBlkxRZadSp+/BmYUXr4j3LgOZg4rE8gQBi5OAZiI93qGv+KNd196pVtWH9wx
 /XbTmlemG22yk8W/nDi1Kd1s1XLzmA6G/96zf209IdJ6arFof84RqWBR+WfcjBG970862/qeCO7
 xYAYA
X-Developer-Key: i=olvaffe@gmail.com; a=openpgp;
 fpr=8C8F791802BBB330399230F27CB6CD58BE1B6831

X1 Googlebooks boot the kernel in EL2 but the FW lacks
QCOM_SCM_PIL_PAS_GET_RSCTABLE support. We have no choice but to use
identity mapping for Q6V5.

This is the main quirk required for X1 Googlebooks to work with upstream
kernel. A working branch for Dell XPS Googlebook can be found at
https://gitlab.freedesktop.org/olv/kernel/-/commits/mica.

Signed-off-by: Chia-I Wu <olvaffe@gmail.com>
---
Chia-I Wu (3):
      firmware: qcom: scm: add qcom_scm_is_pas_get_rsc_table_available
      iommu/arm-smmu-qcom: use identity mapping for X1E Q6V5 in EL2
      remoteproc: qcom_q6v5_pas: decouple has_iommu and use_tzmem

 drivers/firmware/qcom/qcom_scm.c           | 13 +++++++++++++
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 16 +++++++++++++---
 drivers/remoteproc/qcom_q6v5_pas.c         | 17 +++++++++++++++--
 include/linux/firmware/qcom/qcom_scm.h     |  1 +
 4 files changed, 42 insertions(+), 5 deletions(-)
---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261204-mica-adsp-384846826730

Best regards,
--  
Chia-I Wu <olvaffe@gmail.com>

