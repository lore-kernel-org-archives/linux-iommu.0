Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797596784;
	b=CyZnjfkAfoxdMJv7qJ2kT1UNVX+4YFV7dNVtsaKATC6txDsCmsG5yVDnYzKNxNxT58Uq
	 Ij09xH6aPLsCHTjcGSEp+w4CrZPhNiMiJ12zpvKIRQSTeOM8Nryf1akNNtRhBrg+1isJU
	 +6PkLE9MpETKJVa0+wNSVn39Pg2Jxtc/kt9Kq2dItP8Gd5TZbb5phe82XoGdnOmnAAGIc
	 z1Ybx1XLG2AmpW6G6YJbMvhOKp+hb+EwY3kGvqDc1GMQ7sb9KX13woe1/QGfkFkHwgKJR
	 aP1KpZZlh6Oh1PEMT3QGG37xTqXCWheoaUBmVWiLyEy0XPqCjqGHXbOWZXEfGMwpeeg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596784;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=8Jx1BorGQE5H/jrcmkp7Qhk7VGdnRdDULlFjPUIeoLc=;
	b=YqnmOuof2XWCOeroJ0WHrO7tO4VyDtXp9CQ+9MaKCOOjkhuV8Yd1g+0FNpcFZ8KLrBeF
	 /dxGefAy8g+WOSdGt5WshLv3PKlMjokiqNWfX4XsUmbBUBCnkSFVUweKcoQfmQnhVun9T
	 a34rAfXboknlkYY8xW2ZtCBdaskywlRxrxH9FvnYkceQRf/XU6VeDIkUEVTIBNc52RZ2G
	 nngjT2xyJRovPzyMopdKiFbCt2R54DyXPkB4IsA7/H4UiNKHHAYcA3E0dMVYc8Fy1t+1C
	 XVTzN2S0K60k6HNNWc1oLX1q+4j7dsMfmI8c6Ha+UYrtWqWuri8eVZsQ8yP5LxBAldg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=CeMg2bwg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C771606B89A
	for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 12:26:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C771606B89A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=CeMg2bwg
ARC-Seal: i=1; a=rsa-sha256; t=1797596744; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=ADtTY0Dr24o+Qj7z2SrLB1E8kXoo6duz4ebM1PtVsh/P8M+n+z0zlgAdHGkgLDkMGMvXKib4fT7BboG0ThY8inM8jtoEZKaaVtL4GjdkDtWtkbvU2yJqhD6GyvuM/G4ZDA6545BRDf6mktheqwBAOBFBkW5W3sRD9eg5q9zYClQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797596744; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=8Jx1BorGQE5H/jrcmkp7Qhk7VGdnRdDULlFjPUIeoLc=; 
	b=R1ij9cgqrDiDklEG16GpQgh/jE/nQFgvB2eLp6OZRbmgbVH1hdpNgateKH1NMGahwbbcQwbuDgphrJ9dpSqa82d9jnmpVwhqKFo1SCBukmKeHzatAl5RohtgciFTZ7G4UetwkyEXB9GCExvyIu6OQzcA93HO0pX/8PqKs7paueM=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=CeMg2bwgEbpTMTr8NvAyrrVYu8nwDsDiPX39UMccFDkiy9BhkVdKTrdcr13R0iOUV5ej8VDFw5AApd/Q5mvJAOzSjm8aHRvCC2bkDIVF6RoClPmJ4I8/tgiRrZOnbSAQRQRVxdSCXvWw9c1fr/r1RvXUwnA64VjptuyAAuIz2S8=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=8Jx1BorGQE5H/jrcmkp7Qhk7VGdnRdDULlFjPUIeoLc=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797596742767904.8854465437194;
	Fri, 18 Dec 2026 17:55:42 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Fri, 18 Dec 2026 12:25:14 +0000
Subject: [PATCH v3 17/23] dt-bindings: dma: qcom,gpi: document the Camano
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
Message-Id: <20261218-sm7550-soc-id-v1-v3-17-33971f121835@inferno0230.in>
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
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

