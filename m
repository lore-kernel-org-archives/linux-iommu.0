Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046407;
	b=22boOJ9+7n47KbxwUnS8xdV/dqIfpKo4KK/2qCP5eirw+OrVtA+PWDOqgrOuJUl1TFNz
	 5HyQjFQeXndfrO1djZ085nqc7GTviF546b7+CJnZ5E0uvVpuVsyQj8P6XouqN+xNS+TN4
	 PahPS5z5jZFDRdGgjaio5PsZTgH1Y5S+PJ7Ib6VfgqQCJ+/Gqw2FRsyf6BfYiKHwz4lnS
	 9GDXO1eA0ODL0B0EQ/UvmZCwCMvS3WEI76RgGdhi9pnGhffF6z88FJugrQKdT30F9gqtv
	 PYgfj/863zxjnRei1ZhaeA1N0MFA186tQULY5D6dXjb3T57QuYU8p4uMlfo2Y/Mdh/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Qj41oco+fV9s3p+rSbInvqyHiLCYdw0nt/lz84zuf3M=;
	b=lXKmMPv0Z1qJ/y5iyCCw6Rf2lUzZ/mYJ5njMPkm9vCWyrBjEIIITXaKXMJ1LoU2ule04
	 vZ6doeYcFpxS9YTkVemtUIzZlp3Zy+l7AZNmxBBw3hWcbI6WM9CG81118iOAG+Pz6WGNI
	 0gKSsagUpemgAgacDnabg2y9TdJeIsWK7nZfPN/pjqghSrVTN7W0gjdtYHg4VljmN8W/k
	 hb1tVrzb5I23HwUWxPa54PAfoX8xLF2cSQWVME/XbQog1U7m29wg9cYk4nPKqBSaXYne7
	 AHNVaAy/9f0UeJKs6Xx9B5s5NXtLwrz2mlFvyWiv+0qywKhsRueEt9rn3mUtlaJdA0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ss1Zk3Gf;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27372606A31C
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 13:46:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27372606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ss1Zk3Gf
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso100628555e9.3
        for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 05:46:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046405; x=1796651205; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qj41oco+fV9s3p+rSbInvqyHiLCYdw0nt/lz84zuf3M=;
        b=Ss1Zk3GfhaKrMqCmkdD3pNcj8OQNF1rs118UkKFPTXHcia0i7l93VkaSkVcL/KoVGo
         FJ5rei3HnX0+nLPdqwpfZsW5tefqdx2q0PpZeXQa67HFtMwHY9V3nTZlj4NhLvxBXqfu
         +tVRiiaLvEX0MmctzHJZHvV0sY5z2xI93GQ2rVGs3+2C573X8H8CNGmQe0l57Zr/NcHN
         hBXSlnovtqd+6z1yyfCPSuIDErXmSkA8WmkfQTTEMOiGO3hipSgtcC23JEsqDALTLFjo
         1WtjyRp84oP518Zn8c0UTWrFW7qaubfJ0tB1qjoVo8qU6lzTTo+mVGPujKvXYIth1ePv
         2NSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046405; x=1796651205;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qj41oco+fV9s3p+rSbInvqyHiLCYdw0nt/lz84zuf3M=;
        b=sVIeD8XPQ7sbYgMxc624+vdkRnnJYZ8pzH+/WJ8mVuVhXCxMXqtIzHoM2kbHZbj4ez
         0I7dqTH9XmV+YbcVhseNHh1UnBXTQeQctPY2Bs/Z2SiGIcg3f0hVJbu024WS3PMIEUTz
         Ae5VbLZyVMjwaeM4El77IfmCFmw993o3nJfipe0Gh8+AC2q9nlFV7sVwYZWCiv5F/Ug8
         zDqHES9NH08ImEi5X8fMJYDdofmsgUoPdtw9ZhUS0UpH2z930Nx723LpAMQZO2/GbZXR
         RZvWI6EjwapIx96tDOI0juFkAvPpl9ZYOQYyaol6clZRZaiC/LVLy5qb+YcwxC0NJgYP
         AAtg==
X-Forwarded-Encrypted: i=1; AL+hErEFyqSJ2IMBdV6z/tROJblXgZL3iF4uWT35xv3fuIGzW727pGvrEAwyw9GG35ybGai6wp8JZg==@lists.linux.dev
X-Gm-Message-State: APuU4Z80j7HSfoStDqnBL2Fismf4mfnBRtkconhe/jNMImKH96oYTxEa
	nvUwTjc2Pimx0ty4liQ10A+zH06TAvxv6PZ3KpREJVHMwmCeEuClzRO1
X-Gm-Gg: AZFdTZejdJJMoBdgdZO07fFbGs9NLuzYufiNsoydQrfh0AVWXUQcGo//Rg6kMhytvWL
	6b3rT0KG2Fh7nn9UqjM2Z7KJCzwl9B/99Ue6K5CbPPTTPs3GoyYASJ2kY7Kr/HH3eprGWKC6vXg
	UBSVOY8jlhe8u5UOzqPpDeJnWTqssYs+DI54Ju7lQM0G29XbNDDyEE7X4eRu1qdxCmLNRl+vtPf
	SjXcsXuxDe79IPnYpeAskxRKqUBaixBvvW089VaDU/hW12xdmr8gkvdEz9Rh9vo5k1is/hZXGJi
	2XNjLhjlQS/9jXlg1ANo13ANLO0pWyUVJkAbGJJMC4fEhubmp8wy3DLP4co3P6Nwa0tFPSKTzmg
	JR4rUyDeEqx07fXUKkIDDPFjLTM1rNraG6vPih66D6lVO2EKomKAjNkaPZPrp9pWsKcWuwZUBLd
	UqW/f9LzIh5EOivDNLbn9tqfQV5ovrwekVg+l7eXA1G+XhQ92SKPWbs8jqA349cijDIlvaKhSF3
	45rasfcTQVMtjpptWhMp81rIkhS1JmeMunMW0F+oAF+CeB+XbBxdYMn/qijag12xfjfX2fFOScc
	bSG1CY+1Mk2WXKrcubaWjhiGEy3zERnPB63omA==
X-Received: by 2002:a05:600c:46c4:b0:4bb:6a5a:7834 with SMTP id 5b1f17b1804b1-4bb888106damr690779085e9.20.1796046405488;
        Mon, 30 Nov 2026 05:46:45 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:44 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:19 +0000
Subject: [PATCH v4 05/12] dt-bindings: phy: qcom,sc8280xp-qmp-ufs-phy: Add
 Halliday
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
Message-Id: <20261130-halliday-dts-v4-5-8bd36ef89b74@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=1066;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=LnBBJKb9fDjzFgKcPxLWG+G1ECrWNheGC13yLk2PP7U=;
 b=c6tUuELqcxoOegptaENauhi8EkPTQw59VHmF2UXlGQ5nr8g3xZFJZd4li8Vxmq/VjhOAL66CR
 MdchfyHGduACh+Pa83YitVwInYpaLuYqAqAQef1ZD3OCkrA7GRsbgSh
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the QMP UFS PHY on the Qualcomm Halliday SoC, which is
compatible with the SM8450 one.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml
index 10435a0b5230..a42bba9b550d 100644
--- a/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml
@@ -28,6 +28,10 @@ properties:
           - enum:
               - qcom,qcs615-qmp-ufs-phy
           - const: qcom,sm6115-qmp-ufs-phy
+      - items:
+          - enum:
+              - qcom,halliday-qmp-ufs-phy
+          - const: qcom,sm8450-qmp-ufs-phy
       - items:
           - enum:
               - qcom,x1e80100-qmp-ufs-phy

-- 
2.55.0

