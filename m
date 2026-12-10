Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912502;
	b=dXJPbyyeyoxYVKORyxJnjqQ7gTsBSmU5A6QRfylqNQxF8+lClCmO+MbG7kSoKnvY/KCJ
	 F5TQN7HtrQkq78O/0Ef76xrV//J9qZmRQrlk32a1cffU3hHfl5A8tjp2CAQu062OIdgSB
	 3qglcrlU9S3cwC/4mDXMrHoUDFjTySiU8QExqC1DDPK0EUtm6L1fjGP4+BlMvvrg5UsUo
	 Pz2ixwMCL8XXf0KyzRjdu1E0E1nP4Aiwy34zy2DN50QjD9FlV1dvEN6DgODXtsv30YMNo
	 35ahgjMp9QnJsR0xzwHdQUoO1i0bOfrJLszUbOrmPbKteRIDC9ejMEu6K/sHp2ij2vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912502;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=nXLN2CZC+bHtRKJnQMzu6RTUr9eespvOBbcrHpwzrpY=;
	b=YCO7SdzkQ9PDRDlGNP0q/XunBOV3+FQ5NsRGV31u5uqounZ6gORJJvQYtx469wGwqD5R
	 Dfx8gSZ+4+FBczqw+BawCSArGMy18Cc4uUcHd+88fNV3X/bZ6j681kNGZpgSw2sI1APYS
	 6wvvKFu2IUG1nzTpM3et6ZWP13LzCdMvyMG/kHzbjD/s5FVzXOZEXt2/2joW/MvX+jOpB
	 yi4DWKFh0E8pe6CkvOo/pqxWtx8M+hgu0bvrtwt7n/gfXo8VSh85BfEcaoBXwXpN2vv7C
	 baYk2euWPZXJINpfXnAcbJ9Qf6sEEFAeFrisfXZUCfv5IOYskm7pZCTak+alYuSBstQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ef8vnXiN;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED5E5606A695
	for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 14:21:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED5E5606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ef8vnXiN
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so7065145e9.3
        for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 06:21:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912500; x=1797517300; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nXLN2CZC+bHtRKJnQMzu6RTUr9eespvOBbcrHpwzrpY=;
        b=ef8vnXiN5kmX2lHcjkoLPvLwCsCd6xSm9BWNPvTbgagvgMrJ2kk7D75rwo60kNI0C/
         4Zi6IiMl5dbybKPeO4kEpux5b/W1LyDSekCvHfSEbUeCmhdOPTq1f+20BIKgkhWMOUYd
         pFciYVPbqdrt1Eqf7Y80Mf6wd+qqvlFO+v34elL5bQLmZfPiAd0blUaiHNOumbx32Kom
         BVMFMurckRj4ld5SGgGgIX8dfFCKPL33EoFNbw/ZGABDsMWq0gMoqr2HlZC48GVTtHKU
         Q0d8KrWFW2jxt6Qakmi78O8t4Yrx51mw8d3YFPo5gfAsf2up8uBfJYELsabUVw6Z1p+0
         bafg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912500; x=1797517300;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nXLN2CZC+bHtRKJnQMzu6RTUr9eespvOBbcrHpwzrpY=;
        b=YcJrOcfE2wulAK2DnPUS0+RHvnZopEQff20rtzrjgu/oBLME14bJGkgQLpEmJ7/Boh
         ruzX2bAhbxIbRYE/Gk1l8ZtdHG2LzCi1CfLfLMenGxVRbBklo+ZrtT52h9osvXEJl9Oj
         t5GPgR7nEqPExyr8jTwX1tpUliwPq26w/C7zEk3LpZ5KzWMOw3UyOLwUPkegncYvgVBI
         poPz5LQ1DS8KwHA2fIkGlN+t8XamhKFU5uqvEc/W1JWj1UK72DJ9HWpmIyA4NFMfs3D7
         JXfSNLAdVuRj77PMvmM7kZkE7O3BcfZgfrUiwWjq+2qNddBF2E5LQfaCLGrKerCUFsmN
         /LLQ==
X-Forwarded-Encrypted: i=1; AL+hErFS1UDDcAuPTxJ8Bmg9ZOwZxQophD34IB5qRvoDJG+Mol/eUGVsfscIQO8hMl49+JfPsq28zw==@lists.linux.dev
X-Gm-Message-State: APuU4Z8P9kngtaBaOvaigbR+vsofG0CAoN5qMTabiiuLpMMoanzjMh+x
	ZKsMPfXIhTFnhw6CdvEyrDK1h9HVSDN3eEmXeakN9XVwopc717qm1FJe
X-Gm-Gg: AZFdTZcN/0zI+WCD5Nm061ULWYhNLDeQyVbpQ95V56sfCXOVik9auvUh++N819KUTrj
	+Om4n+sljO7tYH3dgXkRJVvV0hdbXLn9ggmdFd+G9seAc5oqKHypJCoFKinDYmv1Rxabc6rg1Lc
	GOnNNOmatXt1wndnLCizQYKhaWmNWIm5X2oGoP4pclxUbZXAqODehLwmm8TeZk3J7Tw6YPQTKC7
	WT9WI7/ctBt8cByQ8bQxHS95pCxtIV03u+Ie1OvIT9smjH6EYL8qRrHZ1B54JiwGgx3Qfin53Mv
	LcW2488xBjRnZmI+E7Fgz8sGJvGgaWI7NoDCi49qfZXkq1rtM2d3PmZF1fxQFxbxJUiQqpKeERp
	oTFca9hu8GVyYD+cw5/B+HBbJkz+nfdLYTYnAx/x5yQnd8sMOl5rp5MnJhkZKB+zu5XEfEStakH
	f5x1+M2FO8GTCzfTd1geBDBJqmozK2sj2Qp9r2jqaX5UyMoHxyYsACaP3i/eC+wXd7doKDwT+mB
	oByAVOjcRpgp7lqszIA+nQZfoo5W7OQNwyOmXux1G9L7bbkktq3hq6FeGSF+c7fEjrzy1fFhFEc
	casqKGfQHkahJ97h9UtvpmFe4bnW7xrEaa1vrTiI+w3ImCdFlMpL5Ues5cDd2xzlmU/mJpJA+hm
	V
X-Received: by 2002:a05:600c:34cd:b0:4a1:f377:5c68 with SMTP id 5b1f17b1804b1-4bc0ed594ebmr115869755e9.34.1796912500459;
        Thu, 10 Dec 2026 06:21:40 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:39 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:47 +0000
Subject: [PATCH v5 07/10] dt-bindings: arm: qcom: Add Samsung Galaxy XR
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
Message-Id: <20261210-halliday-dts-v5-7-43cdd5b695dd@gmail.com>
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
 Stanislav Aleksandrov <lightofmysoul@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=2499;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=fD1g7ijZwrRNPbW3Zn2XSZeoY07Chjvf/XUSuD18GGI=;
 b=pVUOt4bAdgaS/yQwCVUGHj6IRh9nPk7LnTKxTRrX/nNyJrJEYTHI4o5bJcbkcHL1lHyqK48NF
 X15R9sZS9kvCF+bbRJFgr0MsTsTq9Mp591QRgtaE4f/xXrHCHYWDU9E
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the Samsung Galaxy XR headset, which is based on the Qualcomm
Halliday SoC (SXR2250P), and register the "halliday" codename in the
SoC naming convention schema.

The vendor firmware has separate device trees for rev22 and rev25.
Each gets its own compatible, with "samsung,xrvst2" as the common
fallback.

Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/arm/qcom-soc.yaml | 4 ++--
 Documentation/devicetree/bindings/arm/qcom.yaml     | 7 +++++++
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/arm/qcom-soc.yaml b/Documentation/devicetree/bindings/arm/qcom-soc.yaml
index 179aadc86a9f..9d392329d437 100644
--- a/Documentation/devicetree/bindings/arm/qcom-soc.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom-soc.yaml
@@ -30,7 +30,7 @@ select:
       contains:
         oneOf:
           - pattern: "^qcom,.*(apq|ipq|mdm|msm|qcm|qcs|q[dr]u|sa|sar|sc|sd[amx]|sm|x1[ep])[0-9]+.*$"
-          - pattern: "^qcom,.*(eliza|kaanapali|kuno|glymur|hawi|mahua|maili|milos|nord|shikra).*$"
+          - pattern: "^qcom,.*(eliza|kaanapali|kuno|glymur|halliday|hawi|mahua|maili|milos|nord|shikra).*$"
   required:
     - compatible
 
@@ -42,7 +42,7 @@ properties:
         - pattern: "^qcom,(apq|ipq|mdm|msm|qcm|qcs|q[dr]u|sa|sc|sd[amx]|sm|x1[ep])[0-9]+(pro)?-.*$"
         - pattern: "^qcom,sar[0-9]+[a-z]?-.*$"
         - pattern: "^qcom,(sa|sc)8[0-9]+[a-z][a-z]?-.*$"
-        - pattern: "^qcom,(eliza|kaanapali|kuno|glymur|hawi|mahua|maili|milos|nord|shikra)-.+$"
+        - pattern: "^qcom,(eliza|kaanapali|kuno|glymur|halliday|hawi|mahua|maili|milos|nord|shikra)-.+$"
 
         # Legacy namings - variations of existing patterns/compatibles are OK,
         # but do not add completely new entries to these:
diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index d659fb000036..3bc66dff8c27 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -107,6 +107,13 @@ properties:
               - qcom,glymur-sip-crd
           - const: qcom,glymur
 
+      - items:
+          - enum:
+              - samsung,xrvst2-rev22
+              - samsung,xrvst2-rev25
+          - const: samsung,xrvst2
+          - const: qcom,halliday
+
       - items:
           - enum:
               - 8dev,jalapeno

-- 
2.56.1

