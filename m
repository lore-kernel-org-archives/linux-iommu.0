Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797911942;
	b=2I6ObRNwRwij01uhxWl0XXtoYXgLD7u+4Icc4ebz1fTrEsH/8Fx7TrSO3wKA2tVxUFHT
	 wlxmJFo6WTO+u/TvMIdLL7QSDQJgYK4kLasKURmqjgJidffAEUUkBRtwLZ4WupxWPG5SS
	 3S7toowmuzQwV1DihE28rDx9ewsKjiweCdWU1ZHlGEccLDhMqYkST5an3db79M8kQvpCy
	 sqjoE8WACcoNgfShAP1qoRv/wM8v79jr3JhMiL6Ud1E3XqirrAkD8BKBYROi17JT0JMxb
	 FId0zGIdMRoQqME+Q8pGB9gLQjjiuqDQ6l9bqLo39tUzqvxiyeDacJtckFrM/9erbsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797911942;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=dkCKyGEBqSpg5P+zlfzj0c72Ni7m0nn1HDoK9MhaJ3Q=;
	b=PUdyrOZRy2bhx5ytbXopG1mbbB8PR82IHMb8iJZWXz0/JJvD7TYQnTXiKLb8/ZbWoeJS
	 MHQp0UtsNx3yh7XUSD/VAAOmTrbxh5GJRRKY95jHt/nRH9grNGDEz2fBbBw2cPubMqyTF
	 UXkeHwSlcC9RtLFIofjnE3G9TDY+geN5B5DrRIoZ5zBiatL5brrK+EzmHkd5cRJC0YHNe
	 qexhKNeDAsPokqPJgiUH5t5aMqoslekZGu7dhHf6VEzVIvhBUOq8KEfidNTMEX9hf2uuG
	 Knd2R9TnTQn9l3GBr/2MPD8LJkYwaKYP2poMtarTUXvBOn+JTPsctY38dBio3SwK5uA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=FGTtNSoJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7244C606A338
	for <iommu@lists.linux.dev>; Tue, 22 Dec 2026 03:59:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7244C606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=FGTtNSoJ
ARC-Seal: i=1; a=rsa-sha256; t=1797911911; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=YOuruhnj5B+ntFuUFrAZnMAeHeyATq0pSzVF3k9h/Rey2huPLFKtj0eP5l7CGoMbn01zEIABpB4/Fq6fes0XNXPtBQxToeKr86o69gmB4AqYJlk+HPeoUzCLCrIj7I3TmSIb+K4WAzcgPbHjzMft0GKvwfPXDaaE2okKO44zf0g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797911911; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=dkCKyGEBqSpg5P+zlfzj0c72Ni7m0nn1HDoK9MhaJ3Q=; 
	b=WqxsgDyX9UJ0YY2kfwD25VWqfY0bsCeXteGR7nvZWFLKusReVzRpJFVkVaUTm/d6o442TN/3SeDys0WR5v1t8aAwDaKc8+zCuz27YgzCtapHkSCzad8+oEviRoQm+LjNFnSZrYh7b+ba+3HxZgPY5nw6ZPkbMlTWJ6p1x3mFpvY=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=FGTtNSoJTtKbt2CwUUsN6KCruLBbulpr9ohXw7Gc0DDN/8aJiFjjQHQi1Nm2faFeqUN8uZRFASPYMmvxW6LMC+H5m/khjvxKwsHEHdc1Tmc7CR50w/CJkV47GRjoXfWyxasbfHFg7RnieaYKHlbTa5fhdGRkytBJ1F+xou3vTXc=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=dkCKyGEBqSpg5P+zlfzj0c72Ni7m0nn1HDoK9MhaJ3Q=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797911909297411.1746124917245;
	Tue, 22 Dec 2026 09:28:29 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Tue, 22 Dec 2026 03:58:07 +0000
Subject: [PATCH v4 07/21] dt-bindings: nvmem: qfprom: Add Camano compatible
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
Message-Id: <20261222-sm7550-soc-id-v1-v4-7-69333fbc3230@inferno0230.in>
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

Document compatible string for the QFPROM on Camano platform.

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 Documentation/devicetree/bindings/nvmem/qcom,qfprom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/nvmem/qcom,qfprom.yaml b/Documentation/devicetree/bindings/nvmem/qcom,qfprom.yaml
index 864291025564..ad71e0061a03 100644
--- a/Documentation/devicetree/bindings/nvmem/qcom,qfprom.yaml
+++ b/Documentation/devicetree/bindings/nvmem/qcom,qfprom.yaml
@@ -19,6 +19,7 @@ properties:
       - enum:
           - qcom,apq8064-qfprom
           - qcom,apq8084-qfprom
+          - qcom,camano-qfprom
           - qcom,glymur-qfprom
           - qcom,hawi-qfprom
           - qcom,ipq5018-qfprom

-- 
2.56.1

