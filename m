Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912498;
	b=xmCGMX6jBEX/uVTw7W2UtJMiVvajDhvHD7U3giPEIqdjDZIDAhYpsM8ua7R5JX+4Jcu3
	 sIKknLMTCg7i1UJ7eHkbCK4MJNYgjc1A9kkwf3To7DJyJHVrCw4AVqnnawPrYbcs0p4Rq
	 SP0llnKi8Ud9/Fsz/bPtrB/buPwFzTpTIdwAD+c0EtVFEjjJ3JXEmoQArnS8MJXSujvxi
	 2tJIe3O+Kjy+1ecoJc24LqoRFoWkeIsMPD+SmeMa9i+E7FHvvmMniONUGbzK2i/e/Xuqo
	 1y+8s0dn10FIsQ41bVmsw290Y1SSHMkTAcwBGcVm0ZFdBTeJEc7AUCT73T86gJ8xFcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=C+FB9qQkQiUEgrB6mLd+Jt7nEklo5eLW/2uiK/Xel+Q=;
	b=gaExfPkzNZ74KDd+WW7NDq1ce7+MH/ExGmorWWPrgQepzGS7cd+F3b9NkDSFrbT6CD/S
	 yc8qMgy0pJ5n+M2eXL1I+L4kUY9jWsK+su1qeyEUWJZNEa1Bg6jrK5rPf83DVGLJYz/NQ
	 SRMtNL5ftorGJRB5TLFKqkAEWFqCKCYiObIhIlUCKTYJTpR+8tYWVmkp+N/bcq6XNcvEu
	 epKy20u+9cPnQqVrJS5pIh0u+1eqGBuN0vgb3Ms0zowmqaZELVLSpoYzTyo3x0CRz4nYf
	 U2q8l9XJFYXnGYhs21N50A9GReTT0AjYmmUD9G1wANKgv51DixXi2xZ2lJ39N/am0Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X0cOL5h3;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 502C1606A33B
	for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 14:21:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 502C1606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X0cOL5h3
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so1389495e9.1
        for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 06:21:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912497; x=1797517297; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C+FB9qQkQiUEgrB6mLd+Jt7nEklo5eLW/2uiK/Xel+Q=;
        b=X0cOL5h3DPjuSWchmN6FEWVvE3C6swGkOYLAG0H/P7XPFi0ohJV+umoao6A6pQ83MO
         JFiRi68sPJrDgOcMRXPsURNgDCa/YQkjcIRdowCT7cRRs9Dj2EsutBLcdkUTWilpsulS
         AGGjTnEhdl2S9afe7g+KcV5H8BPNSHBTNbRRaBcBeuK3oxSh30wmcwzB20nlRfdRvE4j
         9m4gYblrl1qimdEg8iEIHGdhziu6K1ksmyKKRjXGBo9mx2pKBQTlQC+uOPUufjpfmUA8
         xVIKAV2PvTkqHU5XCc/ZMqeTOXQha5jj2NGXP6RYH14YCbudhi23FsidJCU9saxsCnAI
         zLIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912497; x=1797517297;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C+FB9qQkQiUEgrB6mLd+Jt7nEklo5eLW/2uiK/Xel+Q=;
        b=h1pAcrSeHatram+QrTjldB4aUa0gGKGgcSIxKjNKaJiheB/M8BCnx6j11HJFRO63rl
         y2gQflvd0deEjjEdTrX+tYyZ2R/kK0deu3M6WtfHjcbrcB+TmuuaNoott6lIqj8mFpCv
         tEopa4UzWchMXTChIf8V8lMPku4GtiDqThenyiuLVfhR3K5EGzwA2dh0X2F0lz0/4dEP
         OC9QZhHVW5ODP0c+T+keyiZmXfVHSKRU5t8KLS7wi1JyBDUaqFdRevqUw4R9JPRksZt7
         pIxle3P44gSdzodLjf09QFg2lWayxpKfv/yyPZTIPWmf1QEZzbs7bVRkgr6vAsKyjgA4
         M+Ow==
X-Forwarded-Encrypted: i=1; AL+hErGsHtu7NNtzwu3PID43oEnRCi5PAQNDnwwFaC/GHhK2vFFhn5M1TZd+I9EjT6t1ll8wXkYa0A==@lists.linux.dev
X-Gm-Message-State: APuU4Z8uIULz2iac+PxHJ2ONTROEnD0gvo7CxNjcLfiD6jyzOc21OvQi
	uQGRvZ3OSf33pUinHRY36o6xdSokQd4H0UYki6ed5MAFUiQeO8Bbs8Jf
X-Gm-Gg: AZFdTZfLHiJ/Cx+9bYKEZjy8TVCIZ4I+pxoRRYPht9a0T2YyPDRPL/htZB0ndhkhUjj
	RlkCEBlcsUMq79ReExrtYQXU/mc1HgmcZJrubPyyedSuGbAzpojklJnX/zCvXndviSuTlmJ7bFZ
	PSTKQ1Ah+yyMAPcVAXBTurh76QkcUJCpoSv7YXQgU5q0ht/MMpiEk0elYCG/n9SHnFd4lt7MEjF
	PHbSJp3Jj48WLNXP8SIf5K7HeyVzPCoMwqTbpr1WtUQ5z+h6Qy5M5znIhgA1WiZh+6c7bA5Vicn
	bji5yLRap1jIsHK9NXiu8MMudlrxvyogevRLa5LZe4k0N25y9le66C9SuVTwlYEr4gkdINlI9Gs
	5+34uTvJ+RGoCe5GHuRHYHyh8UsKVEN5opAitIJYMkJSBHUtAT7hrYdixXKqCUqSwYSaLEIKxsX
	rY05s5oN9al4eLRgXugVAwJpjoCST6JWPlRkMSbl/o94NCtf/Y9L3r6uRZg31qZR5dkEYtM41eA
	ZyNZKOmj5NvcgAh5+oFFGlXBFGnTXFSGOIRdj6HkD40JVQZ4SvCtvCGEVxptVrKj8dMi/aXsGnk
	zGCsYI1HT10Xg/RKzhaPmpJLHVCAEk3neFgOgpvDMA6EDtTxhQFOdH4OI3+NcjPvsG7fP1kO1It
	41FfxJeR49Vs4FV/deAVl7A==
X-Received: by 2002:a05:600c:8107:b0:4bb:aa4f:c022 with SMTP id 5b1f17b1804b1-4bc0eccb770mr115312895e9.2.1796912496658;
        Thu, 10 Dec 2026 06:21:36 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:36 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:46 +0000
Subject: [PATCH v5 06/10] dt-bindings: crypto: qcom,inline-crypto-engine:
 Add Halliday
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
Message-Id: <20261210-halliday-dts-v5-6-43cdd5b695dd@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=1025;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=Gx6+oorRYQxdJ88+wpQwCGVo7rFRDE93IJC+jVTJI3c=;
 b=vHyrGsk8Xs5lXX4jMu9nh5UixIweBLHnMc7a5tiyvLVlsp/HQWXzPE+Xg5c0XnR2vmx9cttVU
 EQnauaOZ+8kB8pyGeG1XUdUJooBllDvU0xQYYE6QdPLUS2OdrrkToME
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the Inline Crypto Engine on the Qualcomm Halliday SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml b/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
index 51068bfc7af6..233edc9afcd5 100644
--- a/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
+++ b/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
@@ -15,6 +15,7 @@ properties:
       - enum:
           - qcom,eliza-inline-crypto-engine
           - qcom,glymur-inline-crypto-engine
+          - qcom,halliday-inline-crypto-engine
           - qcom,hawi-inline-crypto-engine
           - qcom,ipq5210-inline-crypto-engine
           - qcom,ipq5424-inline-crypto-engine

-- 
2.56.1

