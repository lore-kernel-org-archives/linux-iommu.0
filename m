Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797246483;
	b=ojct78MHhkYFXKEtsgA+3pRHtyMCvk0iryweuD25aoXR/yIAU6voZyNc+qb+8UfJPqye
	 nJq73/XOo2yzzynMRy+lqK7cucT51yn/dZOlsNJuXFEUCxYRtnUcHoIukt+MR1pM2PYjg
	 lVLbScXfuW6+ptEf95QE1frTFNgYavrZ/twfba5BEGUy14CLo6Q7zxcx4r9YJVRy98i7H
	 NTzRfudQb1C6UXZ9iAQiPYoX08oKHxJa0pcWbUu4ddoWOEEFlbQz7zuVrV/G2OVpbsL02
	 rsC/FB5m/JfIXacuI2kNGwPpSh9+WzdgI4dJhu61kqDMtdpCuI3qLsqdUmwi9yI95mg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246483;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=WTlAFm6jX6CBs902iW68FmYb7J0R2SzW3YH24pTsvMI=;
	b=5ek1Hp4KMMQT5xmDBgAPUmT4w1qVJNUmgnlANW45OYswKC+rO3ojHEW4dSoIr4PVEXBP
	 lfH0pjRefM70zNetGjwwvwDjVzic67kpQRJ+wTlU69yT0bCbTTgEUAXBdPnTX5iPhFWQS
	 YRTg1G7TJkRfucjzro8nZ+oi45ZlHdqhlDeIu4YQOYKFLKTmJjI5/dQ4lZLVUyTK6lA7v
	 mwEfXqlQ4T/ol05U+MPTZWYIYqs40HLELgiehat5d4F6LiM43U105CYgudws4gOGJYrf3
	 U6WT9tCr4PNcysoWJcLJgtPNF30dC/d/FZneApNlO/GRhw32+nu4CbNMGIwxn+hJw7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=fQTIzFnX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC5BF606A32F
	for <iommu@lists.linux.dev>; Mon, 14 Dec 2026 11:08:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC5BF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=fQTIzFnX
ARC-Seal: i=1; a=rsa-sha256; t=1797246421; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=BmFWCNCQtyrqaJHb10RJMuU0wkyYzq4szsLZ4MvwobQtzrG2LbbKoskIImVyU5l6pY8lP0iE1fqleNQ5TUmSeFDEzqaE/czKDXUJWAEKyw8Mv9F5Dwuvb5Gu3rG345ODLZ16pTPewDV2mPPyg+OKDNENa5XzYATUgOuWY44erc0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797246421; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=WTlAFm6jX6CBs902iW68FmYb7J0R2SzW3YH24pTsvMI=; 
	b=Ct01r6nkkUkRrno0uDQMy6fePjf+r2fBZh/Rt/ngzodLZLTPO2cKk/rwGwTPsY8tqKilqqYllppG+bEyy04LJaun6EPUOQrdbFcUmLWgq8gGA/vfLxKKPW0tsW30AUJgtJrt27BMZs67fT4yoVxZFAe+xnajEb6MY2Ng4QOLJww=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=fQTIzFnXM15krjqNeSBnEFyb+LswDhhNGR7L2bsv9Z0JMcx4MsTmjU07HJ5UU/jVq3ppmrZgeuucQC1lN84QAZ0kA3RWaU7GpXN24jmwApSxccE88yNSAb0qRImbNHeHnb1GlpOEBr1B9RQ1IrAYm8h1NZc251GChSswV5pTqEQ=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=WTlAFm6jX6CBs902iW68FmYb7J0R2SzW3YH24pTsvMI=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797246420574155.28928112479696;
	Mon, 14 Dec 2026 16:37:00 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Mon, 14 Dec 2026 11:06:36 +0000
Subject: [PATCH v2 18/22] dt-bindings: interconnect: qcom-bwmon: Document
 Camano BWMONs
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
Message-Id: <20261214-sm7550-soc-id-v1-v2-18-05cf157bf454@inferno0230.in>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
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
 linux-mmc@vger.kernel.org, Aditya Choudhury <mail@inferno0230.in>
X-Mailer: b4 0.15.2
X-ZohoMailClient: External

Document Camano BWMONs which has a BWMONv4 for CPU-LLCC and a BWMONv5 for
DDR-LLCC paths, same as SM8550.

Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 Documentation/devicetree/bindings/interconnect/qcom,msm8998-bwmon.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/interconnect/qcom,msm8998-bwmon.yaml b/Documentation/devicetree/bindings/interconnect/qcom,msm8998-bwmon.yaml
index 0f7f512fd66d..ad2527356165 100644
--- a/Documentation/devicetree/bindings/interconnect/qcom,msm8998-bwmon.yaml
+++ b/Documentation/devicetree/bindings/interconnect/qcom,msm8998-bwmon.yaml
@@ -25,6 +25,7 @@ properties:
       - const: qcom,msm8998-bwmon       # BWMON v4
       - items:
           - enum:
+              - qcom,camano-cpu-bwmon
               - qcom,eliza-cpu-bwmon
               - qcom,glymur-cpu-bwmon
               - qcom,hawi-cpu-bwmon
@@ -50,6 +51,7 @@ properties:
           - const: qcom,sdm845-bwmon    # BWMON v4, unified register space
       - items:
           - enum:
+              - qcom,camano-llcc-bwmon
               - qcom,eliza-llcc-bwmon
               - qcom,hawi-llcc-bwmon
               - qcom,milos-cpu-bwmon

-- 
2.56.1

