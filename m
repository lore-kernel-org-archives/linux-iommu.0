Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797911948;
	b=E2ZONGXXMwWYa0/TU7Rby/i9Up6Fv656pOHgIXeV87PpaIHkQOcvUtVZWZNZhKs9hvha
	 mC3oRbjLaZ6HDAlJLwml3c+hGgFg8weGPVDUVh4mA9iHLgzTopU0nw1fIgX0RaYlin3oc
	 OHc3P30kNDn/GxzttXM0UAgKFXuM4RKpvBfOKArVsZLol00qe3tv33tyUGUJsQDxz3aJZ
	 C9FLHbIVlgGPzLuIOkhwyvgenigWhKZ5/nPcv6SsZvjQ67ur6Kv6AaDG9Yxb8ub6Vbgif
	 N9fAF18b9RvZSw73XB1LYvU7a7L+Tc8Grnwj1J0n5JL07dy75rqsGNZYFyIvXYiAIIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797911948;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=qTng9q+PshO55Rpj/wAIB3eL3DE/CiHz2yOzBGBQiR4=;
	b=Ze9JX6rAm99i2EuGteJMUCOGjpwYUcYZutJkIoGxzlcAyODxaK06rHXZpH5dl1Hq0A7U
	 Tt66WhQpbqdOIw9ijQPDT0lNqRLBCwIjO5A2R5HACjx4NAnPtFgpYfsbU0kpGgjWK91qH
	 VACnX2UO5+ShIwX1O7ygAZXYA6zHEaatXPUU1H55Tfs+cbOXsgO0z6FYKa31xgUZE4CiW
	 jLbh4qsyC1JDqysqwRVS9VxoK+5sTfrArKf0IcLpZXbF6X5/z25LWbN4MMsGbWvUaM+J7
	 lryBiRTEE3YBYnqHYnPB52zy3CizK3PywckvWopF05qjZZRlLf3d4GsKYVUaQHugkRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=Nv7T+xQo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75244606A33B
	for <iommu@lists.linux.dev>; Tue, 22 Dec 2026 03:59:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75244606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=Nv7T+xQo
ARC-Seal: i=1; a=rsa-sha256; t=1797911917; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=I5s1w0ANktiFGcyQgVbz6NTqYQbcTSWOlAXPlKnm7VyxHJdEdvszyFvNLwAs65bxGwnHYMJDg+qMr/CN5rpoVThLP85Y+Yc/3ZQQiqJbJ56Ud0F0Gc4q5Q4GoeVVYOu/yvxS9qesSoZMLpQxYEOQnE4m9gL9NazDAnCyzzFODY8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797911917; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=qTng9q+PshO55Rpj/wAIB3eL3DE/CiHz2yOzBGBQiR4=; 
	b=T7UUbixW5jdwUMGpP4EyV5FdQdAAhc/XDQtUrdzVFsQ67GwXnguaqE1W6OkGg537XIF820EzNJY9bSUDdds5hrP5Tvv+lg/s5QxaZAG4ekAQzq4wq/8s1CU5wR6FtWGQySaxJ9qNufKeAhXRoi4mJEirBOINVfYYypBXO9CVT9U=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=Nv7T+xQol94FRTasaRmQ/0vrhfYV2wuy3O27EfOAGpGbNkF8AqJBTpEeH6Rj2CQhSskrv9bgKAJZODXycgUcJ1tPqdy7t6+jsKQ6gpkUN6LAklt+mwLsms3wjm+VhLwtfmEe+P4CH3Qz+ah+XZEKTH8Myo4YMQSJPMZtALSBoLI=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=qTng9q+PshO55Rpj/wAIB3eL3DE/CiHz2yOzBGBQiR4=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797911916507114.3482489594021;
	Tue, 22 Dec 2026 09:28:36 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Tue, 22 Dec 2026 03:58:11 +0000
Subject: [PATCH v4 11/21] dt-bindings: soc: qcom,aoss-qmp: document the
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
Message-Id: <20261222-sm7550-soc-id-v1-v4-11-69333fbc3230@inferno0230.in>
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
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Aditya Choudhury <mail@inferno0230.in>
X-Mailer: b4 0.15.2
X-ZohoMailClient: External

Document the Always-On Subsystem side channel on the Camano SoC.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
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

