Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797246477;
	b=GdOMJnNO/VHLNnkMeVgJx/0Kiq3+XJsnmBvdEZHC4YoD1LSagjLa4jv+9eWKpA4kt/oy
	 rEF5Mj9Eqzhc6/g5ZRqeUmlbTn+J9kCWAn/pE/ZEue/mdBh7/QgqPbpD2NbSCsnz02xKM
	 7ciL8fcu2ql0wbBGZTtmxOjrFusmzb0DI2zVKh941lvNKO/dAvLFi2sBlddcQmsJvRa3n
	 +WoNsP6igY6qQysMTtB2DXpUxFRzg2D6vfsXRCAnNu8QxJsO8+Jtzxi6QWRHo1KINh4qX
	 hb1qd5qrOvIyxU/yXy9+gx1fa+90d851eOv9JdDnW49P7BtuoXjaTvpZkNanYBd/Vog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246477;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=c2m8vXESiuLle5N9q84AO83vKQ8f4aDvf1yuDjU9aUI=;
	b=y0ctyB0dxirx85WH7M+AdeV089WzK8c/9yWeT4kNpVKyr94XXvOjjWB0tXjIUK8oOQBS
	 HIllgf0c7IQoKGd6+pEZo9N8qOH2YD+BEHn2vfif0KgAqqJYqlVYtM1SeTbILnVVe5gxo
	 BW01gs7IdZ410vZifbmyU6bDrKqAXSaemlZLTtcNMd0FyixMOh04L0T7L65hmJFYqox77
	 DV5sjYVfHaG0EZtXX4IBrdDs/uWpJx2ivXKXeI+LT8YPIZQ/YCGO6KcUiRLB4mBni5J2m
	 GjgPI+yvuLTjdF12DeAeeUeVDLQiTZmtI44Ute8cHTnx5wOXj24gH1hAOt0XCgHiECg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=HzatGV26;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A789606A33A
	for <iommu@lists.linux.dev>; Mon, 14 Dec 2026 11:07:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A789606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=HzatGV26
ARC-Seal: i=1; a=rsa-sha256; t=1797246409; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=MSLM5zIPs1YkVUCIql0baxIe3KguoIycGUGIeU1pB+6zL2GZU7HC2IWysw8/RubJ8WTtVB7LUh6pBa61kf9nkFzoi//T4in92+MyCaIrbV9Nod81xDg2IHvmBW4+hu1/aU8hBylYVpQIiFMr/GDYF5a/Qyg1m2Q+mmdzFa6cLLQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797246409; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=c2m8vXESiuLle5N9q84AO83vKQ8f4aDvf1yuDjU9aUI=; 
	b=MkbgVzFntxoBLSuxYYZvMxUXEL+h1TaxY9p65rTWaeAyia9Usts7+9kpNy7bnxqqWaxgYUkUMZ2pfCAg7A6mhBml/8A0rE2ippbCyDpnQqXjIRlbwjh8n9OJ2dU2ASE3RoS+nq2jiiodMi72W4d35lda4dBgESrzfq9nCBzvGzo=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=HzatGV26Pnrqs4XrhQVj2v26KI/S4hLK5y4CuZ0DBrCiiKTCWcuwG7uekAH+CFAOyGGgMy6NQvW1FuOEHqHaY9L/ctTlcNCFDZWGpRNHBZ89nhHpgoPjeaZ35jJv0rBYavubqAYww/uItuDKvZM/OH+/l1rfhJbqXLcXL4qw6HI=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=c2m8vXESiuLle5N9q84AO83vKQ8f4aDvf1yuDjU9aUI=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797246408620812.121496141055;
	Mon, 14 Dec 2026 16:36:48 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Mon, 14 Dec 2026 11:06:29 +0000
Subject: [PATCH v2 11/22] dt-bindings: soc: qcom,aoss-qmp: document the
 Camano Always-On Subsystem side channel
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
Message-Id: <20261214-sm7550-soc-id-v1-v2-11-05cf157bf454@inferno0230.in>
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

Document the Always-On Subsystem side channel on the Camano SoC.

Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 Documentation/devicetree/bindings/soc/qcom/qcom,aoss-qmp.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,aoss-qmp.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,aoss-qmp.yaml
index 6a817a1cd395..d060d5095cc0 100644
--- a/Documentation/devicetree/bindings/soc/qcom/qcom,aoss-qmp.yaml
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,aoss-qmp.yaml
@@ -25,6 +25,7 @@ properties:
   compatible:
     items:
       - enum:
+          - qcom,camano-aoss-qmp
           - qcom,eliza-aoss-qmp
           - qcom,glymur-aoss-qmp
           - qcom,hawi-aoss-qmp

-- 
2.56.1

