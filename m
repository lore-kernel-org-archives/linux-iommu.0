Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797596770;
	b=bpI2zKHZxyfIUtvfh9oDgfTuhoOhU5w0h4tNbb7e0SghzO3pr+qUo4tc+PKWLeIThnkz
	 aAjnjvKq3gRve5DdVgxxJsmutQ39SsxajeT6lqMlYcLydGxjgwJttXCkzp27cvj0X1qt1
	 W5EhztShyEpwRC7RMMzfo4fbp55PxjmkoW1n3gj+SzTsYuLHdSifrLp8oqHDyPQScD1KS
	 qs+PTJ5O+Zzv6ReWD7dgLp75viAG8hWK+1OCzFFTPdd/krL1/WFqXbN5AfFnuJvQu1Akj
	 poFdLS3NTWudvUPUKKUikMF9VbNZwRENiLb6jTgBKih8IpFHajWkRxbaAH+pKCUTe7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596770;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=uaiKfdFYnM9ukjifU9cOFEDDWEPCClxq07AJDxatf0k=;
	b=OcRjyc614ncR0pUuNeSEHCsKPtLI4KS83GR/kIqaHKSTLc80II6/FDkXadWAEMc8JNsk
	 M5EyMbpwuTgbJbmZSL0dmVhXpVD/yu2LET66/GFBhzGK5INAxWyfb/DE0vY1D5URQbHpc
	 jJ68814ydIZhpQmJ6pDrPK51BMNsShlzsX5q1nm5FyjqTb1+xZyMzugsXcdddv6iaJwlx
	 133SPQjANxxWD6D0j2+6AHTUoxSU8rgMaBtgT2jigmLZXJDGhS7hVTqqOCinntPEdfeKb
	 TgMKzOyHt6gpEWjA8dFKs7cvZdj2IAFgzfLlP5m++woMNysAG1NSRhwpYHdr65z7JdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=IJ389Umu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D09560A6F44
	for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 12:26:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D09560A6F44
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=IJ389Umu
ARC-Seal: i=1; a=rsa-sha256; t=1797596734; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=FztKjaLuKyuEbANGWmCKzYTIO5/+dbu2DGx6xnNhgMGcDlTKrzLlKglVqOUgZggn2Q/PcaF9LJaa8ecLyHBYxnwGAWxHZS5zF8XsJ25evbE1H9vjaRwKliJkg1qUUngBGmXRepZuXpfJAdoVIDeBe1YEgoCBp8HlBsx+wsRLFng=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797596734; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=uaiKfdFYnM9ukjifU9cOFEDDWEPCClxq07AJDxatf0k=; 
	b=eZT7WE6tfrj3paPamnBAj+l8inripA3Zu1YG4HeVN1ij+3FX0eOFXCo+J3VWkk1m+0uhzNC98e5b43bsJpY4B0ydlAtoKJ1QDnN2oxbNgoLWMifotsoTB3hueItLrkPgrgbcIiFieH5bxMKy6dqssm5X9guFCr+ExniZao2MMLw=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=IJ389UmuTuoRSPSjtSiCGj/sOcSc16hWofZr29QAW9EdeJuiLfHFp4a3rSLnt+GwA4aGfYSsY6zkQ69v5K4fieMg0n8uZ2Ubet515Osmky9L5NpnQWiDjrG+/tiYFRY4KiIxsd57nqMhTC4eUIZ/Dz/MJQTcSQg5bXYBly8ajy4=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=uaiKfdFYnM9ukjifU9cOFEDDWEPCClxq07AJDxatf0k=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797596732661920.682555421065;
	Fri, 18 Dec 2026 17:55:32 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Fri, 18 Dec 2026 12:25:08 +0000
Subject: [PATCH v3 11/23] dt-bindings: firmware: qcom,scm: document Camano
 SCM Firmware Interface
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
Message-Id: <20261218-sm7550-soc-id-v1-v3-11-33971f121835@inferno0230.in>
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
 linux-mmc@vger.kernel.org, Aditya Choudhury <mail@inferno0230.in>
X-Mailer: b4 0.15.2
X-ZohoMailClient: External

Document the SCM Firmware Interface on the Camano SoC.

Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 Documentation/devicetree/bindings/firmware/qcom,scm.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/firmware/qcom,scm.yaml b/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
index fb3da66443ed..8261472d12aa 100644
--- a/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
+++ b/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
@@ -23,6 +23,7 @@ properties:
       - enum:
           - qcom,scm-apq8064
           - qcom,scm-apq8084
+          - qcom,scm-camano
           - qcom,scm-eliza
           - qcom,scm-glymur
           - qcom,scm-halliday
@@ -225,6 +226,7 @@ allOf:
           compatible:
             contains:
               enum:
+                - qcom,scm-camano
                 - qcom,scm-eliza
                 - qcom,scm-halliday
                 - qcom,scm-hawi

-- 
2.56.1

