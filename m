Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798133888;
	b=UJdwyTpmPRKVUaA21s2HAH1FBoX39Uu1FOS12XginIVv5h4u9urSxyCfjAbArFDmbtiR
	 usW4HndaWcqH2WlV9ceR6V7o5LS8rKvaZYku1WA+OKprEqd9sjVudw5TRirjoAfYrNCTr
	 HxvUaL5UPoapMK9s3QluF7DMpZGDUqOxoN/zfNvaG946NAB061kWOXrTu5GWvg12kPs6e
	 XMPwR21Nz2Q8PyaZJSjE4yONBTZWBFPi92ue/vxdpK/eTccKbytxa0PtTHk0SP1WUiCkn
	 cD5RrfWdrpTQHrY+P2rR/LizsQHIAadEIfBNa2G264I9LTh6v7OajDB/Z6Ajzd4bwzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798133888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=xZBZpJOXrdkaHuOpn0w2zetzH5/HkJnAy7D1BBguuaY=;
	b=uSwxbY1THdaDKkWBuDYTcZnhRm/Ch7CLi0s6zG6gq5fsLw3NQLNxQ2AFSfR7x3NEbFWP
	 VZjBy1azs7I3cwIQRbkYAl2hkv0Dwj8iZyTqC2UyGde8w32jJea68/Qn5RblrQyysH30V
	 qB2MoaSghpFVpvEkFP19qtbwj+a36jRFvAtNdzOR5SbBTSYkZbe8r9uxx/QrBDD3EYYGj
	 9REZG3v0u4uNyY7eMBIa8KUPvFrmXa5Byb+/ag7BmFSwW3a/nrAa7WfOyYYsjoouAEIXG
	 ye/CdKyfNAN/mjmuA8Kt1bAgySxnCWcnSYXZOVUTRs6SwuZFqXEFTK0za4mXxBRyIgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nQgqdS4n;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98900606A320
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 17:38:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98900606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nQgqdS4n
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38ab8092b33so4821719eec.1
        for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 09:38:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798133887; x=1798738687; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xZBZpJOXrdkaHuOpn0w2zetzH5/HkJnAy7D1BBguuaY=;
        b=nQgqdS4nQoISdU0WYPY1G8NutY8mlAUEQb0meGlIIgPwnwjGOpqcSDcs0j7vKtjl7N
         BKtyfFa7HyVZAegCLdb3cDf4uk2JCNxj16pTc3tR6Bp0cpHvY02WNBFaXe9gzNwqCoj9
         bcjMj/o169Z/GRNXH8kmujxn2txUwZJAz8e34iic1bTBDQ+kze1raQB+6ekSS2P2dOZM
         0mUWXTenzOOweq73snJNH39GFuz+Z2it94jqIzTZjlj41x2AAsiJZVwpx+8s9otP3fPS
         CxZu/trfNz4ya4oxtxqo/ardWBWWRUOgwO7SIMhZXupGbJrBfrCgn6z1D+xBelKFR1qU
         yBxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798133887; x=1798738687;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xZBZpJOXrdkaHuOpn0w2zetzH5/HkJnAy7D1BBguuaY=;
        b=zmjkogryv25rm0ifpIuncWEWvP/KZ6YTGqv6HakdE85ayHe6KiNHAbgpOD6yARrt7a
         18B4O1usmkzXvqYwrfeQ0w6CVnKhWVcEfDFztFiyjVvfRXauxZukF5QDaUoPDE0L8Us9
         fWoV5XH34bSoOJd38dz110duMhWY83FfevZqVNHUCQJQkaduvv3II35zb5vulQq6X9Oz
         g7Z6FEeO+MSnTiWqFnCmk5oEsZjgpl1L4F3ESU1CMshIPl+BLoumLOdTfPnbtthD5vSv
         RjbTfUAVc4IlJy3D+6A3FWeB63/yy+85PhkHrQAlIekg8Ip9ZDHex6aYbg/nJ9WYALJk
         yzWA==
X-Forwarded-Encrypted: i=1; AL+hErG3J41GVbeQjl0AIYodmwq09SAdmKJy6YIZN4PoS1yiwmT4Zw3thnfR4LTe+1xIzaJDcrs2GQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGVI9ZbFDKe1sz8bK9LNTus1G12X8op+TDWqgkFkthbb/M0bN9/
	ukcImadlvma8Zld7Zk5oSnUsaUYd0SXJ6WRxD3k0fCLixgbJMFBQJl8H
X-Gm-Gg: AZFdTZc4G6eJ+wmu+5gze0I6XkvdbZ+5IsIfESrmRZDTGVPswZpVIzQJORoV0JxL0xM
	nOzNAwkDHJGDBe2fNIB3C2TWHDT/ECOZ/A/OxXQw95w+pOQAA5XoBG8mMDfGFqEJtRHuR85xfD8
	7KmdJnmIfm3uCJ3veR9dZVJJDGYurjimTEKyPKfYffMgIcWhJLZsAtLZixTjNvQ/9kWHsidS6iQ
	Lk7iKoB4TgNeSkCQSN8ab3BXwaK8aN4x9seky2UbxZdmf0BbWS5u7A1RZzFWXmA2ymn5Fh3sTKa
	deZuZm+IswPvivWNfWXZWkLyvFTaO2v94IcrpphmoF86rHw0fMjbxvujRq6L4mqKT5MULF1wYmg
	OSuehR5zy9nMkRjlMkQAxjO5xRqp2ejd/aQDfH3qp68i3gbK2hddYJ+9qgonbulQOq98CoblocY
	j7jLOfDHpt3lJhss2yRURZBXNYLhKXOTfOSpcfZW5JZ9T6h5A8/KsvCTjw+vD9Sc5tDLmBpcyvo
	VNs7PeGzNlTzT10dDBANNaI8/FzpaM/6Mv4qac9/H5qdCvKU9Q3h33jXSbBSGatRurpW6L3bPNc
	r9fkn7CDKaQR1YGzO/+xOxxIao9eKl0P6GITN09Qd/D3B6fZeJjOp0aFDG2Rdv0EgqRMNdPDYdR
	NI3Gw2g==
X-Received: by 2002:a05:701a:cc5c:10b0:1b5:8f22:9803 with SMTP id a92af1059eb24-1c9b3734a21mr8070641c88.1.1798133886452;
        Thu, 24 Dec 2026 09:38:06 -0800 (PST)
Received: from [192.168.0.108] ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm49907083c88.12.2026.12.24.09.38.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 09:38:06 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
Subject: [PATCH 0/4] iommu/arm-smmu-qcom: Vote for the MMSS SMMU's bus on
 SDM630
Date: Thu, 24 Dec 2026 14:37:55 -0300
Message-Id: <20261224-sdm630-mmss-smmu-path-v1-0-59eb5f9fc6d7@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2Oy2rDMBBFf8Vo3QnWw4+YUvofJQt5NGpUKjnRy
 KEQ8u+V42wGDty599wFUw7EYmruItMtcFhSBfnWCDzb9E0QXGWhWtVLpQywi71uIUZm4BhXuNh
 yhmPbjtY6ZaTXov5eMvnw9+z9Ou3M6/xDWLayVyLTda2DZY+J2TIBLjGGMjWDUTN2s5colTNox
 96RdqbzqLUZhlFqrZzrzFYVidk+Tafm/SWqYTa7X0iFMi4p1XGoUnCTIMF67cirI444fC7Mh+t
 qf7fxQz0f4vR4/AP54RgvGwEAAA==
X-Change-ID: 20261224-sdm630-mmss-smmu-path-9008aad241f3
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
 "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, 
 Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>, 
 Martin Botka <martin.botka@somainline.org>, 
 Alexey Minnekhanov <alexeymin@minlexx.ru>, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798133881; l=2846;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=AeXPuIUC+fY4tXXz8rAJBNjrgoI1hm85judL70Oy7n0=;
 b=9GVtwNtOr0dsQUTxmkwJ+BasndeEF0VNl7Vk7DXfzdYakLkYxNwmeZuA1ZBqWaOFGJ0+FQzZj
 cHfpJ8Y5kC9CYXiC3rgkvyDckG1zLUu+Jl4hZzIWT8Kut7AINRMvngB
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=

On SDM630 and SDM660 the MMSS SMMU sits behind the multimedia NoC and
needs that NoC's bus clock: the vendor kernel lists it,
MMSSNOC_AXI_CLK, among the SMMU's clocks [1]. In mainline the
interconnect driver manages that clock, and the SMMU has no path to
request it with.

With no other vote on that NoC, a Motorola Moto X4 (SDM630) hangs in
system resume when the SMMU's clocks are enabled again.

Give the SMMU its interconnect path, and vote on it with the helpers
the driver has for the Adreno SMMU-500. Patch 1 allows the property in
the binding, patch 2 renames the helpers, patch 3 uses them for
Qualcomm's non-Adreno SMMU-v2 and patch 4 adds the path.

Tested on the Moto X4, whose board file is not in mainline yet, on
sdm660-mainline's 7.3 kernel with the helpers backported. To leave the
NoC with no other vote, the test kernel releases the boot-time votes
and has no bandwidth in the MDP's OPP table. It resumes from 3 of 3
suspends; without patch 4 it does not come back from the first. No
other SMMU-v2 platform was tested; a node without the property gets no
path and no vote.

Relation to other patches:

- Mainline does not show the hang today: the SDM660 interconnect driver
  never releases the boot-time votes. [2] proposes to, with a floor kept
  on this NoC; the SMMU is the consumer that needs it.
- The series applies on top of [3], which moves two lines that patch 2
  changes. Without [3], patch 2 applies to the wrong struct with no
  error.

[1] https://github.com/LineageOS/android_kernel_motorola_msm8998/blob/ce9ea8f125c7302ae9b2fec84f23a69271e957c3/arch/arm/boot/dts/qcom/msm-arm-smmu-660.dtsi#L131
[2] https://lore.kernel.org/r/20261009-sdm660-icc-sync-state-v1-1-77b8d2501cb2@gmail.com
[3] https://lore.kernel.org/r/20261223-b4-smmu-interconnect-fix-v1-1-af3def29c8c7@oss.qualcomm.com

Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
Fabricio Akio (4):
      dt-bindings: iommu: arm,smmu: Allow interconnects on non-Adreno SDM630 SMMUs
      iommu/arm-smmu-qcom: Rename the interconnect voting helpers
      iommu/arm-smmu-qcom: Vote for the interconnect path of SMMU-v2
      arm64: dts: qcom: sdm630: Add the MMSS SMMU's interconnect path

 .../devicetree/bindings/iommu/arm,smmu.yaml          | 20 +++++++++++++-------
 arch/arm64/boot/dts/qcom/sdm630.dtsi                 |  4 ++++
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c           | 15 +++++++++------
 3 files changed, 26 insertions(+), 13 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261224-sdm630-mmss-smmu-path-9008aad241f3
prerequisite-message-id: <20261223-b4-smmu-interconnect-fix-v1-1-af3def29c8c7@oss.qualcomm.com>
prerequisite-patch-id: 0396387d2b7662f98e51e6b6ab954be97a4c7717

Best regards,
--  
Fabricio Akio <fabricioakio@gmail.com>

