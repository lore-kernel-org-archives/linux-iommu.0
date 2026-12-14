Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797246467;
	b=dboARqOReTPfQOqMzz+WUZA2YprR18UmhSuhIVtyURSTYeJq8Qm21NvWumCJmlnG5odO
	 bSK2CnJWwaa8EXUQYhpEGX1UIwC27mNtCA4vO93d4GhB94tkfsE9jKOqlc7t5dROBYsma
	 5mitAt1PzP6EgO+aBbJ4V/pcCUTxkE0iUPJR2yFT5kJbHYbmtMvuoGi0Z6B7wQtDSU3EC
	 FCEukpIftzAT558jeqrin4RwhFF6GcTBBKDez3ude81hO0Fv7P1APkvBv9uvm8L3/wVjy
	 3Mew++wmR44aDco40BOK7JLRNEHT0CEygRXE5lxxbpAa3tqGL3xYROlXDOnjqdoTyDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246467;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=WaWQeJv8yggo6eQU13Ic8Aov2h1CbNDTvVZcI83igws=;
	b=UZXkLU5qkotKejZkWD6ECNA1/mbUiPa/nuOIfzF8U84uWDBvmstpGaQIrgCxoNj6lq2i
	 w9EEefci2X0dz25YizgEPIiUxL6IrA2xHax23z7CAHJ9NPTMI3P8JpnIVtTJXetcF9OxR
	 ojVzsfK/2IYwJOPNA1dLVF9BkIDvkW/4TQedasf0qqOn+uV1n4jGUUIQa5+mjCoffP+5u
	 3cvVM26vz4RsJg5uInuEibiCvZ5c60teK7HBL14HGCXdjkaTmC8k5J/mARe2a8yMc94L7
	 cd3sL7p7AxbShEYJypkB7xXFjYTqKvr+M+tjoyoxDYu64jKSEZpN5kOuBE5MwpoQjDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=S9liVeem;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
Received: from sender-of-o53.zoho.in (sender-of-o53.zoho.in [103.117.158.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DB3A606A31D
	for <iommu@lists.linux.dev>; Mon, 14 Dec 2026 11:07:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DB3A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=S9liVeem
ARC-Seal: i=1; a=rsa-sha256; t=1797246395; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=E7zGIM2z/2mDvbUkjDwHqwtW3Ae2PYdw7unBXJ2SEqppTaHvDqlf1v3CsuGejE5MG4EiPDmBrxzNBXIK5RtB6kqLTXDTKXaABMZ9FQn4lL/fGlls64OGrlS3o7q7R/X9OyKvA3C6EQB0R+x7n0letyW/stn0lIi3Zp9qmn80KkE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797246395; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=WaWQeJv8yggo6eQU13Ic8Aov2h1CbNDTvVZcI83igws=; 
	b=IvVVem2mieRYHLUmNX9G2Rkagy11pyuikIOvqTs1K0OISsj52yCPiHKz+8j6WKS3PNVedRp/ILKJXdhHh0d0C0ehknc48lHrm4kdhXoewfdkNBMzFPvYusWcCjNFYN0TJCiSsA/UqO+btgb3pznTbSHZBwW0euBJqkZ93E2MVSk=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=S9liVeemEndoKQvGIWTJADrHRGMVv07OroUL/3Vjd9xTQUHnkzyw+6UrWd25Q3YbPyNHLGZlqvUJ3+0StvXDam3/kqBU2LY30FEytnB7LaMoZe2RBG3/rsYvFRyfOB6GIDlQcvk7xKEfFBHJY2Kf+H9M7ZF7iWfbrbU7lcMSk8o=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=WaWQeJv8yggo6eQU13Ic8Aov2h1CbNDTvVZcI83igws=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797246392582263.000509238243;
	Mon, 14 Dec 2026 16:36:32 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Mon, 14 Dec 2026 11:06:20 +0000
Subject: [PATCH v2 02/22] soc: qcom: pd-mapper: Add support for Camano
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
Message-Id: <20261214-sm7550-soc-id-v1-v2-2-05cf157bf454@inferno0230.in>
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

Add support for the Qualcomm Camano SoC to the protection domain mapper.

It has the same exact protection domain configuration as SM8550 SoC,
so reuse that.

Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 drivers/soc/qcom/qcom_pd_mapper.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/soc/qcom/qcom_pd_mapper.c b/drivers/soc/qcom/qcom_pd_mapper.c
index 9e2e7c8cf943..b8027c92ddc1 100644
--- a/drivers/soc/qcom/qcom_pd_mapper.c
+++ b/drivers/soc/qcom/qcom_pd_mapper.c
@@ -650,6 +650,7 @@ static const struct of_device_id qcom_pdm_domains[] __maybe_unused = {
 	{ .compatible = "qcom,apq8084", .data = NULL, },
 	{ .compatible = "qcom,eliza", .data = sm8550_domains, },
 	{ .compatible = "qcom,apq8096", .data = msm8996_domains, },
+	{ .compatible = "qcom,camano", .data = sm8550_domains, },
 	{ .compatible = "qcom,glymur", .data = glymur_domains, },
 	{ .compatible = "qcom,hawi", .data = kaanapali_domains, },
 	{ .compatible = "qcom,kaanapali", .data = kaanapali_domains, },

-- 
2.56.1

