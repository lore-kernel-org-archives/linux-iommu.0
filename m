Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797246472;
	b=rhnRwAVEJT8UuqKKY5Wif+azWm110W7hNJ1dadh2h/fushKeHLX0/2WmersRL765jWaj
	 c8MpD44aMEVXP+SZXWugbQHejDa+RWMad2FxlZp72XZrn1Si0kPXziukFBxYY7CoM7Usf
	 Qabd/suha2oRKD3dmE6Ar/Uf8uxpA8uvt13k5jGEvD6Phz36y5m2cprkrO0zAYa45m7mp
	 ZukvwPegKApCkMhLsRXeq42OgDxRlLb0XgRhWqeqhkMBH77gCcWOPErbvs6O4T1F/f2dX
	 MrID7VSnsUVglFy6NH2tdhii6UG+i3KBBiIlOXYRTyDqMA4VjmgblBlwAXUh6Us3q0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246472;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=Y56N90eIoNsMt0WcZxcm0r2A7rMFoXOaKv8hgBRAmmw=;
	b=D6xh47S6RjI+IhHSQx03JyuUnxFFDbZ26BLYzavxg89ArcTp5oW1qBn44KeubOc7+tVW
	 JpOpZHvPQhJ4qV1XATvb+JE751679pUkYuIodhTefTd5+9OslUMoxyTquxZemIP8Zp+9J
	 z6b/sitH4Z16XOlLb5hU6bG4T01m3xA8Ya/0Ystvnu9kbDcMCZruH9MZjlx3UegjamYVb
	 5VWDlJKj2PR8HadhZS1PAIHMDTGhauFUaMwji6RogFvbUT2j3FV00Af+SZRY7k4v8zxSU
	 VtSNTAHEvHTKcEzsvKbSR4HpdZi/ZWn/F9ivT/HKQDKUZr9Oo/p76tl62QYthxdYJxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=Crj+JXvg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DDCC606A32E
	for <iommu@lists.linux.dev>; Mon, 14 Dec 2026 11:07:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DDCC606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=Crj+JXvg
ARC-Seal: i=1; a=rsa-sha256; t=1797246397; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=fQQBb99e0lyqVRDLTS9fVmV5RMxsjZYTuvJ0Ei8i/BzmTmQTsEg/uaQTdHNDam5Zt3HCNHOyWGRI7mcY7eEV9FRBukMjkN/GymQSbLOylZ6GK1o7h+604+I+0lkN1nLJfdpTcyKEs/LP2KNmTy3BVkuwhXKyQyNXzNuqTHPBTuk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797246397; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=Y56N90eIoNsMt0WcZxcm0r2A7rMFoXOaKv8hgBRAmmw=; 
	b=QVFwCzluS7DnhjfhmohsL/6n/vC9oiJM1AKRtUHR/3a1zBsiyCvJ0W2zlfFIUPDd5Hr/RD19xU7adtu+M33KgrUYs3MC/oycnx5UBvCRyXPzQgQeBe72VVV+ojnVaVC51Qq3lNp59zFZIRQ0UdMoU1JDns2GZoZ+BnNDJLmFe4w=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=Crj+JXvgNzKZd87yyBglWy08UwEF8WGTvGZN5y4Sdf5W2iSuoKmCJKgSfQNR79QlPoDjy1bGnIQ62jQI//MBuhZ7/pmgS5DgVI2sHlQocov35lHdpd16vpkGD+5u1Eyjsd9nQ3Jvr5QxEDqpImTLkrXQBW1Dd7qp8LVcxiBDpto=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=Y56N90eIoNsMt0WcZxcm0r2A7rMFoXOaKv8hgBRAmmw=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797246394906834.2738578081952;
	Mon, 14 Dec 2026 16:36:34 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Mon, 14 Dec 2026 11:06:21 +0000
Subject: [PATCH v2 03/22] dt-bindings: phy: qcom,sc8280xp-qmp-ufs-phy:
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
Message-Id: <20261214-sm7550-soc-id-v1-v2-3-05cf157bf454@inferno0230.in>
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

Document the QMP UFS PHY on the Camano SoC. It is fully compatible with
the PHY implemented in Milos, so use the Milos compatible as fallback.

Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml
index 10435a0b5230..25071bf84786 100644
--- a/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml
@@ -41,6 +41,10 @@ properties:
           - enum:
               - qcom,kaanapali-qmp-ufs-phy
           - const: qcom,sm8750-qmp-ufs-phy
+      - items:
+          - enum:
+              - qcom,camano-qmp-ufs-phy
+          - const: qcom,milos-qmp-ufs-phy
       - enum:
           - qcom,glymur-qmp-ufs-phy
           - qcom,hawi-qmp-ufs-phy

-- 
2.56.1

