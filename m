Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912476;
	b=nCCyYwzsOeAvM4Q5Ha9HoF24eCLoJLnHauDrwHyxQSZYsfy9zzLq/TfgsoHPbcLAjvkx
	 LYKbiOXlqpprLxngloGVZe9vD3gXPdPG7UEPYqe5h8wDaQblmSO72ZyPn5cwoBQaDg43Q
	 pjt6dIjuEJkzkHy6J/Ito6VKcW2N99MIlQsLxj7Ow3W5JUT25E1pWJ/50IWz/itaU5k68
	 As8e+dQf3U3pdBhoOd6hEAvmEKtJ3paimM48jqx/YsXTU+h1frL+3iWvqeKspSu5QMX4c
	 vjv3POa2CzUSX2nxt8hoCd/JT9uQQpSlwDfw+cLz2gaio57KeleNAd7eZ++VmEHYGGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=ylB7xIjnFsLAWUDNNkiS4wDmm06FGlu2+txrxGo3ZBI=;
	b=29Z4iCnOATGCPdyTISHElFcWNrPyoqgz3ZOZSSN3jwphWoUF5FpjS4Xw067ZOd5n+esw
	 adc/mAVyZ/BJucSYo2lXl3qffGMpSm4pso41wSera/1kzXm7wDG9Ktta3LDssoAJMjFsc
	 7B3ia74GlL0e+xQWEdAdHx6eXl4hD8LCjfyWp0bywn77MBHSTDh4YwxEsqs9IAuPIiT3u
	 fqlMtElbGbrfDNGbaVZ/sdgR6uUddpUAKaYbvd6jNYEwaqL3Lje52RXkUpJ8KmWEklfTL
	 CMolPB5JKG2pwkTzACcel/F+l3bi9iA5S4LrdF4cvFWYZmEFwrwvYa00gcBT1Ry7hOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SH3FT2aG;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25B8C606A31D
	for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 14:21:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25B8C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SH3FT2aG
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so11501225e9.1
        for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 06:21:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912474; x=1797517274; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ylB7xIjnFsLAWUDNNkiS4wDmm06FGlu2+txrxGo3ZBI=;
        b=SH3FT2aGmAZxml2MqNvSYHf9WVfFleI7L9cwbIBkwy+2UQ9gdltndrt6ytx7PktWE6
         JWYNEAqa65puLz7mJNQs2UG4qWNzKZuqMh1mA2QUArz5HP3mK/ZykcYgR/wHlmxDRn/v
         lpRgKQC1h/RWc5BtkkO099UDii9PJWXOYV8trP88tk41jrqlNGHfzDpWeheJMvVU1TGn
         CDXC9I3LTZ5mamcqF96T3MkMLA2G4Go2MxMtvfs5JFmYyLL/l2sJbKbsneUeiqULcDDn
         FLDp+ttCo8IWLuLMvrciUzHDWVGQhDMwDoJQqhm352fk2XrLJ5WvThMeqXV2OyMC2gWN
         ScMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912474; x=1797517274;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ylB7xIjnFsLAWUDNNkiS4wDmm06FGlu2+txrxGo3ZBI=;
        b=PR/Kxf4uRKTLAD+0aJQTT/R69Yvqr7j7prWh96YXqigu2aB8hR1byQmn9nR2z1uLEE
         2mNG+Hs7L6sjSOKyTzl3kuVtzUugzDh9qoiXrZwlK3lBiRocTfAlmEKkK7H4mtqHHvIz
         mal1cA80RPnhBbTOpRdXwUVXlhJ6aIl70/SDOCfELCnhvAQvvDpsQAytyEOAiQP+3aja
         JEZHFY+Zy7RS8ZF0oMoMBkO9zXKq124qNzeOMqSSACfo8yFYA6d7hp33QXLVljAuZ6vF
         VWJZgFeYNrtDN5c9qxh1on0SZ1YheU0HSNsSLZDsiKRhrpLLwXsA29J7CtoBd6oN4Lnd
         6ooQ==
X-Forwarded-Encrypted: i=1; AL+hErEdP/9VxRmxTYUSk5DPnD6STl/Ofjimv09cD3/OV3P9DWgJKew8+7m8Lwlx+8HzKjZ4mmIHyQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z/qqqnQl3kJ+ez9lb+PBwFjGLQzhXkTeN0IclYosRe+PDA0zf95
	kWBkqgzsT8YpySrLNLb9SUrPJ2GoWGKoL/mtidDZupZiecsfp1Zvn31H
X-Gm-Gg: AZFdTZcC2oREAUW8SD0SBNdYSug4zBcq0RUaOn2QD6Lj9DLO0KcoZ26PybsFtkHoT3i
	evQzhWNSf96QqgsEkAxJPhQyj4xjQ+U+a46YQMuVombQ29Dh5NwR9I6pj7/KschHzRvhGYF+Cd+
	18oT6AcZY+OW9fgR+Fs5lbgbZXIpHgyVySthJLYqlXGWf8GwgvZba0M/vfMdbiRFepohESKDi56
	HJD779IABlqAyuVI+bpYIT+JE52/5Zqf7/yJVK3t1qW8xqEcgK6zIvGaktM7NbzhFzIYp4k+h9V
	lhGMjg/nLRiOaa93R9rUC6AfN+y9jgbu744cbn+vMXr3Q3+5Qp2Tbk6sABTrjniYV8lumv9ndhi
	gou/NaEcPA+NgetkhDPU7YokJLL7+Qe3M3BHD24ShgqkveY6hTyTc8n76H+v4unllP9r5vLGUw5
	bx7i4O+D9JBYWbRsN15c44zIW5S5cGrZ/Jdo/wEJMopax4CPccdCBifUaUe/Kec4MZ3x8S5DGtX
	Hw2E8oeZIsRfSa3LoaLBdwoYpZHeafhdYCZ7LF8AENxO6T+j7yl6rjBk+oBqLDoWJGWhF5QVMQk
	MEnZnNd9SYSwNSsAPpOsoP/7BhaX+MQIk1Fcf5wZ31bW3DgZ5x4MlWUeUrItuqvYUF5bU3zSKM1
	/
X-Received: by 2002:a05:600c:1f91:b0:4bb:52d8:73ef with SMTP id 5b1f17b1804b1-4bc0ed3e643mr118507315e9.34.1796912474351;
        Thu, 10 Dec 2026 06:21:14 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:13 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Subject: [PATCH v5 00/10] Add initial support for Qualcomm Halliday and
 Samsung Galaxy XR
Date: Thu, 10 Dec 2026 14:20:40 +0000
Message-Id: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIADm1GmsC/13OTW7DIBAF4KtErEvEAMbQVe4RZcHPJKZy4gYcq
 1HkuxcnreqyfGi+93iQjCliJu+bB0k4xRyHSwnN24b4zl5OSGMomXDGFQDTtLN9H4O90zBmigq
 DsNw1PjBSyGfCY/x61u0Pr5xv7gP9uHT8XCS83srO+HfWxTwO6f78xATL6++e+b83AWWUawMgr
 dNg2t3pbGO/9cOZLEUTX2FQFeYL9oZLob3yUtVYrDBvKiwKbrwWAJ65lrkayxUWrMKyYO2CUHj
 UxrVyjed5/gblaaJFhgEAAA==
X-Change-ID: 20261108-halliday-dts-e6ed3a2b5cd0
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-crypto@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=5258;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=oez903krqDSPaiYhkPPcMd8CqD087Liqm9mrwLLmhn8=;
 b=NjZDnBwkjyyZsUtS5jXMHI12LZv5YQ6B0i+BnWhNgt++2Hi7sihDonkkCTXRyCGYpYT3peja9
 BX3j51FiAiuB9RSwhx6OE7Ob6rJ0PFLRsmEqyShJ0mpUKQ9ZJkPCyKX
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

This series introduces initial Devicetree support for the Qualcomm Halliday
(SXR2250P / Snapdragon XR2+ Gen 2) and the Samsung Galaxy XR headset
(board compatibles "samsung,xrvst2-rev22" and "samsung,xrvst2-rev25").

With this DT and the driver series, the headset boots to an initramfs
with a shell over USB NCM.

UFS, cpufreq and the thermal zones work too. PCIe with Wi-Fi and more
will follow.

The series is based on next-20261209, where all dependencies are already
present.

This work was made together with Claude, ChatGPT and Gemini.
Reviewed and tested on my Galaxy XR.

Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
Changes in v5:
- Rebase onto next-20261209, which has all the prerequisites
- Drop the tsens and SCM bindings, they are applied (Daniel, Bjorn)
- Rebase the ICE binding, it conflicted with the Glymur one in cryptodev
- Board: move model into the two .dts and add the revision to it
  (Konrad)
- Board: add Konrad's Reviewed-by
- Link to v4: https://patch.msgid.link/20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com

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
Stanislav Aleksandrov (10):
      dt-bindings: interrupt-controller: qcom,pdc: Document Halliday PDC
      dt-bindings: arm-smmu: Add Halliday SMMU
      dt-bindings: usb: qcom,snps-dwc3: Add Halliday
      dt-bindings: phy: qcom,usb-snps-femto-v2: Add Halliday HS PHY
      dt-bindings: phy: qcom,sc8280xp-qmp-ufs-phy: Add Halliday
      dt-bindings: crypto: qcom,inline-crypto-engine: Add Halliday
      dt-bindings: arm: qcom: Add Samsung Galaxy XR
      soc: qcom: socinfo: Add SXR2250P SoC ID
      arm64: dts: qcom: Add initial Halliday dtsi
      arm64: dts: qcom: Add Samsung Galaxy XR

 .../devicetree/bindings/arm/qcom-soc.yaml          |    4 +-
 Documentation/devicetree/bindings/arm/qcom.yaml    |    7 +
 .../bindings/crypto/qcom,inline-crypto-engine.yaml |    1 +
 .../bindings/interrupt-controller/qcom,pdc.yaml    |    1 +
 .../devicetree/bindings/iommu/arm,smmu.yaml        |    2 +
 .../bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml    |    4 +
 .../bindings/phy/qcom,usb-snps-femto-v2.yaml       |    1 +
 .../devicetree/bindings/usb/qcom,snps-dwc3.yaml    |    3 +
 arch/arm64/boot/dts/qcom/Makefile                  |    2 +
 .../dts/qcom/halliday-samsung-xrvst2-rev22.dts     |   13 +
 .../dts/qcom/halliday-samsung-xrvst2-rev25.dts     |   13 +
 .../boot/dts/qcom/halliday-samsung-xrvst2.dtsi     |  214 +++
 arch/arm64/boot/dts/qcom/halliday.dtsi             | 1871 ++++++++++++++++++++
 drivers/soc/qcom/socinfo.c                         |    1 +
 include/linux/soc/qcom/socinfo.h                   |    1 +
 15 files changed, 2136 insertions(+), 2 deletions(-)
---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261108-halliday-dts-e6ed3a2b5cd0

Best regards,
--  
Stanislav Aleksandrov <lightofmysoul@gmail.com>

