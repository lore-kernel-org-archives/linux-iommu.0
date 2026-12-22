Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797911961;
	b=ieCeAuWqBE1x7oZiJftRa2Xj0V1aYYVcaiYSwENO/DWGt/TAxOa1Jm6YouvmuGfeoa5D
	 44Tmtc/4zgjC/dX8cFw2qOQFVGoRmKQx2RekUwptIMQ4lCLyI9jaEnxDpqNMOdG8aqLJS
	 kInLrw81S8EXj7AG6xHBMvIN+l1/QxFlYv+8daYDrjLTkpcgkrWIY5QZcWbuwc83N+Pxe
	 lAtOnhhnl1/mbtf3gfpC13XS4MIFKwWxTqs19Oz0kcqSn3wMTmuqO0wK65Iddran/P/cG
	 YCuKwIfJ1fTz2ZhoR6ofQRiiD87wNwmUddG6K+VoDD53PBiYdu0Wzd7GOCvNAVAMbag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797911961;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=b9GJ/bvW4oP/oMaddRI9CDZjD2V7UdbMsCEkpmmdtq0=;
	b=EdODC13OCctgopIpgD/gCOvc2fwbBlYFlfzPqDtXQ3AaBKXSbV8tnGrgEpjMXkyA/TV5
	 7uQdcOxIfzoytMzJ8Sk2iKMiYfcoV0vE9jzk/0sloSNGh5JK4Qzmx3EVOlTgBj5ccIBD2
	 F33Fup1K6TzgCCowiGSjyh1aQxwJGyU424I0rwTO6W/0PSq55X4lY1LJR133CHlThkXR3
	 DqN801L178sGGkXVspJZzJVwhcYF2s1sUMEkqtzRGL7G7SkA5GsAaNzQpIfurk6zzumQf
	 j3qAIUiKGq7D6jWgJj1SqnUDn899iHJTkspoC2PlACxcGYpf5BEeBk7Ici5hkMhKUNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=Z0wxAdyk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.52
Received: from sender-of-o52.zoho.in (sender-of-o52.zoho.in [103.117.158.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C070A606A338
	for <iommu@lists.linux.dev>; Tue, 22 Dec 2026 03:59:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C070A606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=Z0wxAdyk
ARC-Seal: i=1; a=rsa-sha256; t=1797911931; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=ZL+KI96KbVfaImO/MAvrHYlTDHnu1jF/S5SHbw/fy/5Nwhl53CYg8UpKMYrlqLKv+dXoI1/b6Z4LNXsOReeOvavM4/NZnCukvsBMe4wWcT4/QtQf5fhlqacdLUlAZ1ZVf6ZRC2BNHM+GcOEYXgzoBoMUxn92+6+IU+AR1tVOICE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797911931; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=b9GJ/bvW4oP/oMaddRI9CDZjD2V7UdbMsCEkpmmdtq0=; 
	b=Z7n7V2zdyTa6xV8ummOLwNE/95RR48SapAYXkbUsmSN1ui+CRyYw7u0ya8/E0EVWxijlsycZ+1/S0YtH31hnGieVsNf2TVA+mNWE++wrsdFgmY35Aer2IogAqH03J8vb/ZGc3abCQEuFjP9Voryc89OZ2iEtE5MWrC6+vqIGJso=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=Z0wxAdykWdHZsJWoDdVFtI4l8ZPXO7v7scrXB/drLfLjNTYxf9NSSxDeS63c/ax0hJ6ng+BdRLgGoF+P9R9XFFtICVfKg0qy0k62DyyJbdBT7hva1ZeJolZrhiNPRpnkVSmGoTLXWQqWWl8El4lsFOZ1tDow+5kcxFK34KqpsJI=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=b9GJ/bvW4oP/oMaddRI9CDZjD2V7UdbMsCEkpmmdtq0=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797911929081972.5492622057425;
	Tue, 22 Dec 2026 09:28:49 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Tue, 22 Dec 2026 03:58:18 +0000
Subject: [PATCH v4 18/21] dt-bindings: mmc: sdhci-msm: document the Camano
 SDHCI Controller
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
Message-Id: <20261222-sm7550-soc-id-v1-v4-18-69333fbc3230@inferno0230.in>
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
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Aditya Choudhury <mail@inferno0230.in>
X-Mailer: b4 0.15.2
X-ZohoMailClient: External

Document the SDHCI Controller on the Camano SoC.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 Documentation/devicetree/bindings/mmc/qcom,sdhci-msm.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/mmc/qcom,sdhci-msm.yaml b/Documentation/devicetree/bindings/mmc/qcom,sdhci-msm.yaml
index cc43a3ea1d41..5baa24b976e2 100644
--- a/Documentation/devicetree/bindings/mmc/qcom,sdhci-msm.yaml
+++ b/Documentation/devicetree/bindings/mmc/qcom,sdhci-msm.yaml
@@ -38,6 +38,7 @@ properties:
           - const: qcom,sdhci-msm-v4 # for sdcc versions less than 5.0
       - items:
           - enum:
+              - qcom,camano-sdhci
               - qcom,eliza-sdhci
               - qcom,glymur-sdhci
               - qcom,hawi-sdhci

-- 
2.56.1

