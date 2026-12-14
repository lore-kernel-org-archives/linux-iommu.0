Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797246477;
	b=D8dWw9yOxpfnvyfvPmqGNku++tfGJ+AFfwaU6nhOEl7kKNIkfSf8SQPJYQDytYDlFrPr
	 2WzgMZAxkb430HINGfpwxxnZe0H4vs86vW6rFQTFJKC2EMuA7NExlicgP/FjvSd0heQi/
	 Lu+llbDCjKg+LxF1VKp+2yOQxieHNpCY53It7QTOxa06znBK4DGo8X6ND/gdxbHQ3WIQq
	 MaJHpGZWX0HubhB6zaSMxCjk3G3YRq3TiQ6572I8kavTIOktPaJhS8t3kGSC5zJyyrwzL
	 MDYjRaxa1eaxfGXWktJaPqHO2kLMqNcgu3FgxRa8exulsDwYQzYR+pFnSjVSFPMi+aQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246477;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=OTkDXNFBQyLlr8e/90ooTteEISpQbB8i7DiECgJs9T4=;
	b=5jdReGA7zKmL8y/rmXKr1flmtaM0JvbC7s3wLpTljEXfFSRY+Orp+SeZQ5O8/h1ytRsF
	 YVIgefuNo/05Owt7gZhFEAWNChOfAH2gLyDis9dj+SC930wq9DrqNbqWG4bfbFbua7Wv5
	 t12tvTt2YY8e0ulABKxy/OIRcV2M1XnmsahR5l8FooQuPQTC8Cg77rvUdugAEbmsTzZ4E
	 c8XAeASOoOxOqr17jf3takoTfwhoouEydS21+MW5fcCmVB/3uuQom841gul1PbWf2br4X
	 fF6QrbKezwJlhhYZXYK9D4s+0gLPVIgenbYGQDdulC0uIbUm4U/w5sbJC2Z1Cum0baA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=DHpARStG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B712D606A33E
	for <iommu@lists.linux.dev>; Mon, 14 Dec 2026 11:07:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B712D606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=DHpARStG
ARC-Seal: i=1; a=rsa-sha256; t=1797246411; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=HerFjYVkf6i9kvyT78UOQR0Qumye7GnLLfpM6RnBTVv3geeua9U/ERQ7dDW1U3cSFwnzyB75oM+rix8cnYpeQOvJYgg4bUeu2SHHUJT9gqJ2BeVIK5DzDYH5ocIDcBo8L2Hnvm66/a2ofeh+7hKQqpXt1TFJTzNc5nLVQrhZsRQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797246411; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=OTkDXNFBQyLlr8e/90ooTteEISpQbB8i7DiECgJs9T4=; 
	b=FVFmyNGMljUfUGvX2pWKikL+Oc5dqL36JnA4XUfJZXTgChLTCJCb2rB9DxpEv1vkiezKB6DOeVxiCetmLGbSNqs4/32O4Eb2fsDVMnU4C5r5QL+4C7FPpftBA5IdrjhCTcCdO5b1eoK3QH5rP8Yrjm2aJsNlmNnJe73Wg2bnRrY=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=DHpARStG5SekykVrTLWew15Exr+WE0mzDDhfL+Gj0VfC16nnJbCYj02w2sCf9+ccafqQUxFHLGvgSAEIGlbgCGtooFRoo12tYO/E88m6d+CUvTpcf9oQNZQ3DLoh5qzyXIpEzplG3vOJcho2I4oTufRpM7kueC4y7Dz9Hryv+Tw=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=OTkDXNFBQyLlr8e/90ooTteEISpQbB8i7DiECgJs9T4=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797246410285697.7848322129972;
	Mon, 14 Dec 2026 16:36:50 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Mon, 14 Dec 2026 11:06:30 +0000
Subject: [PATCH v2 12/22] dt-bindings: soc: qcom: qcom,pmic-glink: document
 Camano compatible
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
Message-Id: <20261214-sm7550-soc-id-v1-v2-12-05cf157bf454@inferno0230.in>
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

Document the Camano compatible used to describe the pmic glink on this
SoC.

Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
index 8ca057c4e3e6..53668fe82f99 100644
--- a/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
@@ -46,6 +46,7 @@ properties:
           - const: qcom,pmic-glink
       - items:
           - enum:
+              - qcom,camano-pmic-glink
               - qcom,eliza-pmic-glink
               - qcom,milos-pmic-glink
               - qcom,sm8650-pmic-glink

-- 
2.56.1

