Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046438;
	b=PLXjcI2WFZpzb456dhGWeqWwalVXpyjiLfhFw7PAl1LtexiQcfnEQjMz/qDY69PVOtCw
	 +e/o5yurEfZcedt3Dk6Q90/kvK9GwmEiHjwibFVDl0PSwvW414YQve0Jhs9MzKSBDuc5N
	 oZRGVASbtd5Qm/l3RmWCFgBLy3eNBMDh/jSAv52eSNKvFEEi0l5X0jMMtGfe7M+jg85Dv
	 LZZXcvFj5Nc4knCICXfo/80DQcamv5iKr/eEGnScledJFhfqaGRuypq6Fal7E/RuSEFop
	 YNe5n/cgdxMZjVzROZWbqC56GP4c0dGT7oy0YpmbKhe/lFlHWJeSaTi5IFPBAl5bUSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=gKpPBMnyQAoEf1eZfWK9lMkhJsuBImrts0qFYM9hP3E=;
	b=Q6f6UBLK4rGzV0W48O3J6EiUj06ihvM5lkg0uGE3YyO84+MPN2hRMnWcfGm0kkHh1cs8
	 LxoIDbbGnLtFAUwFfXU+NgFre7ChlcJTwxEEQbJ7QCQFxIf6CURipuqlsJjxjDbBJvo0e
	 TZFbvnzdOgTJKPGEk/UV5WYt5FmX9U9sm7Bmnwlj48i7+WuXlhz8JTklOG26bhKa3ajqh
	 wtHcow0MpJokCEVZpjUeJ2b29kx2pUy6mODmKwdly89yV7+Ch1bZGrFVEOM7XVz+M5HqW
	 mRuD65zNraH8TcLCGYVId8i7/Wu55sm+5ex43InbtUC6jvYDTmbIImrjQUNb1rhl32g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SYRllOBW;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC05E606A6B1
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 13:47:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC05E606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SYRllOBW
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-492f0a1b685so7579115f8f.0
        for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 05:47:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046436; x=1796651236; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gKpPBMnyQAoEf1eZfWK9lMkhJsuBImrts0qFYM9hP3E=;
        b=SYRllOBWyhyvG/PpiORyCMtISvU67WxG//orHXsRYhqp9C1aUHSvBFyJIfK8H3DThf
         EG+4AUt7ZKj9ST2ktWbcEXGJuoICsxZIpxnWx2szllHbcn0mzt3zrzT+b2ShPBpXW0om
         KKEKdgih7Fn1F7z+Tr/xNs/0EoRiTUP/2AUpJ+zI2+l1L7ooZT/64EheAB83bsdSf2Yx
         lMXrhSAEgqliTK1ihEkmZrBLg3XTGncsKb7gjM0/xDh+/Z2d1wbOQlHwClntfxC9f5nC
         wy8pCwCUvpctv924MFAizEiwSkU8cOMe1gY7VFP6hHJZEV95nOnccCNluL0Ks2QLFlQ9
         +zNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046436; x=1796651236;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gKpPBMnyQAoEf1eZfWK9lMkhJsuBImrts0qFYM9hP3E=;
        b=L75ha0zOuriTQAYt4aHfWCUk3yPP5RVaefqKu012hu4G0oQ4+kiIcSrPfth/3qMDkP
         lm0lG8r6zWtMzJB1pRI8DN1FhDEXrUGdeHT2g4b95FriNK6JfW4lisRuLvIchBIbcg4T
         OTYspXLJtZSYGy9Op00vlSRZcscczyyjMp/g28aJOwqec01GW3FO6bY0OtRKM+MCT223
         H4NaWQL+HeAhu6KFdu42GiVrbAva/QUcV58ABCcl5mBWb8zC1jHerN/tkCzqwktxJnCc
         C3bc3CkWTH0R0T8criMkKLjB/6m9oQrrrMeykK0KrvQfGMQZHY/UYWumZUq4SE/3DRYu
         AyWg==
X-Forwarded-Encrypted: i=1; AL+hErEZrP9Puf7TKDlFwdwtRYoyYa0hVpZiTQcDpMMI+cUnD3BxvKJRIbMlTG6mEzB/qxUa9HIc9g==@lists.linux.dev
X-Gm-Message-State: APuU4Z++TvjJU+EZeY2bo7AJGYoy12eAcm2TjLjxgb1v39MOmKCfR6qQ
	MLPPzlwkNXq0LjWMNthNYxPAD3RmiC16RHloCI3UkAW+xJaFqy39qn+k
X-Gm-Gg: AZFdTZeHDW3eqRsuO+6avoZkIeIKuWpURFvsW0g/dvONST4eNCT/k7Yqxu4ktNvrNFE
	zdgF2lytPhSpf//Bhj6QOOYvV4ioN99jCS/Gu7+H/DlyCswzekJ5EBjhkgdjf5Wz8DbtBMMOY7D
	80EHEbH7ft98y1JgzDlmCa9TrUuyeizej50czST6HpYhUWIug6WExSSOBtxeiPDuEVgdwIyU2NN
	KMb8SlPSxyD1bPwPj9lY5dlgc27sgR6bEP47Fue09s9C8PUfWR4As7bVVpT6hlxvxphesmTmnHi
	vnqEI2tOeTxz4axIFouO1g+RcTOzhu4ZxSvPk2CVp9jzpLWPZnKyqXLYXnKgb+/fk0663vGzPgB
	zOoPHDjM0t7UHc6nqtVmuebZ6/IzsaxcmtY9xBajwUBptoaPUuLWpToRKdj7Y3OS44atifkBlJg
	boDMF/wgYWVWn2AYqs8HDDFbidwoQPmpvihSeM2KZ9MavDRC87Vr7v0YB2A2LWJ7aZ8lC7VhmGj
	3jCX82XGfcVtnVO9O7pAggIpiqX5BpTjY5aMPvGms8bc8db02HZ8mB3S1BWLabtiJAKhzDzd4kq
	z+xgOdy8nP6rrnSyZZRW72xYAQq9v+p5Z8i77Q==
X-Received: by 2002:a05:6000:200f:b0:4c3:5e14:c4 with SMTP id ffacd0b85a97d-4c35e14011amr11360296f8f.11.1796046435498;
        Mon, 30 Nov 2026 05:47:15 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.47.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:47:14 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:26 +0000
Subject: [PATCH v4 12/12] arm64: dts: qcom: Add Samsung Galaxy XR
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
Message-Id: <20261130-halliday-dts-v4-12-8bd36ef89b74@gmail.com>
References: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
In-Reply-To: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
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
 Stanislav Aleksandrov <lightofmysoul@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=8003;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=0/jzbw28x2fK+F6XkamH+H90ALLhw70vTUFXLk2HSv8=;
 b=uUK72NP6kdzNDcWs8E47i6VsI36v1pOngPh5gzLNU6UW1leL3ljoIKRZpKfzBr9vsxr4nYMXP
 UbGXceDkB0qAH5MWfsTh0mhF/msn+xFczT8AoCoFcR/hYodyFrrP5vm
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Add the device tree for the Samsung Galaxy XR headset, which is based on
the Qualcomm Halliday SoC (SXR2250P).

Supported so far: the PMICs and their regulators, the power and volume
down keys, USB in high-speed peripheral mode and UFS storage.

The vendor firmware has separate device trees for rev22 and rev25.
They differ in hardware that is not described here yet: the display
panels, their supplies and the DMIC drive strength. So the two .dts
files only set the compatible for now, and the rest is in
halliday-samsung-xrvst2.dtsi.

Tested on a headset with board id 24, which gets rev22. The rev25 one
is not tested on hardware.

Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 arch/arm64/boot/dts/qcom/Makefile                  |   2 +
 .../dts/qcom/halliday-samsung-xrvst2-rev22.dts     |  12 ++
 .../dts/qcom/halliday-samsung-xrvst2-rev25.dts     |  12 ++
 .../boot/dts/qcom/halliday-samsung-xrvst2.dtsi     | 215 +++++++++++++++++++++
 4 files changed, 241 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 19310879349d..3db0b12bb432 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -26,6 +26,8 @@ dtb-$(CONFIG_ARCH_QCOM)	+= glymur-hp-elitebook-x-g2q.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= glymur-lenovo-yoga-slim7x.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= glymur-qcb.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= glymur-sip-crd.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= halliday-samsung-xrvst2-rev22.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= halliday-samsung-xrvst2-rev25.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= hamoa-advantech-som-db5830.dtb
 
 hamoa-advantech-som-db5830-el2-dtbs	:= hamoa-advantech-som-db5830.dtb x1-el2.dtbo
diff --git a/arch/arm64/boot/dts/qcom/halliday-samsung-xrvst2-rev22.dts b/arch/arm64/boot/dts/qcom/halliday-samsung-xrvst2-rev22.dts
new file mode 100644
index 000000000000..5f9b5e29ce84
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/halliday-samsung-xrvst2-rev22.dts
@@ -0,0 +1,12 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) 2026, Stanislav Aleksandrov <lightofmysoul@gmail.com>
+ */
+
+/dts-v1/;
+
+#include "halliday-samsung-xrvst2.dtsi"
+
+/ {
+	compatible = "samsung,xrvst2-rev22", "samsung,xrvst2", "qcom,halliday";
+};
diff --git a/arch/arm64/boot/dts/qcom/halliday-samsung-xrvst2-rev25.dts b/arch/arm64/boot/dts/qcom/halliday-samsung-xrvst2-rev25.dts
new file mode 100644
index 000000000000..1996dce79c69
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/halliday-samsung-xrvst2-rev25.dts
@@ -0,0 +1,12 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) 2026, Stanislav Aleksandrov <lightofmysoul@gmail.com>
+ */
+
+/dts-v1/;
+
+#include "halliday-samsung-xrvst2.dtsi"
+
+/ {
+	compatible = "samsung,xrvst2-rev25", "samsung,xrvst2", "qcom,halliday";
+};
diff --git a/arch/arm64/boot/dts/qcom/halliday-samsung-xrvst2.dtsi b/arch/arm64/boot/dts/qcom/halliday-samsung-xrvst2.dtsi
new file mode 100644
index 000000000000..60a2049e0157
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/halliday-samsung-xrvst2.dtsi
@@ -0,0 +1,215 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) 2026, Stanislav Aleksandrov <lightofmysoul@gmail.com>
+ */
+
+#define PMK8550VE_SID 5
+
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/input/input.h>
+#include <dt-bindings/regulator/qcom,rpmh-regulator.h>
+
+#include "halliday.dtsi"
+#include "pm7550.dtsi"
+#include "pm8550ve.dtsi"
+#include "pm8550vs.dtsi"
+#include "pmk8550.dtsi"
+
+/delete-node/ &adsp_mem;
+/delete-node/ &cdsp_mem;
+/delete-node/ &video_mem;
+
+/ {
+	model = "Samsung Galaxy XR";
+	chassis-type = "headset";
+
+	reserved-memory {
+		video_mem: video-region@87c00000 {
+			reg = <0x0 0x87c00000 0x0 0x700000>;
+			no-map;
+		};
+
+		adsp_mem: adsp-region@88300000 {
+			reg = <0x0 0x88300000 0x0 0x3400000>;
+			no-map;
+		};
+
+		cdsp_mem: cdsp-region@8b700000 {
+			reg = <0x0 0x8b700000 0x0 0xf00000>;
+			no-map;
+		};
+
+		sec_xbl_ramdump_mem: sec-xbl-ramdump-region@a7d00000 {
+			reg = <0x0 0xa7d00000 0x0 0x300000>;
+			no-map;
+		};
+
+		uh_heap_mem: uh-heap-region@b0200000 {
+			reg = <0x0 0xb0200000 0x0 0x40000>;
+			no-map;
+		};
+
+		uh_guest_mem: uh-guest-region@b1000000 {
+			reg = <0x0 0xb1000000 0x0 0x1e00000>;
+			no-map;
+		};
+
+		splash_mem: splash-region@bfc00000 {
+			reg = <0x0 0xbfc00000 0x0 0x7e90000>;
+			no-map;
+		};
+
+		sec_debug_pool_mem: sec-debug-pool-region@800100000 {
+			reg = <0x8 0x00100000 0x0 0xff000>;
+			no-map;
+		};
+
+		sec_debug_log_mem: sec-debug-log-region@8001ff000 {
+			reg = <0x8 0x001ff000 0x0 0x901000>;
+			no-map;
+		};
+	};
+};
+
+&apps_rsc {
+	regulators-0 {
+		compatible = "qcom,pm7550-rpmh-regulators";
+		qcom,pmic-id = "b";
+
+		vreg_l1b_0p912: ldo1 {
+			regulator-name = "vreg_l1b_0p912";
+			regulator-min-microvolt = <912000>;
+			regulator-max-microvolt = <912000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l3b_1p2: ldo3 {
+			regulator-name = "vreg_l3b_1p2";
+			regulator-min-microvolt = <1200000>;
+			regulator-max-microvolt = <1200000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l10b_1p8: ldo10 {
+			regulator-name = "vreg_l10b_1p8";
+			regulator-min-microvolt = <1800000>;
+			regulator-max-microvolt = <1800000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l13b_2p504: ldo13 {
+			regulator-name = "vreg_l13b_2p504";
+			regulator-min-microvolt = <2504000>;
+			regulator-max-microvolt = <2504000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l15b_3p072: ldo15 {
+			regulator-name = "vreg_l15b_3p072";
+			regulator-min-microvolt = <3072000>;
+			regulator-max-microvolt = <3072000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+	};
+
+	regulators-1 {
+		compatible = "qcom,pm8550vs-rpmh-regulators";
+		qcom,pmic-id = "c";
+
+		vreg_l2c_1p2: ldo2 {
+			regulator-name = "vreg_l2c_1p2";
+			regulator-min-microvolt = <1200000>;
+			regulator-max-microvolt = <1200000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+	};
+
+	regulators-2 {
+		compatible = "qcom,pm8550vs-rpmh-regulators";
+		qcom,pmic-id = "d";
+
+		vreg_l1d_0p88: ldo1 {
+			regulator-name = "vreg_l1d_0p88";
+			regulator-min-microvolt = <880000>;
+			regulator-max-microvolt = <880000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+	};
+
+	regulators-3 {
+		compatible = "qcom,pm8550ve-rpmh-regulators";
+		qcom,pmic-id = "f";
+
+		vreg_l2f_0p88: ldo2 {
+			regulator-name = "vreg_l2f_0p88";
+			regulator-min-microvolt = <880000>;
+			regulator-max-microvolt = <880000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+	};
+};
+
+&gcc {
+	vdda-refgen-0p9-supply = <&vreg_l2f_0p88>;
+	vdda-refgen-1p2-supply = <&vreg_l2c_1p2>;
+};
+
+&pm8550vs_c {
+	status = "okay";
+};
+
+&pm8550vs_d {
+	status = "okay";
+};
+
+&pon_pwrkey {
+	status = "okay";
+};
+
+&pon_resin {
+	linux,code = <KEY_VOLUMEDOWN>;
+
+	status = "okay";
+};
+
+&sleep_clk {
+	clock-frequency = <32764>;
+};
+
+&ufs_mem_hc {
+	reset-gpios = <&tlmm 224 GPIO_ACTIVE_LOW>;
+
+	vcc-supply = <&vreg_l13b_2p504>;
+	vcc-max-microamp = <1300000>;
+	vccq-supply = <&vreg_l3b_1p2>;
+	vccq-max-microamp = <1200000>;
+
+	status = "okay";
+};
+
+&ufs_mem_phy {
+	vdda-phy-supply = <&vreg_l2f_0p88>;
+	vdda-pll-supply = <&vreg_l2c_1p2>;
+
+	status = "okay";
+};
+
+&usb_1 {
+	dr_mode = "peripheral";
+	maximum-speed = "high-speed";
+	qcom,select-utmi-as-pipe-clk;
+
+	status = "okay";
+};
+
+&usb_1_hsphy {
+	vdda-pll-supply = <&vreg_l1d_0p88>;
+	vdda18-supply = <&vreg_l10b_1p8>;
+	vdda33-supply = <&vreg_l15b_3p072>;
+
+	status = "okay";
+};
+
+&xo_board {
+	clock-frequency = <76800000>;
+};

-- 
2.55.0

