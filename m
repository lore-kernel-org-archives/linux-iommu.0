Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046403;
	b=vUhsQYzcXxWD5dEjJaTkXS5ZOEkAqJ0ayXGMG8PbrNLMA3SAyreaJeRRyOJf8pMhKj9I
	 BoD5NFV5HZ0P5azUly23TazOHQM0LkDbdhN9s8kKQcn9Sg71fRvGOUWNbYpgjeftLp2DA
	 yvt0OhcbAgUA5w97JcWR1J42IEEzpJwPBr375zFiDueqcAi29oqzGq+960mx55SbNLt/J
	 TzDGjPQLJGSN/VbSr4CJe5t81O9wkhGQ6lTRgIC45nZkZIaGprKOqoT/hsiQPzvSU0PAK
	 EKg3h5uOyV8IHnzN/Ws9tG+vhH/FF348nuDZfbZlqDrRNbYESkGTd8u1FGeyK4gE8xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=oXtG7unj8KPVo5ZHcswWaKsEJQuS7Y5YiwYYtQMu/f4=;
	b=N56wY3R06h3qT35im8ZJOkRg2WSS6cWIfcAc8G2gBAzZdzzCbfam2tTezT1IfqGb0NhD
	 suV98lYGGgezTDgdWFfGOZXCGb35UkjG6Kh7rToWoGn9dA7kY7Z13+kSAtFhW/ZtClrmY
	 aLBhNDZXr0wqsQPPW+G8iJ4+pglNMTZt9UuQFA8gZBHqPiu+FxSGCsc6MlSsq3SoN3f42
	 YMlfUVz04+o6L/kj4TbGoQi6w5oCrGhP0TP9IxgQgxORz9CSBELVBjWa59JSCO4fGc73y
	 t71mcnK4y+cqNb2FsbrtfF1IgJt8MwJA+dFBt1bVo1jeP2J1MjZqFvO4rTaIcm+QAew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RfzAyAkF;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA09F606A32E
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 13:46:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA09F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RfzAyAkF
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-492f0a1b685so7578522f8f.0
        for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 05:46:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046401; x=1796651201; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oXtG7unj8KPVo5ZHcswWaKsEJQuS7Y5YiwYYtQMu/f4=;
        b=RfzAyAkFkpDeuajRYYBq7xuJvCDgC9lfAxFpa/BPhI/RZR5GEeW71SmnlDEO0VvoQE
         Gj39b0ckstiT27GD1VVn77ntTk/jWATG5SJIt9SUVUzIayaUZGBZPoeMFWmH07BNwLpA
         mIT+AXLIHUqWriWdb2xXmby+gsDaSvQFNOp4+RNM+DYWFI0PdTCHBl0ll6ixRvH9kBQQ
         Ex8R0zpQAkrjvvLAU8TaQYNl5KF4NvmECcF7CQ/kOAN4vtr/NyGBkNv95U3Qgna94Af9
         0jeuhi97J1x1YCxQgfD1sMgC0VZtvNB/O3TuyPiFpgNu9YGEGhaYM8Kv+apFxKDzmSw4
         z1Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046401; x=1796651201;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oXtG7unj8KPVo5ZHcswWaKsEJQuS7Y5YiwYYtQMu/f4=;
        b=xnxkHW3T2yOSQBVxISUsi5QhU1nF74nWWTcsGa9WNn4jJc/8X5zum7s6/4Ww9FC396
         1bRCqa7R4whfrFJ060kSjLwvEphVExbLDP3/k5JnxkziGZUy1gX+fF9Ge1uknLdrHXiu
         rHuhJkmTdyJUH1SDHskZkWKm/J/764uSFZFYBFLKu4adGMY9Zm8QNxpjn9KkDuvfMqvK
         W+oRgqYJaEIIlhlJ3uDwgez7ejwlzHoxVBl4gDWnMGwoCmhe0P3ttcPLJCHS6r9bcGhe
         rhmfltXLVsKT4EWKu4VdmgYHSmy50PMetKnVsNvD/IRdk0eUH4ZmBL7Yqb+OFt229UtX
         Z3RQ==
X-Forwarded-Encrypted: i=1; AL+hErGmR09HZ1/9gPBocFBkDmggKz3qmNip0LPCDfsVNNGAAf+8jzGTbASK6KWhttOvqQCG96XfRw==@lists.linux.dev
X-Gm-Message-State: APuU4Z9j+FnbRBr/vFu9fIWWAZ224O8Hdm4Ld0g5CmKiovDZuKzGtPI9
	B36yI+Hf2cuHBMZbhHn5hl+DSv1pF7kDNBgZYuo1hngEIi86QFv2/5KA
X-Gm-Gg: AZFdTZfAUEhFzzsusFt+MVAZGlQGc7J683o/9qy7NKsNnXXDzHIw7Z9PjuQQrb++mWB
	IxA2wFku4WyePBFAz7s2TqWBDFOh47Z6XPJQ8F2MKI9jDlZhF60x7iEThbyYv1yLAJIfkQ3NSr3
	CocH2xE6Ses+N/5TfSRHRpg4dy/6j8PwdSSSAjHd9vkCBa7Qo+WC4D8Z5KyGLAhTikMEM3370md
	S1ShwfWD9N6D8dkO9IBGXCzcItK2Czx20SKgn5LeR4kqgYPJ4F6FT/3o9P4Jr4tSKyxxcce9XMQ
	kp5vwL7hS/LsBXoF0SPU0RTFAGnHehb6KArBD0ey/BzAQhaCqB7AVmUKfbed276ebBXJ3Q+Y503
	D2Ej5s2vj9R4BwRd7ltXEbx02v7P9JWeiqarclSoT5D9C3ON6WRwiBNr9o8ktI0Bg4iXuZGsIkn
	J6qx5nQJTMhZBzCqsNO+AxM+PKJlixCPoFeak2iV/UeyD+cbafqTpV3VQhHFhA74ibbHDRIfBq8
	GTLKAOVUdZgZ9wW1lCWQtI03rykzb4asnIboAnEt/rBRYIIFfHMGzB+JqY42R/C+4zhpI12cq6w
	wnBnVpIV7WniahO1mhpkg9SX5RKRKpt60fawHQ==
X-Received: by 2002:a05:6000:2313:b0:490:50c1:f359 with SMTP id ffacd0b85a97d-4abb4d70071mr67707506f8f.39.1796046401129;
        Mon, 30 Nov 2026 05:46:41 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:40 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:18 +0000
Subject: [PATCH v4 04/12] dt-bindings: phy: qcom,usb-snps-femto-v2: Add
 Halliday HS PHY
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
Message-Id: <20261130-halliday-dts-v4-4-8bd36ef89b74@gmail.com>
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
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=961;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=vc+yCVm63yJiTEyLJCU/ghFkRJa2TidHkMEEWzw/3Gc=;
 b=gWwu75RZh5tSMl+LYVXf2TolDngGBrpAoHM/xsVJ48w29n5sjrD73YTwLIcKgcOqmjyH7MKQX
 QbDOtEB2EWbA0hESSqCpNj6Bc8a89ixeBkxzWBxGFhFJRa9aDL0kdOb
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the Synopsys femto USB high-speed PHY on the Qualcomm Halliday
SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml b/Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml
index 661759b25064..8ff1db4a1d79 100644
--- a/Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml
@@ -22,6 +22,7 @@ properties:
           - const: qcom,usb-snps-hs-5nm-phy
       - items:
           - enum:
+              - qcom,halliday-usb-hs-phy
               - qcom,qcs8300-usb-hs-phy
               - qcom,qdu1000-usb-hs-phy
               - qcom,sc7280-usb-hs-phy

-- 
2.55.0

