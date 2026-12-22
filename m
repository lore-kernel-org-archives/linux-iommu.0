Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797911941;
	b=42rCAq5k7gvIMYLm+GBcEoLo7jKymn10qp9Yh1u8Whx1XDHUA3A0agPdnGgR29nOlG3p
	 S+Fv885Kloocm+4N/576NrjUzBXHCQsqBSi7Ye/Z7Ni+Y2vMkwGQhh6xKfKHwunKmf5EA
	 wh4oBzQScbw0ODOVKUmGVJE07Gzs26D7qDGu2rCaJtNNs1fpzaklYEgunETa/dQgv2vS+
	 TreC8CNB+oEwhjNXKxfuneOpUErePpXoWAymQIwHSOzopUGJ2H+ZHiAa2yIUE9r94P9Hl
	 /UK27nw+XzvtOOu3HtRPWirA1eQ2TAdr1L/sseulkITm1Ug5KbHb1VgoCvzxOIBzZmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797911941;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=Zc9iMoe3sDz10hlErkHXJa/F9SkeEC+QA0eftfL4PkY=;
	b=Xf5FCC5ry+vFlGwbwONnAR+rHExtF4GljnEdMruXSnn7a2VDul35b33cq++AiQj0w9pn
	 Rb3QyNXF+rUll4eaholnCXbYdI6vF5bNyHRxqSJrqlKjvRMYY+wquP8nwOUGQY1wtj0lU
	 WQWikOVZn21nBiWavONrGdHqdA3hgE6gVkRK+MqkCA2Hf/pg9mGwmt98ibsRgKphTqkSq
	 /HQBXiu0MOphElpUIMCepanBFCRO17VyAv7vmZ/q0gr4tTugYxW17wa/300LEtqYbszRB
	 7OhaVRBtwb1v5LLL3ccypGzXosiUD2zQMrslB2FV/s6/By8FbUSFgo/5GOS8DIS0Qkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=dF02yy74;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D09E606A338
	for <iommu@lists.linux.dev>; Tue, 22 Dec 2026 03:58:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D09E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=dF02yy74
ARC-Seal: i=1; a=rsa-sha256; t=1797911909; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=ZR2V6eL9kgK3hi/SxXlAx3kX90XSkG4xEa0vI1D2muPXnY0tEM29sjXuFGTNeeEKOI+MhEHACvxRMAi/h1TyZR1JJZp4Gwe1SKF7Y43ct5YAfoJyhMGtiMI/J00ASqkDrVgIh1HDqZNg3Apw1+mXXT1ilWvoTtRG+gvA1yJjpAs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797911909; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=Zc9iMoe3sDz10hlErkHXJa/F9SkeEC+QA0eftfL4PkY=; 
	b=AnFBJtqGe7qt+56QvY1satmalP3U6roHwhCbfulQGgImO7tmbcyZyE7+X3zZ0ufsfaQ6YFP9IMEbe+t9LQ52shgDw/iwhemWRXHAGB/ryRP7w3oqsGPYdAQdVGRYL9OXNGplcIGxz7Ao1tgZM1gwiTl/TlfhhBGjDRoIi10C2D8=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=dF02yy74NHKYho1hRmsbCpnKpxH5eH4dCGICo7EiYNCE5ycRGtXOwD8oy8F9ru/RN+kMAZQJZ9XiGdtis05p6iYQpktIkFdL9U6KPwUzGiFPXGm0KxxfsTF7pRzIxCsQ/M692qHOjik7NIW4+ArYqEU7uS6q87I7dFTbSD7/Zjc=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=Zc9iMoe3sDz10hlErkHXJa/F9SkeEC+QA0eftfL4PkY=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797911907520154.01796366752558;
	Tue, 22 Dec 2026 09:28:27 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Tue, 22 Dec 2026 03:58:06 +0000
Subject: [PATCH v4 06/21] dt-bindings: arm-smmu: document the support on
 Camano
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
Message-Id: <20261222-sm7550-soc-id-v1-v4-6-69333fbc3230@inferno0230.in>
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

Add the compatible string for the APPS SMMU (MMU-500) present on the
Qualcomm Camano SoC.

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 Documentation/devicetree/bindings/iommu/arm,smmu.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
index e486d369c760..3d33a1767e3f 100644
--- a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
+++ b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
@@ -35,6 +35,7 @@ properties:
       - description: Qcom SoCs implementing "qcom,smmu-500" and "arm,mmu-500"
         items:
           - enum:
+              - qcom,camano-smmu-500
               - qcom,eliza-smmu-500
               - qcom,glymur-smmu-500
               - qcom,halliday-smmu-500
@@ -638,6 +639,7 @@ allOf:
         compatible:
           items:
             - enum:
+                - qcom,camano-smmu-500
                 - qcom,eliza-smmu-500
                 - qcom,glymur-smmu-500
                 - qcom,halliday-smmu-500

-- 
2.56.1

