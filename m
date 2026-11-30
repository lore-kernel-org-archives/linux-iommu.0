Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046385;
	b=QgG8QvqO1ukdI/c2dCiXA6BGX87e2GZpv1YQsGKm7wcK/6kILtfFSAlDdrZcSAZmZZnl
	 +W3+5QRhtdBBBJX683ST9qka5JDEkDvlqGd+pXh/ye6R7QkueJB+4jSuslGrhm207K603
	 Hgs1QjDWZ0hLBkLlCE+ZpJr3nso+bTKwW+rdwAPlYFcnIIwjkRFg73W0N97YyOIwAjoWi
	 SADEpwTHVYeHZziG8KIdmqF5Zc2IEWU4PiFglzUyFTggPSoLnSnAaL83uu5WLsLJAJDNW
	 SCEDmm5RjUPGC8VqmHpAMxrc0MKAlEnrHXIT11kVRh6tyc4Fq+7pTsW8bdB70oPQG5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=mSQQqPCc8gqtnnJd0ytd8KZiV1tS4TZ88w5oywKL4DQ=;
	b=VOI+whSyPPViwW5vRQGqSGcXInR+46lJf3kZ6NI7skY9eQEUwdvOk9zcphrzi4ZXPM+l
	 J3FVPGFL6pPxWayHiaQoS5bpG+W1Bcf/jP6jxSYKe23TPk40D2jz3MptoDajK+KoLr01H
	 +Kxm0UnIzIsj1N/MXyc6GKqkhDPHJhD4l3msKrN6Wpwli3njGVHG2Xroa5pucZdiKdqEe
	 0VUsjIXCbxF1xERv7niME+slQZF8bwoUU0/I2f2aXV63D4di8hXeaRyd9rePebAoBObpu
	 lU54pDQAUjGeezW/OJfA5UwcmzRZFM9U1FKh4HXwqwufmvyFzFvyKDY3Q4VXWUxQomg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qmcafwm0;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA358606A332
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 13:46:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA358606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qmcafwm0
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so8874548f8f.0
        for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 05:46:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046383; x=1796651183; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mSQQqPCc8gqtnnJd0ytd8KZiV1tS4TZ88w5oywKL4DQ=;
        b=qmcafwm03OxLA/OwZGGBGt6NrbDiYjd5co4hDN2Sue3PqonJoR/f+Onxpx0Z05wWnu
         IMekjrg5vfrbzm9ImPBhIs8FWzdJLj9/HggxC7OGSVbKpweHLmlow8WCIlvk+b5BTdR2
         EvoipqqZ04eiNr2PwbRmt8n+13Utzw1DRmHaa1so3TT5jhgG/FtCGBU/qb1fCSbfiBHX
         xQhLlSUNyPJOFR1x2hJ1ba+zd8IqnjvHIH2hvFH4Hpw06F4iZZqgZECxN4w/olCRhmQa
         kgDjA31wX0d5z3tjaVHgjglo62VNB9micnwLZMwPr14iNSyDZhpe5yHmhDz4PPn+1qSF
         z1zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046383; x=1796651183;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mSQQqPCc8gqtnnJd0ytd8KZiV1tS4TZ88w5oywKL4DQ=;
        b=iubDTfrBTKIEPYBxvy/0u4AR5P07JhCQx6mByTifvQdZT33wkiwzYSuk5Exxgmr6rm
         kheY1+QSiUMm1UUTG4K5jlKYcf9e4TD8o1vo/q14vMUUYag8o4bDVV7BI/9phi9VStZv
         /qLviOIVq+3mt1JsC7C1PFFhKcK20NihYcrpTzqZwdraLP4toFkGclKuYNgyI9Dt7G1u
         5XkgVtnJ5D460giv+n/nQAaDeNFsQS+PWywJbqJOAOQIaMLQLwaxdFMgoHSnyE18fUjm
         UTwKRexMcBJtb3G2Ff2zsr0ePV4qkMqM/fgy1otVksYlD8kGDgGxsFaq+c5uBJ/OzF4S
         c5sg==
X-Forwarded-Encrypted: i=1; AL+hErGRYVk6Sa6KMocjBJ3uC7752TwxOpBQpJOyZmvClcc+GAhoXG0xHjkxKNYqL6gMQzXin0TUSQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z+8c8YGu8DhtOH0N2fMtrthOg8TQ6XZyXxq9i2DiyBsxf2YZ0+w
	CU9TcfCvmLmfQBmShqOWSJVTNxRav7Z0H6GgLyr6RhWeAzJoDn0OXEna
X-Gm-Gg: AZFdTZc+Ci8YCckzdQiwYugHBcQknMZtqwUpUb3zDIaxrdDzbhIw1lTf4pLrXf6awNA
	MXiPdFHWEVnJ3g3K9KvGzgArtTWY3a1G4Hc5qWwJIFGLpYRhNL8ElmRwI6V/FGlY8dYQeWenL9G
	ZUUeF+gdLUZeR251RGUDMuTcctwSDiTdtVn3yCzdGG6P0xZ6slheocVjE63xQiXoigj1EXDxw7j
	Q0V0gT4sdvKuwWVtVUf5X4t5Qo4nv6U3vX6mBAVelgIe7gvTvb+tKYsOumcUe7u7DGcPEecjs9l
	Vj9zNpt0bVELKrxAmH/SUpuumYzm2+vo3N6wi+1TLlaYaQmYFZTx4uPwGl7ha2prFYT9SMnCSWf
	fFn/xhAAIbQFW5RMGPzhkw2oKRqfQOAjo2uS1tVFmWtb63OkAcRcjyyy3ub/ZV/bOZf9mwMAn7v
	V5W7naCdgj1Jcw38XsKw0TGfkYjsstGARPiUOyZVhfiecT9ZBE/qm5/sAxmWE7vbW4jAyqqC2rk
	gHqIrr9RRlCD/f8gNd+GuGxDho/jrps/GyuGnbdeEhJGK36hxXQIO7YsGSy33sqgeZxTMgv035C
	xCFmrorOIOgrOuV5/pkU8Xq6nDX7RwJ+R8W8OQ==
X-Received: by 2002:adf:e006:0:10b0:4a6:8012:19a with SMTP id ffacd0b85a97d-4abb18cb896mr45282500f8f.22.1796046383120;
        Mon, 30 Nov 2026 05:46:23 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:22 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Subject: [PATCH v4 00/12] Add initial support for Qualcomm Halliday and
 Samsung Galaxy XR
Date: Mon, 30 Nov 2026 13:46:14 +0000
Message-Id: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIACd+DWsC/4WR2W7DIBBFfyXyc4lgABusqsp/VH1gGRJaL41xr
 EZR/r04sZQ0rdQXpGHm3DvLqUg4RExFvToVA04xxb7LgXhaFW5nui2S6HNcAIWSMarIzjRN9OZ
 I/JgIlui5ASudp0VGPgcM8esi9/p2jdPBvqMbZ42lYsD9IfuM17KbTb36bTI2bUsCSMorkTNI6
 0kU9739Bbnmg/ASmKZBBOl9PcG/THSOlNJIIcCiknphWkzJLNDzlQJO9q5vSepd7EKfU3kVxMb
 Ox26byASEEiGpcMyhKrXZ9Cmt9wfTZKhd5+dlFrYmIZl/4livMGgAWwEzErXmQgXHglSUBY9WQ
 IXIBKIOxbzTXUxjPxwvF5vYZYXLOPrncSaWOwGlGRPGKqarzbY1sZlbuAjlCW8wKx/geQxwGgR
 XrnSifIT5HQzyAeYZlk5xxhy1FbX38Pl8/gYRdMvOdgIAAA==
X-Change-ID: 20261108-halliday-dts-e6ed3a2b5cd0
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
 Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Georgi Djakov <djakov@kernel.org>, 
 Sibi Sankar <sibi.sankar@oss.qualcomm.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-scsi@vger.kernel.org, 
 linux-crypto@vger.kernel.org, linux-pm@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=6648;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=6NPy1CPXT65F8bos+UBCqkTdwrhl7VvKyf23mv0Etjs=;
 b=SmPCkux+jGm1s9+T6Hmio3r9ur4XlhK1Ws2Asam9oIO2d7PWI3h1afz277nEVVVaUI5ixZVMZ
 Mva9391VIwODKd66ICZvtDwVvIxw4APlehJ6H/B+62FEM9/c2UvpiY7
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

This series introduces initial Devicetree support for the Qualcomm Halliday
(SXR2250P / Snapdragon XR2+ Gen 2) and the Samsung Galaxy XR headset
(board compatibles "samsung,xrvst2-rev22" and "samsung,xrvst2-rev25").

With this DT and the driver series, the headset boots to an initramfs
with a shell over USB NCM.

UFS, cpufreq and the thermal zones work too. PCIe with Wi-Fi and more
will follow.

Dependencies:
- The dts patches need v2 of the clock series:
  https://lore.kernel.org/r/20261116-halliday-clk-v2-0-28208928da36@gmail.com
- The dts patches also need the TLMM and interconnect series, which are
  applied to pinctrl-qcom/for-next and icc-next.
- The SoC ID patch needs "soc: qcom: socinfo: Drop DT bindings with IDs":
  https://lore.kernel.org/r/20261123-qcom-socinfo-id-dt-bindings-v2-0-4504c1ce869a@oss.qualcomm.com
- The cpufreq series and the TCSR, rpmpd and UFS bindings are applied
  to the cpufreq, MFD, PM domain and SCSI trees.

This work was made together with Claude, ChatGPT and Gemini.
Reviewed and tested on my Galaxy XR.

Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
Changes in v4:
- Split the board DTS into halliday-samsung-xrvst2.dtsi and one .dts
  per revision, rev22 and rev25, and add their compatibles to the
  binding, as discussed with Konrad:
  https://lore.kernel.org/r/34fd1f24-0bc8-4b72-9544-ec4d74312232@oss.qualcomm.com
  Drop Krzysztof's Acked-by from the binding and Konrad's Reviewed-by
  from the board DTS, because both patches changed.
- Drop the rpmpd and UFS bindings, they are applied (Ulf, Martin)
- Add the Reviewed-by tags (Krzysztof, Konrad)
- Link to v3: https://patch.msgid.link/20261125-halliday-dts-v3-0-5c8311c0b70b@gmail.com

Changes in v3:
- Drop the TCSR binding, it is applied (Lee)
- Replace the qcom,ids.h and socinfo patches with one that adds the ID
  to include/linux/soc/qcom/socinfo.h, on top of "soc: qcom: socinfo:
  Drop DT bindings with IDs" (Krzysztof). Remove Konrad's Reviewed-by,
  because it was for a different patch.
- Rebase onto qcom/for-next, where that series applies
- The cpufreq series is applied and is no longer listed as a prerequisite
- Add the Reviewed-by and Acked-by tags (Krzysztof)
- Link to v2: https://patch.msgid.link/20261116-halliday-dts-v2-0-2c92438c6c46@gmail.com

Changes in v2:
- Order the patches by subsystem, with the SoC ones last (Krzysztof)
- Squash the "halliday" codename patch into the board binding
  (Krzysztof)
- Add the SoC ID patches, which were a separate series in v1
  (Krzysztof):
  https://patch.msgid.link/20261108-sxr2250p-socinfo-v1-0-06244862f5c6@gmail.com
- Move the OSM L3 binding to the interconnect series (Krzysztof) and
  the cpufreq-hw binding to the cpufreq series, so that each subsystem
  gets its patches in one series
- dtsi: Keep the Linaro copyright of sm8550.dtsi, which the layout
  comes from (Krzysztof)
- dtsi: Drop the empty chosen node (Krzysztof)
- dtsi: Sort the thermal trips by temperature (Krzysztof)
- dtsi: Put idle-states before domain-idle-states and
  arm,psci-suspend-param before the latencies, like glymur.dtsi
  (Konrad)
- dtsi: Use 0x0 for zeroes in reg, ranges, dma-ranges and
  redistributor-stride (Konrad)
- dtsi: Break the reg-names, interrupt-names, clocks and clock-names
  lists into one entry per line (Konrad)
- Cc Ulf Hansson for the rpmpd binding
- Link to v1: https://patch.msgid.link/20261109-halliday-dts-v1-0-289114ab8197@gmail.com

---
Stanislav Aleksandrov (12):
      dt-bindings: interrupt-controller: qcom,pdc: Document Halliday PDC
      dt-bindings: arm-smmu: Add Halliday SMMU
      dt-bindings: usb: qcom,snps-dwc3: Add Halliday
      dt-bindings: phy: qcom,usb-snps-femto-v2: Add Halliday HS PHY
      dt-bindings: phy: qcom,sc8280xp-qmp-ufs-phy: Add Halliday
      dt-bindings: crypto: qcom,inline-crypto-engine: Add Halliday
      dt-bindings: thermal: qcom-tsens: Document the Halliday Temperature Sensor
      dt-bindings: firmware: qcom,scm: Document Halliday SCM
      dt-bindings: arm: qcom: Add Samsung Galaxy XR
      soc: qcom: socinfo: Add SXR2250P SoC ID
      arm64: dts: qcom: Add initial Halliday dtsi
      arm64: dts: qcom: Add Samsung Galaxy XR

 .../devicetree/bindings/arm/qcom-soc.yaml          |    4 +-
 Documentation/devicetree/bindings/arm/qcom.yaml    |    7 +
 .../bindings/crypto/qcom,inline-crypto-engine.yaml |    1 +
 .../devicetree/bindings/firmware/qcom,scm.yaml     |    2 +
 .../bindings/interrupt-controller/qcom,pdc.yaml    |    1 +
 .../devicetree/bindings/iommu/arm,smmu.yaml        |    2 +
 .../bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml    |    4 +
 .../bindings/phy/qcom,usb-snps-femto-v2.yaml       |    1 +
 .../devicetree/bindings/thermal/qcom-tsens.yaml    |    1 +
 .../devicetree/bindings/usb/qcom,snps-dwc3.yaml    |    3 +
 arch/arm64/boot/dts/qcom/Makefile                  |    2 +
 .../dts/qcom/halliday-samsung-xrvst2-rev22.dts     |   12 +
 .../dts/qcom/halliday-samsung-xrvst2-rev25.dts     |   12 +
 .../boot/dts/qcom/halliday-samsung-xrvst2.dtsi     |  215 +++
 arch/arm64/boot/dts/qcom/halliday.dtsi             | 1871 ++++++++++++++++++++
 drivers/soc/qcom/socinfo.c                         |    1 +
 include/linux/soc/qcom/socinfo.h                   |    1 +
 17 files changed, 2138 insertions(+), 2 deletions(-)
---
base-commit: ef922b721a5e99348fc1f5801fdeb427ee14ee9f
change-id: 20261108-halliday-dts-e6ed3a2b5cd0
prerequisite-change-id: 20261108-halliday-tlmm-f250374110e0:v4
prerequisite-patch-id: 93f99b14fb93baf1aa68e010d29d463cfb616b9e
prerequisite-patch-id: f94f62e85a4afa1d5caf06ca16e2ea2abe1e99ed
prerequisite-change-id: 20261108-halliday-clk-362190f4f5dd:v2
prerequisite-patch-id: 765d40b7543dba6580852939a5c3d177f12d0a1e
prerequisite-patch-id: f12c958fceb125bcefd8dc9de139f30a371f85a4
prerequisite-patch-id: a6559b14fa1badec8e7752940362d68306523557
prerequisite-patch-id: ef47e531053032f65d3d600e2213c8a78e50f20b
prerequisite-patch-id: c4b2cbea76a00aeb699d706e09a899aa18e510d9
prerequisite-change-id: 20261108-halliday-icc-65a5442be859:v2
prerequisite-patch-id: 94cd5dee75e96876c6a42852cf6d1b52df1c7ace
prerequisite-patch-id: 9ad58176d603ffd84e7f1239c3b646cede4c8a3f
prerequisite-patch-id: a5df517be2541ab439d324dfe23ceb4c71a0e655
prerequisite-message-id: <20261123-qcom-socinfo-id-dt-bindings-v2-0-4504c1ce869a@oss.qualcomm.com>
prerequisite-patch-id: cba901b3668891005366e6c699866823187d2e6b
prerequisite-patch-id: 165b8370594197636821e98c434c0db01db0f953

Best regards,
--  
Stanislav Aleksandrov <lightofmysoul@gmail.com>

