Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797246469;
	b=uXwdDCf+f0A/7Qa2OKxllDeiob7TIp5DrjaDf6tb9r/BpUh9EEQnV8v/1Uwzk3f5Vifo
	 dtVpRwcdTFJblTO2zlOUc63yNwDdspwz0Uu9jfHpvENdTp8yRiTTAMgIfWMRdcCgzFAgm
	 Vm2dYMkgxSrGl9f2zlh71cjn5NFHQMHGLHt+BpvjQ1oonkCK4v5XI4mTwHOeO366EBpRj
	 xRNTAM3MHB/jE7uPd7Z/78OvBBEGUQvNS1Dr7FLMvTMLw+C2wlvttpVAvgO4bseEWW6i8
	 oGkqp3EjzJAIkkRT7DTS8ZlAxmwfW8gk0ANYKMfnq7oiJzPffTritN4VuOtu1XZxYjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246469;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=6QkdtVLr5Y9PkbuJ6/BVh2MKL1GUhvMFq1Ofk3IgFPo=;
	b=mkTEeG1KtVhhjETvzm5ENx6dmqes1loL4cKmTgtgOokSKX4iytMy03NNaG3fYG6MyA6k
	 J4Pk+XfBulUO/dCgkVaO/73fC+/CPTaeIxlQcOBp/x/4W+mHqhfyw8eUtB1IYBsMANv87
	 +IMTpP9zJuwQXxgOzNySsc6j2/srxVVUTDuw4X/Gq+5MTd+NFkzTgXk89+NV7LOi7uK3T
	 z4jX21v5w94pwQv/vA5irZgFWvkEPVgWugedqnrjfCPjASNxVIMWKsWuMn2JMBqTPm8yf
	 zQOIv6x8rkiT3E9GgTBQ8anODNKl2w+IcZpR0bGTLvuDtDy3pjvWnRd4vuvpVVdSbtg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=R86kViYL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
Received: from sender-of-o53.zoho.in (sender-of-o53.zoho.in [103.117.158.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42548606A31D
	for <iommu@lists.linux.dev>; Mon, 14 Dec 2026 11:07:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42548606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=R86kViYL
ARC-Seal: i=1; a=rsa-sha256; t=1797246391; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=cL/n2WJNSv63NDOVL2QS+/iXEMVZeTUGaPUh4NneN1PaLXWAD+vUD9MrIb5a2uRIhIquEbBmDgTvTce7sbtBY1fIDx/V2uMFeyTEq5qyKsELoFnvbkn6gI/dgY++AJN2en8tW9gD7NA76hm+fkaVeyTxkJ0NZGZmAwsozJwY7K0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797246391; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=6QkdtVLr5Y9PkbuJ6/BVh2MKL1GUhvMFq1Ofk3IgFPo=; 
	b=ADwrTeeKlC09zDwk+1SGw8/T18CDzOnz7fEfowH3rgpFIm/p6dCWu6z1Fn7Wlo+/34OTxJmZT/XEpU8V6Qhf3AeLdz2TA0UR/CEbPcJtDm0hYPFIsd01zswDM5WPN2CyseEhBfUUsqeIypxsKHlUYt0w2dGm8dXeX/hk5ERPMjU=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=R86kViYL7zdtnGoIRLf4oWOhCY1FMwHCI3Qb36nwmjzd1NuVr7UBM0FP5BA5LB+qkZK9VP1nCWon2uCH5EugRkNBoBCBKZr+oy+veYkZhu3wsp9MywolOBy7NhIvyclmEhWvedPPwDotl8hF0DKymmIQD/A3XHmCYBD3EgXYdsQ=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=6QkdtVLr5Y9PkbuJ6/BVh2MKL1GUhvMFq1Ofk3IgFPo=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797246390909802.5322372450444;
	Mon, 14 Dec 2026 16:36:30 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Mon, 14 Dec 2026 11:06:19 +0000
Subject: [PATCH v2 01/22] soc: qcom: socinfo: Add SoC ID for SM7550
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
Message-Id: <20261214-sm7550-soc-id-v1-v2-1-05cf157bf454@inferno0230.in>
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

Add SoC ID for Qualcomm SM7550 which represents the Camano platform.

Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 drivers/soc/qcom/socinfo.c       | 1 +
 include/linux/soc/qcom/socinfo.h | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/soc/qcom/socinfo.c b/drivers/soc/qcom/socinfo.c
index 1b18f3d7c061..ebf24390958c 100644
--- a/drivers/soc/qcom/socinfo.c
+++ b/drivers/soc/qcom/socinfo.c
@@ -548,6 +548,7 @@ static const struct soc_id soc_id[] = {
 	{ qcom_board_id(IPQ5302) },
 	{ qcom_board_id(QCS8550) },
 	{ qcom_board_id(QCM8550) },
+	{ qcom_board_id(SM7550) },
 	{ qcom_board_id(SM8750)  },
 	{ qcom_board_id(IPQ5300) },
 	{ qcom_board_id(SM7635) },
diff --git a/include/linux/soc/qcom/socinfo.h b/include/linux/soc/qcom/socinfo.h
index 1241a26008b6..93d64c2bb8c8 100644
--- a/include/linux/soc/qcom/socinfo.h
+++ b/include/linux/soc/qcom/socinfo.h
@@ -165,6 +165,7 @@ enum qcom_socinfo_feature_code {
 #define QCOM_ID_IPQ5302			595
 #define QCOM_ID_QCS8550			603
 #define QCOM_ID_QCM8550			604
+#define QCOM_ID_SM7550			608
 #define QCOM_ID_SM8750			618
 #define QCOM_ID_IPQ5300			624
 #define QCOM_ID_SM7635			636

-- 
2.56.1

