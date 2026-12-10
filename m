Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912488;
	b=4DI6AMhJSkz6EOPTKiSB2fowIgzHSQpMHfjqHzbH1RG3YjBv82NaNlyiuLy0Kdx9yUdK
	 uMrSJXdPQ4VLmVaD849gpjSS5ak3WEEJBWjQlqiw0yqlLuqzH4p4whIjaap6IZwW9PL95
	 QuwF/S7D19aN9F3c57R+kJbXGxHpoYS5gezTMSJ39pSYdS4V8LYi+kxepD+ZyUrHk9nVh
	 Bt0fIr5J69Ajka3n8e+IPs8NTRB5T63CoZWUQRL4Z/u6drCUr3E1JFDuAv1kjs6WZtiDW
	 ixFikI0Vmf8FmabOcXr6J2jYuKt0zPls/qX0Rng9BtnNJsCKq7kJrv2mqOkwVM0bfaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=B5MPFshmyNNb5frNlAfFeB/EX4s6XS4WaRNPpkFmhEc=;
	b=bllE3M8QaYY/dXcrgS01HXBUBj76D42G3saueya57OfEKtd9b3NamKRYLJa9I8tR5J2h
	 Hi1ZqhAuc+9hkVb4u/b1SCj4YEVWoPG4VwiSBPQ0KXBBku4tuz1caEJOp+K5heB14zbJM
	 wIdQYfm+cJurB3EdM4BbUOR34yqtMAwxuz4evhzrBEfs/lyic5c0t7zdWvt/9eecWb4cR
	 AP3+kSuoj/Hk3aCbe939+ZfH9frchijmbbGYkGvGoAvNeJXiM5E8jFlYVNDmbFXlDUZqp
	 BR6IlZuGmQfk7mUBGsfXFJfEmGeVJcjgOsEQZy6ts6QhdV/SK/agP8NP2xkHSjx8Z5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KhseICOU;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACD49606A31D
	for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 14:21:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACD49606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KhseICOU
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc1e2f1123so8000645e9.3
        for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 06:21:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912486; x=1797517286; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B5MPFshmyNNb5frNlAfFeB/EX4s6XS4WaRNPpkFmhEc=;
        b=KhseICOUkDcC+4qOnYqB0JG5rkoORJEDlriR87CPbFncyIsnMsskY+fFDHZxIbCNJM
         61wfkZvFEKhJZpR4ni3Tw53yAf6F3iK7c/rNYTupj/rYCHj1Gn5DKkau876Ei6yRWlru
         mbhlIRPdKbGpTKMg5tOFZM6qFUZLivopNgeSQYSYuHgOZr7J7uoAz9e0RO8jn3wLIPQF
         5KUNAyD39+EQ/ROOPoLUOckAJLcCws1H79j4H1rO7Wu7LXzzCmjPXrHdEcy+Q/R6vhmx
         qR3uLHkhxQyoJYRXlLDiYyghaepK+tFih/VFkiIIsDqrH2LvVlk7TZEKykzuWBtdRcrA
         XFjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912486; x=1797517286;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B5MPFshmyNNb5frNlAfFeB/EX4s6XS4WaRNPpkFmhEc=;
        b=s7l/LuMHMw6ZPutXU3wRX9Je7CaakkDiXovJWBt8rGE1V8zW9/52AuN1f4PpB3EjRR
         /xYKhmzMjfnl4E7fJUEDnvFsx3SAVXss+Fdy2t3DW4bvgYF7D1l809Lv/oxZYRaQwd/Z
         J69m0F1OK2zO8RaY2g04h/9sh8CAhrWFSh3UzinMZdtnOoCTLkQx2Od3H0SGCp9wSe4h
         i0C3YbQrLUuvVfAcRF74QmBDqvpJgL43QfCHpeFeoNSp1ryY17pXYAA9dQ2ayxEj6tBa
         /SxRpPjHswHLoBP46rbQTGtKwrgF+Vz1TSyfxsrYQ7usa+4oW4PX8HtwPjRiQUJRxCU8
         8wqQ==
X-Forwarded-Encrypted: i=1; AL+hErET+i89CjewvT92zvMOf/JLV7z/59IpRq6BlAcS9rbGnjrBi/V20ZH1Dyds4TsJkNWWT0XI5Q==@lists.linux.dev
X-Gm-Message-State: APuU4Z8l7zBLcW2qmgu2DEg77CFS6uOg0Uviewt7y4vNqio9sQiyDBN4
	qez6P+t0O10X9JETjqJzjPdw/Dv84erXgXQRUlAAJ6yqDJxYUBg6M6VH
X-Gm-Gg: AZFdTZc9qNT4ZIlJfKCtwulmTlbmRNdcpQJ5YhFZnLvStiPEjMQXHOOcvx/wlav2hE/
	zrNqB+x8ugu52sZYkVFhehj8AtKcIK5oMaZjVhyj4A/heLkwv4NgwrBv809HEt9HrP+2fZMOjhb
	sUSDn+j6Zg6P52GJT7FJH6YD/PyIcbAY9dFS44Ld6lOLZQ4dUOoL1jzDAz4ddMxOxwxJN+i64Ah
	bARDM1Tswrk0tKNZ9PqrxXUvaQTJzkdhDnU0FpqBq7j3xlcidQ7JgIpm6n6tgd9BIwxXB9mDv9L
	1NCIyjLxxJax7U35VLh5FtW8Vg7DXJEttLQnn2MFTGaa9VwubGK61J8lawEvjHlh0ZOSjDyCAEm
	l+HRblLWJ7/jtpC7LgsPfPmZ9vp0Fvdu776yjGlH7gf8jgfLCSr4miXE5Mqk/XuUc+J2y6N8yOc
	U8iZF9shBHvNl0GIUT2M9JM38tRxypOYy2Fpdt/RwkoMXS+RJasy0ch3ghwfDN7ynb4me12cevG
	0P6UY4FuqmmdIRmB/y3PlWCYWQ/AkUvGu6qQ0mo21jO5HMm1NAuWz967Mh6IH84IwLr9GHJlSSJ
	MbXg6NBYsslwdoYdusBdfjg7fdfipgCRdIeefYq66gM6lQLzQfxc0A4CzvhyxOWBEZ1gE3PdE/d
	A
X-Received: by 2002:a05:600c:3e14:b0:4b6:5dac:b61e with SMTP id 5b1f17b1804b1-4bc0ed34192mr105093825e9.32.1796912486172;
        Thu, 10 Dec 2026 06:21:26 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:25 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:43 +0000
Subject: [PATCH v5 03/10] dt-bindings: usb: qcom,snps-dwc3: Add Halliday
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
Message-Id: <20261210-halliday-dts-v5-3-43cdd5b695dd@gmail.com>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
In-Reply-To: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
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
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=1362;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=T6Bx+QgCplBIk44s1jvyUqq7jPtQUkU1NFN4lnle33E=;
 b=O1gySPIwtLowUedpMEFlN/aH6fNi3Ep9NiN3pyQC847Hdb5s/0i79f3A+vAMrS48nZIf50QtX
 D/TPyVjuUQ2C9PoFYD8K98j4zJ9BOaedvF9nhGpbDPZGFIw8qjycwaE
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the DWC3 USB controller on the Qualcomm Halliday SoC.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml b/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
index dcc60562c585..1aa7a35ee226 100644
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
@@ -210,6 +211,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - qcom,halliday-dwc3
               - qcom,hawi-dwc3
               - qcom,ipq5210-dwc3
               - qcom,ipq5424-dwc3
@@ -573,6 +575,7 @@ allOf:
           contains:
             enum:
               - qcom,eliza-dwc3
+              - qcom,halliday-dwc3
               - qcom,hawi-dwc3
               - qcom,ipq4019-dwc3
               - qcom,ipq8064-dwc3

-- 
2.56.1

