Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912480;
	b=CXXrQevpIYe8ZWm2LNZf82XACE77utM9nZLZOvNnAY+Dfr3uDsALc+9/J89OeO+RGZFG
	 AjswnuF9Sw4w4NxfmAUH8na0m3YAgicr1s46Hk9Ste+9+RyROD6P8MO8mw0kIclFz6tam
	 HVFpAkp//qv6cZB2a2pliBmdjWJgUEBgXyQ2FdiKEPjWghAelpca9MPlwDYrCeDTDadpN
	 70vt8cBxljOF9bBbg6x502vvtcY82EG9AVngcA844GUZs4teOPiCckrKqgwKqg48tzfWR
	 YjfyleWX8JJWafC7YZJ90yU5b8Eo+/imhtadJuq038gQRw9/jJYrVxVw88Hin+gkAiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912480;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=NICokERb9gzSMGVq7k8tAJ1/zfPc/1eYAgiUPKei98A=;
	b=bPOQQaG1ugz6a7MLMxgzGdj8Ax0gYzKcBEcsDCWoi3vBvdzxRVv3sCIhFe3SEzcvx8tq
	 4i1m1ATZ/ZFw8Wc987KnwEuSUzI/bWVbjFURsfEZCjwTF3AfIIGqNPo4ujnG2k76+4f4f
	 aF9JM9Y4tyBGOoyWAKItcAEAtG+yN88FdNJ78NnASjIaWCO9rdCiPIqmktmsm2WVxhhg7
	 5M8QTg1BniIYAo5lV8Kn2BCH20lkTohJ+jENDnxxdWg1dEcA5SyaWzpsQMn4IN4pNemeV
	 NCEU+WV3XgYE7EqTd9z7xSUmLYl1QyhJfTmOUcIZkp6vdEXIRVc3NWTzv0IEZb9KLEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tphY9Q+v;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D498F606A685
	for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 14:21:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D498F606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tphY9Q+v
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc08ef4666so9370425e9.0
        for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 06:21:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912478; x=1797517278; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NICokERb9gzSMGVq7k8tAJ1/zfPc/1eYAgiUPKei98A=;
        b=tphY9Q+v4zS+aAGzDoYWelr+dEqSuuxtZ95My2FCOj458CjQ+UVr7CMv1ZYq/CeZJW
         JaKof5PrJO96rKm16/KPo9lRRWZ6d6pFTXZ+g4cyiTgJPkobruAib/ZTCsmOe+TLEH8k
         2NxRNFNg7J2KbvN93lUT1MYoNkOJlQeKjIVP3HdcogjAOayLcJjWLx4LiH6SuimWL8tH
         waPQZkZyc+E4NHU7Hn1i2TixWwlZbUZxN7RNRxCvh8fPoY4caAXnyisiFnzhE/ptZVov
         b6mk1OnwfQDdVA7KGeTBZumAZjyIIweDajNvvbgH9r0hRN5JTIHJBLmwHG0xBe7KdddB
         EYVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912478; x=1797517278;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NICokERb9gzSMGVq7k8tAJ1/zfPc/1eYAgiUPKei98A=;
        b=T9UuIfpougr4gRX7Yiv7nnVO9o83/kfENNzkGVWjW7UJ3RxDMDp/r9aYJI2HLweJas
         DJeu7I2msLFlHos2RzzZqwBkXSc7KbACAZVnLZwzyxRYsl4nXHRSKXkaHUWVVyWohpV6
         q1L9B53XUWiuxUqiRBohE3vU1FUvHNTZ/1Y+rmGGm33K5rBsgSPTYBvTmiHRwaDL+nWR
         ST8T7ZzWHwDPpJSGh259VF6BJeNY+q4P96jRCJ0MkQ9BS6y7/ZMD6JMmlmOfj3oimdp6
         jv1D6IA4ing9ZdsMqgyTu88ASWwKx0tuCjAEs6LfyNRE0h5wcRcf5bUs5MOgKsosukW2
         opmQ==
X-Forwarded-Encrypted: i=1; AL+hErGooVsHKWhnETVEGCgjBIrKAMGSlacI1b+2JLFj0gixn/Ep6oMAvmdQTQAx9ITvH+llFrhZaA==@lists.linux.dev
X-Gm-Message-State: APuU4Z9TXJl5yngfkH9vdvhn6e8hWDBIUYQ6okFdVEIhdaXqnutpQoRv
	e7+Q3GNxbPeeDn5z2QvYqBwg5XFZOVUt+8hsDDs/LUkso68/Wm3Snplb
X-Gm-Gg: AZFdTZei0u85t6DAvZEOcYAIMCz7j/X2hf5wq1eLQTHp9xZxG4s6uflqTdx61MYfMjW
	suGw5Dve5nBackdQpGqWJEeXl4dC42BD1gWJueucHMsm2T3lINkVf+2fxirzjiQzWVQeSzw+AHG
	KJHJSumRwOTxTWbXC0KnZkqJ15R1SYmFw4NVmmifG5LZeNFAhLFxjY3TXl/Y0XGgOwOL09OFi+y
	VK4aj2VNPg+Y3JDFH0BKPti+y1/q+vElq947Ro3Ev8hjgAkccBUox7YBGx2WHoIjZKa1VqqxRMd
	AqHHGJ8FKSTt66tVu2Q7kiY7ZrTaMVoFhWUngG61T58hboORy+0ChR1HYej7uSBQoGYxd6dcwjx
	EFnR4bEEMP3hvx8FzGSIhgTXOg4adJM4dNSF+MFiQ35NHXwh+rhbaMW202s8u9OzDYqKf5sCbWC
	i2gNo8SKLHo2TfAGdbSNoD3sgBdQ2ObXQxhYOjA32rcBjRts0iRD1rRQvPgj3zFHH+DRoHqJ9EQ
	SEA8kGVssx7TLM9yfhb1jyFb1p74u9JWpvfbwb8UVXme7wuDLUKHjrcUiN5wcPzAFlnAnSq0VO4
	krJWKyLycRXy0+L9bdQsAJ0LZBpE6sU2boHE7sOS/gqJHa6Nw/f3uTS84UFBxNFlKmatr5Z4Sxk
	Q+zVmNp6FVDSwZcPdGQitDA==
X-Received: by 2002:a05:600c:470a:b0:4bb:ab2c:67f7 with SMTP id 5b1f17b1804b1-4bc19d60ae7mr52442275e9.8.1796912478068;
        Thu, 10 Dec 2026 06:21:18 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:17 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:41 +0000
Subject: [PATCH v5 01/10] dt-bindings: interrupt-controller: qcom,pdc:
 Document Halliday PDC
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
Message-Id: <20261210-halliday-dts-v5-1-43cdd5b695dd@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=910;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=Kip4egCvC2ShmIl9JGdEFwxfnwreF5bGvxZlW1rZN2w=;
 b=4Tfk9/RSFflOoqE8RTVKApbIG8ClOnFJW+ojwBmm+AQazZn/WVUEeTNDIxtifGTFn+DD2UqNr
 QAVT9hioRWRC7VlC0IzbOCnh3LJkVJfn6TZX33oYsJ7QLortWMBlcs/
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the Power Domain Controller on the Qualcomm Halliday SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml b/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
index 8401d3b48e0f..cf20041e86c8 100644
--- a/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
+++ b/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
@@ -28,6 +28,7 @@ properties:
       - enum:
           - qcom,eliza-pdc
           - qcom,glymur-pdc
+          - qcom,halliday-pdc
           - qcom,hawi-pdc
           - qcom,kaanapali-pdc
           - qcom,kuno-pdc

-- 
2.56.1

