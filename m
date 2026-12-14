Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797246474;
	b=3j+HXeQXK7KVHOAToNWBNihRRBiTvslz4xOgafaToyjhnhIjF9XgNRTKGi41cO2F5Y9s
	 MEkX9nGUzego11WM1AXZMi4xdn17V7DmTc2fxBybtM+7PVIM4Y72I/78/C/O4U9ziGMDr
	 fS8LiwjEPTPecQTKFaSHlQm9/SdwvAdHrK7QjTNxnnE7D+10TuS1iIYVkYB3jKHu5hyn0
	 BkMj/JTro0TwHqFAA1CEDbo0+JWSDQx2Ke6mlADuuXXRteYzkmRqHfLgksCFOqNjCKEtV
	 HzKLMNOVBsmwrl6anofZXvdJUtLT2hW6ExlLq/fSNVjVW2P/nftV/FRp+G+i5NT9KhQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246474;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=fTGml2f9vWkS7OeK3a7A5WS1Zz/FDyPtRkIyZgxxtEs=;
	b=JFrVfTVUuMBVQkurdihzQRnTOy3sVjkcLiTiJXQWXR3gwCQy8yBRL3WI1z7A7dyjHbKb
	 PMZrcTK8j7/cizHOthvFcfrKYogvDqCjk967/tcrNWcg5eMmK6FEBfZ/mBMSG0IDvn4LQ
	 ql1K1Vkjr+Vtk8sT8ocOHrhcMyxaI3em9g0JsGZfrKFweA10wiMuc/BbWuHYKtHhSQ8iP
	 cA0dNVejtVhzJ3ZPSCEVZF6SEL5sjO3XqK1Vsxup7j0QKwl88KMx+OYbeNifTSenXO/kt
	 rwm9E6sIeO6zy/EKfXzAweECpavhmS6MjJdqCpneKw8D8HZmF8lzx/9Ahjaqq6OVIKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=dAC+U6aD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2BBA606A334
	for <iommu@lists.linux.dev>; Mon, 14 Dec 2026 11:07:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2BBA606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=dAC+U6aD
ARC-Seal: i=1; a=rsa-sha256; t=1797246401; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=PfOETkIU0HVGv6wULli3853prg5qwFMh7jrKq0BVs8VNtzvbScfhzu+qkM9Ue1/ookPhslqKi0f9O9ZwI1AO1SYdDpINne7XnXj90Miy8HkOHKFUlr2pVIMsCqseoodg5h7CpIYqywjHh1s1Qq4TFVKG4omwsdLt5Bi06TVgDMI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797246401; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=fTGml2f9vWkS7OeK3a7A5WS1Zz/FDyPtRkIyZgxxtEs=; 
	b=H3p6NWFrphVyXXOlMHV1uzvwO6ciBo8oyW3T3tl41lM5P+3VPM21HBm3aFDIKbCk/TSiFP3q/e4MqWsQ/rTX+sMcI2+Jjgcx3LB6eIgJpo/wbzFUYwAfOxhZvk0etBA+qt/YRnS8Zf83KsREgRwsRGJWCLmoY3rWY+DqCGs0uHw=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=dAC+U6aDxDw/eY/3AeNEMI0GHMGGQEFFPoe5fasHK0A4ygCacNhxbJiF7cGeLTf6W28+9NXCiozjd+f/fLG9le6CY3D6LOAXDzQEJ3OGn9oplt98/sQI7OOgmkfpUwwQQNt9uGF8sZqmpGcE71j3ohvoT2fnFsgvetxZRvRYe1E=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=fTGml2f9vWkS7OeK3a7A5WS1Zz/FDyPtRkIyZgxxtEs=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797246400090862.8115609829248;
	Mon, 14 Dec 2026 16:36:40 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Mon, 14 Dec 2026 11:06:24 +0000
Subject: [PATCH v2 06/22] dt-bindings: mailbox: qcom-ipcc: document the
 Camano Inter-Processor Communication Controller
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
Message-Id: <20261214-sm7550-soc-id-v1-v2-6-05cf157bf454@inferno0230.in>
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

Document the Inter-Processor Communication Controller on the Camano SoC.

Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 Documentation/devicetree/bindings/mailbox/qcom-ipcc.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/mailbox/qcom-ipcc.yaml b/Documentation/devicetree/bindings/mailbox/qcom-ipcc.yaml
index a378fe8c7148..7040a0103f25 100644
--- a/Documentation/devicetree/bindings/mailbox/qcom-ipcc.yaml
+++ b/Documentation/devicetree/bindings/mailbox/qcom-ipcc.yaml
@@ -24,6 +24,7 @@ properties:
   compatible:
     items:
       - enum:
+          - qcom,camano-ipcc
           - qcom,eliza-ipcc
           - qcom,glymur-ipcc
           - qcom,hawi-ipcc

-- 
2.56.1

