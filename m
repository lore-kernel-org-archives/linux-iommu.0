Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797246476;
	b=dhRq3/YPVTSfB+6Xm5JQ7LjkU0WI3/xcOowWO5eYOvBih1uWrpX4YZcVqodA9YtVQ5GJ
	 nBsoARELcwIcLNy4S4xJadG1X0IC3NUGGTJxMhyE/Su9xtqDNJL5yjS1k801y9XL1yvg9
	 xU9EJ/3KT1AMOr+QOO+Gun+BbWTmn90ZKOu7a/sCqY7Ez25pHC8k80XGGulpRFnxu4Qc9
	 ceDqOhWwwQ6Wx0U6JmCSlXq8R8DvgpgtszMmVJ8IkGxOjzlCXZr1f1MpNOtAEzo2Hf8X1
	 RRY6IK5w3BxOQjuR3L6eRcieDvs7VeQabBYVTfLMvQKTHCY2uQ1Wm8P06rNUGXZvHWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246476;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=z2hf+8QImw971I9v5I6J6lzXVbPubgY+kVxjB9i6bv8=;
	b=rZlo0QX6mHi9jMJSDSNv2gXawmHdgpBIlrIj6Ie6L0pPfYMazmzKHIBHR80CKWODrniJ
	 ftStDFTExJvi7MUlflH6bWMhX0eujhOINcjjT0dUHO/zYBkqWvOUdJVZIbo37Zh+ut5mB
	 A6Wt98KRKpMfmvYt1+rRCRyaOJu2Bk5Z37BTOeTynS6DhEJvN6U/2ZR+DOrViUmDVGGnQ
	 pACbhGirySKDV1Lv9LY2OZoitZ8wz5UJkSTDaCj9mIJyFDkNEGzqvKm+V7Cmc9I8YjP/R
	 EEuvFC8EVOvWh8VI31c2QOd+MeVCvlGFyq1UltbmMWPdgzeOSqhbYfIrt8sYIaMi4Hg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=BgVjzRGg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77D70606A32F
	for <iommu@lists.linux.dev>; Mon, 14 Dec 2026 11:07:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77D70606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=BgVjzRGg
ARC-Seal: i=1; a=rsa-sha256; t=1797246415; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=AF/0BmmW4xIXKiWxu5CfVmHRV2JYPF3Z/xFUC7NGxsnDmVVUQcocVCfRPhsE9sOB474++VKhqTpGnRTdjHZYYXj5g0RzGaO2BwEQy2skWhPTw/GGQ3OdDNo7vi15fBBRI9LOEwoyoE3wTz2E9wTmKeJcaaXhqhN9W8XM2mWQFJs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797246415; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=z2hf+8QImw971I9v5I6J6lzXVbPubgY+kVxjB9i6bv8=; 
	b=eAp6/YiuvNECIv1pB7ZGCYNjso+sAo9iTbmJZGzFhOrhjGUEUOPwDEcXHcjvGFdFruYD0+xCA8nlp7N4FLZAukV1K7DIaADSmT7RkF2E4kvk6g13D2v9V0/rpTCqJFXP1Vmk+mWTO52H9IN6a78sRYDMcqYoSt+nPyBzET26cPE=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=BgVjzRGgSoF7XnEVckwBZ3XENoIbj6AJmNizjuFBwjhNaQTjwPpADB3vW8G0eCJaEx9qKAMKIP4W7L9AekXwM+YTSkTmXJqcEGwXntrA2oBxS7Ckmy4lHk7zbomZLcYVoM61AETYXhnqzWPaJnmCy4jC0La0St0SEEGqxRoi2ms=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=z2hf+8QImw971I9v5I6J6lzXVbPubgY+kVxjB9i6bv8=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797246413713674.6689805079934;
	Mon, 14 Dec 2026 16:36:53 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Mon, 14 Dec 2026 11:06:32 +0000
Subject: [PATCH v2 14/22] dt-bindings: usb: qcom,snps-dwc3: Add Camano
 compatible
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
Message-Id: <20261214-sm7550-soc-id-v1-v2-14-05cf157bf454@inferno0230.in>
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

Document the Camano dwc3 compatible.

Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml b/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
index dcc60562c585..a12eba900895 100644
--- a/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
+++ b/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
@@ -24,6 +24,7 @@ properties:
   compatible:
     items:
       - enum:
+          - qcom,camano-dwc3
           - qcom,eliza-dwc3
           - qcom,glymur-dwc3
           - qcom,glymur-dwc3-mp
@@ -364,6 +365,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - qcom,camano-dwc3
               - qcom,eliza-dwc3
               - qcom,milos-dwc3
               - qcom,nord-dwc3
@@ -550,6 +552,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - qcom,camano-dwc3
               - qcom,glymur-dwc3
               - qcom,milos-dwc3
               - qcom,x1e80100-dwc3

-- 
2.56.1

