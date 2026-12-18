Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797596775;
	b=vr6KtBwJ/K1N/AX+Tqe5MkpqFk7e31n0V/5uIFMy49cuaZbTR7tgtgodxKvqk50NOnnf
	 XUkilyQANuseBBXFfgLjmahwyxaiWdiq5AyYNulCopSg0SgiJlHs03AgUEkIUVnTc8H+R
	 s+uf/2RalnMrSWGwUWqpHF/VhS+JY0oX9rO8e/Umm15jiGXVBqFdwvNlfIwolHIqjsMg5
	 bXbpGn/Sfzb4W1+aMr6kW/enPA6egd10cwI59neWPHU2RAtVg5NU/VE85kr1yPh1dmnQx
	 xJM12GJlU7iTB7dRsMl5ph6rxvCl0DxaqOans1jroPApLkoHaziJJG/A5rhzfiHpwdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596775;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=eKupCVxpZl7US5kWM5YcP/CE3S0CWpZDfsdaM3eEpGo=;
	b=3zac5aM393oNwRoOUeN0I7kQ1BTkAAJYBMArZh/cC5GijROd4dZxTHWKsrpKk1ceKRCt
	 h6TVuHtVQRa4yUOaiHCjmWS/7ApuQcXquPzNWomHRk4Tozqn+St0WYCML5kMg7hOIpc0E
	 m9iSZ9Rjro4sfKdKYUnXtXcZtDOoT0W+EIsjojmQh6omljTUKaZu8KATvKGhfeOCBAwtF
	 Ro8r9jGImJZQiv9WVKDlqHngSjZgYTcpnMbVFfpcvvY3yyZs6gGHkS7zES6k8oJSjVwU+
	 bF/vm3Fbvyod5XA44mK/gNe14M3OolqSrUW0S3wHpI4/eFQ4G+t+vmOBREZyU1DBGiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=czfVk96O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D0F360A3232
	for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 12:26:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D0F360A3232
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=czfVk96O
ARC-Seal: i=1; a=rsa-sha256; t=1797596740; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=Z30CPDd8QbxPf0mqJ+II/HA1mcxY7R5xmDLfuKGtpuhpbxxl5aSjtBxhwq+Dhy/jE/U9+JMXy5GXInimN3Zyh3wNPb67f/uvQFcK5XzFKCaYEnEdve1VV4YXl/qGRfhZMDjhseXG30/l/znQnzNmpNYks59v1xpJtrJjBBmb4W8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797596740; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=eKupCVxpZl7US5kWM5YcP/CE3S0CWpZDfsdaM3eEpGo=; 
	b=GbyROlyHgRCL/+2Gf+5nQbn7OKubtggmy8w9ItdCjzUXPdubIayYYeUSb/veKx0HJn8EdGDvEe9ywiTgcQa40VoM+qC6th7teAXrAczbd9BSHvQa78BuRgAUe1hAhhNSmxEh83wxZYj+FDL2ccrEdgB0NuiFSFqmZ83wBUxigIg=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=czfVk96OHxPM91yTfjLYUrHGiyd0Ha6CXg2HqIVlzq+hNz8SRoo885yCOoFBSOaGFy55mXNPkUBDPOfuSFiiRC3UK6zkk7VjdnapaoSPwwzD5S4IcUpIZzEpaQUgcswEV0a7OOf7ig4sGfZla3ZqGcpPm0ZPJVzw6YjBHDnBqyc=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=eKupCVxpZl7US5kWM5YcP/CE3S0CWpZDfsdaM3eEpGo=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797596739345906.5734063019471;
	Fri, 18 Dec 2026 17:55:39 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Fri, 18 Dec 2026 12:25:12 +0000
Subject: [PATCH v3 15/23] dt-bindings: usb: qcom,snps-dwc3: Add Camano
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
Message-Id: <20261218-sm7550-soc-id-v1-v3-15-33971f121835@inferno0230.in>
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

Document the DWC3 USB controller found on the Qualcomm Camano SoC.

Camano has a single, SuperSpeed capable controller. Its interrupts are
the same as on Milos (dp_hs_phy_irq, dm_hs_phy_irq and ss_phy_irq, no
hs_phy_irq), so it goes with Milos in the interrupt constraints.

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

