Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797416904;
	b=e0opvIqqo+/JRLxpIsmq3DOoeEhXf/FWcRoLUMEUjWQngsHrAcDyGhn8xv4JfAi3h3j3
	 /mnzMQeyAkIao1/mRJ6bqWcvf7E0JP5g4j8+pKPdB+un0Uiu3z9j0CGt2GM2121cKm5+j
	 hGDjzhS4bGucNBOyZx5p2a6TzrnQJRS5rL6WqG8B6taaUrBV8RJ2Yj4SDKzHah4wwNYmh
	 tOY5DbrEc635DVeCHuoOmzWoXcmnWXrcQl/MXK4KkaDfKjHlja9lXIxK7VCFHiWULSoPf
	 Mkku9InIVvSwtS/iDWIHhV+eaIsIl/WJdkl+FIst6QlMPFqNitmQnjteKOWujdHO0hw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416904;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Zoho-Virus-Status:X-Zoho-AV-Stamp:X-ZohoMailClient;
	bh=ejjHHZ+3YKuUHvJ/OETODfy+Pkn6qyh8xuScLZBb+dQ=;
	b=i18Z+p37ywNABjHrwRt0QxapF4xD8pVTZ6paDkpOKZNt9ATNTGyBfw4tl+U1IS9Z8bIT
	 0cgeYe6ql03QbQl8TFgrTur8MwB0Zh42LxtPT1YFtaudWzl4Rg6T/saf8Mz8hPDyoTuii
	 8fqcB1itGulbeYkmqqiBSw0+U/0afhN4wC/T+sp84p/qMAbp5bNWvvZErSkII8G1RYam7
	 cA/Cvpx8RaHnosWxrovDdetoC+VJj5Qq6zbNnlfUi57KTMTjwNBBGq0kBObV3eyEzF4oB
	 3xY5drypVALqp0Ve7bydzCW3YdpCbOkavBo5fz5qJZTTunKFh1SmJ9r4ox/vrk0mTwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=WChB+XRa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D12E606A321
	for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 10:28:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D12E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=WChB+XRa
ARC-Seal: i=1; a=rsa-sha256; t=1797416847; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=QPqDV+QHuKhCKjVHoHwwCYnK1O2Cr0wRAdD+t6c/MqPpoopxK+/uj+eaQFbbVWKN7iAlI2bJjcypgxYYsvPL1D2QEsS84anIe8QYYrer6TWCANR1R7M2rCvtLrifx7LCpSxgSpQl17FjDgmly+/UfuBGI9x2YCFTPPcc559KLuQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797416847; h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=ejjHHZ+3YKuUHvJ/OETODfy+Pkn6qyh8xuScLZBb+dQ=; 
	b=Eyz6X1REu1waZWmTg5qMtEbTSRvbha9AFb6W3URdwpOmZEAUMCtAplYpq/HCjgzPz/9LwjcE98Dl8OgTX21AwodVtQRpRZuJJxFDJTQStwsZ53dIkwn5IHEFY3V1D9uw0um78WW/J2GkW18c9RrgTDkQbUcF3Yh5DNlHbrysudY=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=WChB+XRaOxgANHepwvTGWiVVHykHY+u/59ssII1wqatdzT69VenKh7UYMqJadNSSS2FYMvHcSoIcBgXWjAevWIkdpDbE5B0VsFrsLJbvQqPJhpQrvm+yP8wp8gnlXGopi6eDXEzG5oEYVesdZPY/gFZKNTLiC0LlKou0rgJwBgY=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=ejjHHZ+3YKuUHvJ/OETODfy+Pkn6qyh8xuScLZBb+dQ=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797416845547667.5044756420624;
	Wed, 16 Dec 2026 15:57:25 +0530 (IST)
Date: Wed, 16 Dec 2026 10:27:16 +0000
From: Aditya Choudhury <mail@inferno0230.in>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Amit Kucheria <amitk@kernel.org>,
	Thara Gopinath <thara.gopinath@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Robert Marko <robimarko@gmail.com>,
	Guru Das Srinagesh <linux@gurudas.dev>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Wesley Cheng <quic_wcheng@quicinc.com>,
	Frank Li <Frank.Li@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
	linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
	linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
	linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
	linux-mmc@vger.kernel.org
Subject: Re: [PATCH v2 20/22] dt-bindings: arm: qcom: Add Camano and the
 OnePlus Nord CE 4
Message-ID: <ayJmpthtWoVCUucb@inferno0230.in>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-20-05cf157bf454@inferno0230.in>
 <179741558089.18224.8584241042442924455.b4-reply@b4>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179741558089.18224.8584241042442924455.b4-reply@b4>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/297.380.65
X-ZohoMailClient: External

On Wed, Dec 16, 2026 at 11:06:20AM +0100, Krzysztof Kozlowski wrote:
> On 2026-12-14 11:06 +0000, Aditya Choudhury wrote:
> > Document the Camano-based OnePlus Nord CE 4 smartphone, and add camano
> 
> Here "Nord CE 4" but compatible "benz". Please explain the naming
> reasons here.
> 

Nord CE 4 is the marketing name, benz is the name OnePlus uses for
the device in its sources, e.g. its devicetree [1].

I'll add this in the commit message in v3.

[1] https://github.com/OnePlusOSS/android_kernel_modules_and_devicetree_oneplus_sm7550/blob/7447cf6fa218387da96be52e1592b26f30f4ff93/kernel_platform/qcom/proprietary/devicetree/oplus/Makefile#L17

> With this addressed:
> 
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> 
> Best regards,
> Krzysztof
> 
> -- 
> Krzysztof Kozlowski <krzk@kernel.org>

Best regards,
Aditya Choudhury

