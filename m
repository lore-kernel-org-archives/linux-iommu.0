Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797911941;
	b=Zdiofpvnn/lOux8qlVnAzYP+UDdIO7agzkcsQRaySppFpux9y8pjuyxtxAuKAY5cnReA
	 NZBSbL8RHLSxVHBA3yRKnjcCJpQznIa5Dmul3hM8Pl2K+YwTX02lD3RQu4hJzRfe4QD2L
	 KIVRY8s+DqyEpjMHabb1bnSgmlPE0Pof11wWtLetIX3qya0krXZGowfbC3hkuQPB1a2Ox
	 35T5ekbg6txToFXF21SOt7AkXQApwaTCRYLrklofmijPheA8MVv7/RhH1lUbMtX45ScAY
	 IqkCt9lFFQmSFycMsI6tGD/KxhsOQnCZSrg1sP5qRVcUHhcuYDi5Pv5D7oKlaBqgePw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797911941;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=VzF5CgNfm+M2zFlmWuXj9XaZ0RiXrB4iJ1S3Y7p/8AI=;
	b=rFRmwuFLAtHItaqe80sJ8BKILmJWMHw5yASTfSv7WptgUHcFxiY54PpMfH+u5GxEKkrP
	 cUqayBGZ490RgoFvA+ZEeDSKDYZRKQZ/gh57632CwKcZstUIJF/l5NIbjoSvl47LLfIjr
	 iRB6I2V95yypMUalYZwYlnQfZ+uEOmr9Y21veKDRN+dzWRPG8jIIGxeWIlzgB7g94T+4D
	 D4BjoMS+VB8AlktiYr3QkrXYZKDk8PHJlQQaVsGAxMIBheP3M2RF4cntKFxJrhg8A7AKr
	 mp1FkEZNbhV4keG3/BGHdcsGjuejq4g7/2FYxiM+e3m9HQ6VnnfrVcSZLSx/lAffRTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=Q71XptTP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CD2A606A336
	for <iommu@lists.linux.dev>; Tue, 22 Dec 2026 03:58:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CD2A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=Q71XptTP
ARC-Seal: i=1; a=rsa-sha256; t=1797911903; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=CfGKskvI9C2XgbAb+T0W0XgHcfPJx5PBdycvUULTBVA0Z5QKdyWHXlhdygwpTLvYn3sf4q5PCcCqRgASI0WXVEEEOkuAv4fKBzZKX4Pnbk5FAZSfOGmeQafGtRGmFNOXmyAn188uxgLdaO7WfrMqO6ehuTg0dt7pekCyvl7Zn6Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797911903; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=VzF5CgNfm+M2zFlmWuXj9XaZ0RiXrB4iJ1S3Y7p/8AI=; 
	b=QW3R+wNkUYQrEsFqqwoP8vEzWt0+7tpWqxgk04rbLa+X43qqmL1zgyklYIRQSVnROd6FwH3qH8P0o7mqr3tJ0gyHvVg5I3Ij5CAE7mMrXRSI4Ff45sTbsSKsMm0QiI25k2mJv4DZ8K+QcHtYRTd41n4rP52y2NH4dZofDwl6Sls=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=Q71XptTP/1PBJEn3Ggd/vqaoXRpzwWMuO2Brxcs6aNor1edusJt4ERnKMFh7tKLGOPZVeOHn35S5obHxiXNOC8hgrLOcLO5IBw1Z6UK+6t6Kz6Mg5/6I825ir9buPzsloW/4enO7tPrarx3pjcLARsKXv58C0YlhM/KSJ7AEQ+I=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=VzF5CgNfm+M2zFlmWuXj9XaZ0RiXrB4iJ1S3Y7p/8AI=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 179791190216842.48952243596182;
	Tue, 22 Dec 2026 09:28:22 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Tue, 22 Dec 2026 03:58:03 +0000
Subject: [PATCH v4 03/21] dt-bindings: phy: qcom,sc8280xp-qmp-ufs-phy:
 document the Camano QMP UFS PHY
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
Message-Id: <20261222-sm7550-soc-id-v1-v4-3-69333fbc3230@inferno0230.in>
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

Document the QMP UFS PHY on the Camano SoC. It is fully compatible with
the PHY implemented in Milos, so use the Milos compatible as fallback.

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml
index 10435a0b5230..082896c97f50 100644
--- a/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml
@@ -20,6 +20,10 @@ properties:
           - enum:
               - qcom,maili-qmp-ufs-phy
           - const: qcom,hawi-qmp-ufs-phy
+      - items:
+          - enum:
+              - qcom,camano-qmp-ufs-phy
+          - const: qcom,milos-qmp-ufs-phy
       - items:
           - enum:
               - qcom,qcs8300-qmp-ufs-phy

-- 
2.56.1

