Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797596772;
	b=4KgYWRjUtpry3wLGAoqcd5FuoTVYnsy2je+/+43O5DpMGSVc2HsVnAIJo2DEAWFXCjt2
	 JI5X1yQlMkA1kv61aiD+O5/FfKlqTW3TorFgsyw/VCUlWZe16lPy9Qsy7drJWp8/ODzQc
	 B1uS+lCKSYY05M5C0Tf8aeC+F8tT3geJmiUMk1vpQGinagfrTaVaOymnjpcS2Pzj/4UWb
	 JM7MPHuIVEpY8dJuKOqBPjf09/UPk+5PTufASrWWhbdxudVs+w+snr8Bwx3gIXdJKqZXV
	 LKAjNtN86V/PC+DWcz/Tq1WuJnA8prGel1zRvXAYQMRimsake3qKSnRkinO6p55aW7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596772;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=LpLcWmbQBgltVZCGjfFujNP8bFP6gVtJEpbAlBVYVmc=;
	b=i1lAgKF9oCKBbnJl968tXiUA2j1wus1Y7Dmy2t64xJDT2hTnVDjC6WC8vmrPAjb0fXzf
	 xxnyzMeng1BAd+iZU4DqU9qypzaM171ybn6E27uOFDrH3phvqWO/2kzB6JKDll0PDXbu8
	 e2BXm52Mn5d17SjwavrKXID8KtG3prbRKjBi98lEtjjcM0v9wrljT2wW4fvgrDiwbUdFV
	 iqVjh8ML73NHvgUf+IDzsKAkwkMXup8KggAWVrf5RXPE38eQJ/iBnY55431gEoSTqEpaM
	 D+pT1D06wL2fttqFp30g8sBMphDyM2XZS9rXZv31AZh4nso7/KleZ18FNqnyd2ORVKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=SC+Fa79J;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.52
Received: from sender-of-o52.zoho.in (sender-of-o52.zoho.in [103.117.158.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D44F56073376
	for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 12:26:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D44F56073376
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=SC+Fa79J
ARC-Seal: i=1; a=rsa-sha256; t=1797596730; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=UPBm4IbFoY+7vbu8hXKkbCa8dGDCCi35DkPY9PzpTiyC7mzZ/0RdAWaMefuHvGrNqS2zo7kct4FNxofDpSd5CZ8chnvRZq6uc5h+6HY4w9AWUbWnylbmDnXOtzHVEcDC9f8+Qnn5Nd8AW8xNBEXzRSubpWR8OM+THEgf7++WTlc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797596730; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=LpLcWmbQBgltVZCGjfFujNP8bFP6gVtJEpbAlBVYVmc=; 
	b=RaIRGMFG7WZmUM2DxsXGgyenlEJO+bMCMiRavtR7CkvtcNmnUupBHvFMQwL75fGDqjCAz3Ue3XUASQMYsIVBCeKBhxAnbQAEARWyjfau5HXL6cs76ydepSARGyzR/gm7lKBWnCwcYmOYO2bRevqx99P5Z5DdPmguxUCdu4pdmsQ=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=SC+Fa79JQn2C1WJ9Yamc8uJvLySwEp6GNSTIE4Kc2GjhYxN2fvO1qRK8p5GKbt92P8TJkgMKJQrmKmQwQwzu7db+ICLaDt/SJJ7ABxuCdJLqnEWx/DwO2kGpT+gaRQNacqpsCxQlchQ9g4mzw/OF3pbZi8RXNMRQNjn7V/+2L5o=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=LpLcWmbQBgltVZCGjfFujNP8bFP6gVtJEpbAlBVYVmc=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797596729306767.0381524944336;
	Fri, 18 Dec 2026 17:55:29 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Fri, 18 Dec 2026 12:25:06 +0000
Subject: [PATCH v3 09/23] dt-bindings: thermal: qcom-tsens: document the
 Camano Temperature Sensor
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
Message-Id: <20261218-sm7550-soc-id-v1-v3-9-33971f121835@inferno0230.in>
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
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Aditya Choudhury <mail@inferno0230.in>
X-Mailer: b4 0.15.2
X-ZohoMailClient: External

Document the Temperature Sensor (TSENS) on the Camano SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 Documentation/devicetree/bindings/thermal/qcom-tsens.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml b/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
index 3b440f395fe8..35e2fb8eff73 100644
--- a/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
+++ b/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
@@ -55,6 +55,7 @@ properties:
       - description: v2 of TSENS
         items:
           - enum:
+              - qcom,camano-tsens
               - qcom,eliza-tsens
               - qcom,glymur-tsens
               - qcom,halliday-tsens

-- 
2.56.1

