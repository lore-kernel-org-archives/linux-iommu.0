Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797911955;
	b=cg2sntGe4QRdGq9dvwWS+fOoc5IBdN4PAX3E7duwR3PyeQ7XpGfzg4iCG5TEiaGQ+z//
	 6hxYYvb4fnwqKC2FIpXv6EKe/aiCW+mTZzU9XWMB9vnK0qKUnWp9X4mLKfYKXz7Rty7K4
	 PDTb3/oKKFPJG9aopq2KP9DAUgF7ocJUAXrUykEP7EctuB5sa+htZ0OUzJ+uU2pZ/IZLt
	 NZ/0tT680aPdzkXyiZONSnzxcWL3cMMY+CQN8O/PnIiXM9SpZj4HXod5k1BGmEy5ufHzc
	 P+6eEMzOmI2SupErdF8gds/zn40Iw/S/NMhpuo6SODAiajfTu9hfBx/cUa61xy0FdgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797911955;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=8Jx1BorGQE5H/jrcmkp7Qhk7VGdnRdDULlFjPUIeoLc=;
	b=oTv2ZpBnHq6OCrAhbJPVeZjIqKb5WNnYRRDXE11KLgcjG1ATSwwpgfrM1Q/3YYAU9q5k
	 o3fUv8zPoBmFQ2/4LvDjMrwpyhyjt2d8njqtMeRdhkIYTga3HGX+2xv69nvcPrCCX2piS
	 GjEKH1bMos8uyRU1tu04y/0B8k5rIYtBz6+EvjWe9OLMpwRVScufcdS08yF0ff/y2mwzx
	 JnRZH98uyGL3aIgE5AtcghxqE2lAFRUGEe/Z3ykgMSIu8pZShU+ZJocFpklwoUHCuOpt7
	 M1ZlEPA8pT7YKxPhj6878bHJr6jX/F2mX2IZRkzkUjawv80NqH4n1qwZWM6CZ/0Tp3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=ax48XO+j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD2FB606A337
	for <iommu@lists.linux.dev>; Tue, 22 Dec 2026 03:59:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD2FB606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=ax48XO+j
ARC-Seal: i=1; a=rsa-sha256; t=1797911925; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=C5yigSnmawhXpUkqZ5FoOAemDHwfKFbq+kJn1vAaEWoyoeisw79VJ+UNZQ8m2r7lLyJ6UxRBJ3+fqYzod3afH2/WbZY0SK60nG44PpwsoWaTLZ2aK82wT8IB2o9NUMOI5FnP1hiY+dYyoJ1LPOZiQUb5VR0z3P63p6JWHdh8A40=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797911925; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=8Jx1BorGQE5H/jrcmkp7Qhk7VGdnRdDULlFjPUIeoLc=; 
	b=e+khKU4XN08RGtXllfv3udCLpwS2ZRHaA0tpEW9WY+xLWYDzPzqIETC62SwIu5CCkExyb7VZinVvQof+l+bClNn3XoMVS/JDYFrgqciJIPdN2J+u57kUAzES02DYSPh2LvFAlHdE+w7knSdY7W59aycS1qCCH5jb6Uz4Rfcn+sM=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=ax48XO+j+cGhaZ50KgmwzCD+/NIAbTweSSlanFdie+rHI0qjoxav2O2qJFP5PMZw76RMEYxAkAHwty8/rP5rn5CpI9yVEQt0zaNOG8gZ2oJjAa+HbshNceETR19jfTMqtLcYOCoLgHS3tOOBrz+ujrwBuherUMEklYrhoJKox+Q=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=8Jx1BorGQE5H/jrcmkp7Qhk7VGdnRdDULlFjPUIeoLc=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797911923742659.6925381209574;
	Tue, 22 Dec 2026 09:28:43 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Tue, 22 Dec 2026 03:58:15 +0000
Subject: [PATCH v4 15/21] dt-bindings: dma: qcom,gpi: document the Camano
 GPI DMA Engine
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
Message-Id: <20261222-sm7550-soc-id-v1-v4-15-69333fbc3230@inferno0230.in>
References: <20261222-sm7550-soc-id-v1-v4-0-69333fbc3230@inferno0230.in>
In-Reply-To: <20261222-sm7550-soc-id-v1-v4-0-69333fbc3230@inferno0230.in>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Jassi Brar <jassisinghbrar@gmail.com>, 
 Srinivas Kandagatla <srini@kernel.org>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <quic_wcheng@quicinc.com>, Frank Li <Frank.Li@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, Georgi Djakov <djakov@kernel.org>, 
 Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev, 
 linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org, 
 linux-usb@vger.kernel.org, dmaengine@vger.kernel.org, 
 linux-mmc@vger.kernel.org, 
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Aditya Choudhury <mail@inferno0230.in>
X-Mailer: b4 0.15.2
X-ZohoMailClient: External

Document the GPI DMA Engine on the Camano SoC.

It is fully compatible with the GPI DMA engine found on SM6350,
thus using qcom,sm6350-gpi-dma as fallback compatible.

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 Documentation/devicetree/bindings/dma/qcom,gpi.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/dma/qcom,gpi.yaml b/Documentation/devicetree/bindings/dma/qcom,gpi.yaml
index dc7bdf7c4201..600142184e78 100644
--- a/Documentation/devicetree/bindings/dma/qcom,gpi.yaml
+++ b/Documentation/devicetree/bindings/dma/qcom,gpi.yaml
@@ -24,6 +24,7 @@ properties:
           - qcom,sm6350-gpi-dma
       - items:
           - enum:
+              - qcom,camano-gpi-dma
               - qcom,eliza-gpi-dma
               - qcom,glymur-gpi-dma
               - qcom,hawi-gpi-dma

-- 
2.56.1

