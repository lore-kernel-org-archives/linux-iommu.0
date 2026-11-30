Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046398;
	b=gtvTtp0Qa1cmLld2U1ijWyxbkZf24I3iQc3XKacCjmiC298rV737w/c5ecxnarEwLRmH
	 TJYTAQk1iEi5T2s51S70mZEkATdSG+SxTyGALaZZevKCwvg11Divm2OdD3WaJzoRvIWUY
	 XsRe1Vt7uuqsLBJYGf88ELCpJnDALxbZvGtrF2TVUXuTtHpawJu6aolASz9sqkRQ4LVt7
	 BnAqCXFFLz9otGonrIeAO2foNFH4o9bn5P7+WdobHuHdxaD+kj0HuZH/24AP3Tb6m0oYH
	 U441LAWrx6mrQSUIPSy29OQaCjJ6F0B8NzGOAiUTQwPKpVgkEQPokx3VJ9RDvv0mxRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=TFgqKxlazYIiygHGpDBq+o3O+fyKWKSRL7cBtsKpS80=;
	b=q3//VBdcoODScls1SEE5Q3S7485pQHzQAWLFCI8trGfFQzr/PAJM//Lxi+PcSPaWyJ9P
	 xQ4D/pni0j38gWSKNX3zflQnamtDkgOTUF1Ekr3JozTZwwaFgXOd820F9fK/S9rjQ8POa
	 w53o3yRd6fbmaYySrmrzKUGqwhPg1UiH6nPiA6Vcr8TLbhXs6FjKyv1FKL7T8h+R++JiV
	 M4ftKVahJ5JeOpSuW/MTJSg+nX+UvEdGJjZQrYb5bVT7FAq4l0unjfRPM9ZRF0EtTu6bh
	 MybV8ACHO9NvqyyW7MEUED+kSIPqeSa1oq4Isbsg1FxhHcJnil6aC/lDoFGs/37Y5FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FP3SXXH+;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F782606A32F
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 13:46:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F782606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FP3SXXH+
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a358881793so5557787f8f.0
        for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 05:46:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046397; x=1796651197; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TFgqKxlazYIiygHGpDBq+o3O+fyKWKSRL7cBtsKpS80=;
        b=FP3SXXH+MWzHvW4i6GCD4JMpaj7+g8Cgbaw3FQZhYaJd3UaBzMG1RmvTBD0swbCqZv
         EShTXYBXLYwkN7GEBZXX1Vqg2C5LAzLEM+eA7EVKg2DgrTqYu3QS40C3oIZmrvQ5TXV1
         k9JSpKpekHFoeH3b6z7dv0Ssqd5ov5b+Fhy/ynFhuYXqv/8U9j3/vBFoXzVylNDDJAuz
         gkLYp9rRVa2hWdk3LSWiZ0upyVxKv+F4wOrxt1gVpJ6yo0iFEacPzhcTE0W3SCY3J8Ff
         tgHxMfTC7x89MNFFp6+fyx7xOJGJiJm8fVxKX6363tzZVW/E6I+xDNGg08a4Eo29JKAY
         bnUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046397; x=1796651197;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TFgqKxlazYIiygHGpDBq+o3O+fyKWKSRL7cBtsKpS80=;
        b=n2dtymsB3MToRC45L61ul20uksf7y+u9gGLDLgfVYjX4uMgEEgrZFxDdkI7GXziFhS
         /FBWx70V0Ikhf+6gFpamFC7vOnS1GG03blGqapw7XglJJtlCNHF4fQY/6XmjWUwDTjO+
         t9K63ExQIBJYW/jveHm5psKwKD55E2ZKwZ81HbeWhOdEDiTb6fErKpKQzQka58nf40XC
         sAOq2KLqDCMwN/jSdIvAdX/1pY044wXE1Td1MO6QPItgl63y/FE5jc9C0vUGV2ZDL8tH
         IF5wCN6zPUaQCX1+FLQUYvDPCOOocVCgb7uBVLe26GQNLkRZcfMiENr/aTor40ZQKdhn
         6uxA==
X-Forwarded-Encrypted: i=1; AL+hErF1IgC82p1iQBqviLYu8eeH12/XYvMa7BOHKs+q7tlsrAhd9k03Q668xAs/U9IF3JUz/m5aZA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+7Bl7zN/KarxO4z3eFV1skAXoqX4McspnC69tfdpikQXsecfST
	nfMopOOWVygADbZLAM1caq1LCwNQF4raXJacw8qJhUlAcmaEIokwdM9k
X-Gm-Gg: AZFdTZcnvhyaglX26LibNs0S+IlMvGHbCed3RYSN+vUCS7S+6Roj2BdM7dXtt5apVLz
	D8Q41FG/30lC663GSCqaep7sm0O9hkvxLODMLQqC1Sm9gOelqospOtNiHyNKLWTVHu06KKdStOc
	zSPMj/sKmIMRpUrCy4RiH5wtBwN+SaPoFgfW0OnPoc6dWrIB1mGbByAUDJujdZOMB8RTZvPTA+h
	7qum3FrzxmWrl1OYfKSemtqOpIJSTZ/tn5h9Fum6+gnqE4falXX4VWsmX4mRdlRKYDNV7LRrYvk
	qyBs7zXQSd8WLWaMmBq5azm6IHRjWFRAG/AQDGBxHSWXi7YUMh3euppqpK5jajhZxXTyGEDwWX5
	rSWCILZi4trV82R90yoa9sjGXkMfzEGL10B/WJXikRuzgSXCqbgNpkhuVd083846SCm2A2BeNAl
	Wc5udE4qkTEsvPUr4wUxAj1G9c4afVQEh9DFwYo7z8F2VEzctTBFef+1nTe2ENz9ZfRsChBrVGV
	n2J/0OeyQFelpfKHKrYsu8KzBA9oVyjeLGhnWAo3c63G4S2bfV0bfgVUVlFGoQ070rQ/DKm6TLT
	prRNq8UewPab8H0ndP1YlAYdLN9B08zQ1vKxkA==
X-Received: by 2002:a05:6000:4541:b0:4aa:d196:f329 with SMTP id ffacd0b85a97d-4abb4c7afc6mr44969395f8f.27.1796046396728;
        Mon, 30 Nov 2026 05:46:36 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:36 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:17 +0000
Subject: [PATCH v4 03/12] dt-bindings: usb: qcom,snps-dwc3: Add Halliday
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
Message-Id: <20261130-halliday-dts-v4-3-8bd36ef89b74@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=1362;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=rZ5xhc0Wj0SK9I/jsxkVVRd7EbEiuk5dcQZat95a7Og=;
 b=63RGW54oqAghAAcp++wpsuBx7AaMm2YFPKPJTtHulb1XqrYelvCChi0GVkk63ze1jj7up8xh8
 1TDb0wZAjkPCqLmF1W/5bM7WLbGBFdSDTZu41nxtM/+MpyGcvWqoVlS
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the DWC3 USB controller on the Qualcomm Halliday SoC.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml b/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
index b77c02c64d45..7a8b72d2929d 100644
--- a/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
+++ b/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
@@ -27,6 +27,7 @@ properties:
           - qcom,eliza-dwc3
           - qcom,glymur-dwc3
           - qcom,glymur-dwc3-mp
+          - qcom,halliday-dwc3
           - qcom,hawi-dwc3
           - qcom,ipq4019-dwc3
           - qcom,ipq5018-dwc3
@@ -209,6 +210,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - qcom,halliday-dwc3
               - qcom,hawi-dwc3
               - qcom,ipq5210-dwc3
               - qcom,ipq5424-dwc3
@@ -570,6 +572,7 @@ allOf:
           contains:
             enum:
               - qcom,eliza-dwc3
+              - qcom,halliday-dwc3
               - qcom,hawi-dwc3
               - qcom,ipq4019-dwc3
               - qcom,ipq8064-dwc3

-- 
2.55.0

