Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046429;
	b=qY42zK/Z4z1aYVMb0G4RgezLeTFHm2iLLHLoXTs4Qkn0V4h4F2K2mJ/7qBYb6Fr+3WOx
	 PuB2OdFONMdsuo9kHJhB9alkctXEDLajP+yZO/6z87RN3zRgY1SyvGg4CWD/t/f/aMUL1
	 APM1+Sk+zvhUBoGv03rEARu1OHmerVxbdPHZk2egKlHTeDcBfbbaQHuOR6kL36M+eyZ4E
	 ihsEkjquJbSoCAA89/5Eo5VWaXdHDLQjue8/HyHwL1AD6wuqpLCSqWc4HduwA6H3b83F1
	 uZp+Gy4FkErYa4TqjHsL3D6Xi5ILvF73rRGuqW1zBBilAGcbI/FHgtFH4Kl7kesJ3YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=wBTPxC0PGPJb0ZzccTEatk6i4y8mxi4a8uE3Zjl+2mI=;
	b=p/vus61Uhx530UIFdpfIfhzkGsEviBgmfaYg5RcKTuRDPxZvYUjY5pX3J9X8vWkZtTkz
	 WfazYgGl5O9LwIR9P4DZyQg/PCXfOQ7QlCshrdWOl3lcOfQofDN25tlmC8o0Z7Hl+Iius
	 GMjevC/BYm0AZO6RNPiXJNhZMkG/M2tB4ce7t5sg/ys29ht/7VWMK67qmc/JsbAoPYQAN
	 TGSoraK2Hx9RoOPCN9G+T8lE3qEaiCYHndKcvDcHYYA+QOm5BfrW6hu6F4ZPloIFHBst5
	 Yt8YH9LhSpkLkqDvDLEBZcVl2Mq3Mnn4P73t65BlQcBz+vHZM7385ytselqg9eJjjLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OeXavgln;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CA1F606A333
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 13:47:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CA1F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OeXavgln
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c51c294cef6so416764566b.3
        for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 05:47:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046427; x=1796651227; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wBTPxC0PGPJb0ZzccTEatk6i4y8mxi4a8uE3Zjl+2mI=;
        b=OeXavglnvMxXkn9Su0e5YwH/MokfSdHwF7wG6FY6dLjeKEnvANSAN66RjsrGMoM2+u
         GGw4IhLbajYXkl/QgiMGOvig4rcVNdhHUOXiir8qhTuTmFb5xo9v/cTC4ZbOCRCZeTr+
         SUowwBazA53or+t1zNPqyPHO/tP0/Z7xWRcxgAng0VrRROjtizvwaqcrGTiPgrBcJLND
         wTGEn7ptYgtLr4nQimXrJ1lA5XuIg6YTAEKOCbf5GnslorArnLYlNNYCOuv2hKGYi38+
         Bd7Z6Rmfb9fmaUMvcp+ZTV8/wdqO2d8Tfmq11BDd1IEu506i17/teF8py1sYXCv4snSN
         ACVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046427; x=1796651227;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wBTPxC0PGPJb0ZzccTEatk6i4y8mxi4a8uE3Zjl+2mI=;
        b=cbDY7G3aqta7LnfQZpgJjqUfVXLXAsptOL5TYWamnox6CGaGmpyk2NvJTo9JIXV0Iz
         7Tu3G6T4JDcyM3zZpA0ti6ZrdjiXrZIwQiwipbWsJxL5dkbDstL3TVPp6YsLAlSb2Ez+
         oOqLYIuJcgiODgUMSP9TRKT4CG4YteE7PE3z5qx/nJVdnUKJ2IHwoCGc9zMBE4jhN3Lm
         tIx/ibDHoLE6pZCRlUucKLknJciUwmotZh2PXOFxlK1s/s/fqwStilQaynwda31ZlqZu
         nv8qh1sFWNEzDnIDlp5LXd/sde0GULHDQDFN6tjOWRdZfBt/G9aOKHQDcCYx+TR7z2zR
         LsBA==
X-Forwarded-Encrypted: i=1; AL+hErE3MllXIbvAt+1tD0uinnGVS7IQt2EbWIi5P0nv/cUOgzs1xYYqFSmFqVYLHdpB+JVsLYQTJw==@lists.linux.dev
X-Gm-Message-State: APuU4Z+N8mcVrfVgeFryAwTVwIO0ncjf/4eWz4fJI61QFxxhf18Qr5hn
	alVVwydL9jD9SI+GuFxerdAqltD63ImOiNJiAcfYmGUNY31QtRi7bbsM
X-Gm-Gg: AZFdTZeBckeSFzDxqQkTaaX8icbvw/3uUeNFDv+ZBmm30nnAOQJrTJoFiYP/pWDKWu4
	hYMiBPhJUxIG4RHbq6LAslwy4WNc30tKJY3yS0pP9C1GBBZpB419PwCuAWSVW+bG6LL8em6JtRM
	Wq4Si42FAvqKT04zJ8Z5QbQxNPSbPhV4/4aSuFcx+g9Bd9wzhsApMoeL7lD1+TcmnUZg69yesBU
	v9Tu17Twr5GB5yDKpWGwN3lVxyFG3m9HoP0z1Ifo6Bj5PrvktpGDfqt5EzllvsRpzbLxRobuMLr
	CLxYgD8el8pV0TEh4WFOe6lbtMaZZuzrudOoFgB02L7A9nBW0FdIdPI2pQ+fO/tKCbhh+czWraK
	b0SvGPsc2FT41AedtmvXc01vsLs0Y3wqV0bpZElgUmJij+H19gutKGURTJBqH/KZoQl6VTeAm5z
	X6yLOeYz+LEKt/Uns5+faRQikymWseCrIfgHp+8ppAk+PqtAxC0NddBoWLvoHTvX63q1tRzT0hI
	FibPpL7xhCMQevjhwpX7hiLtl73+x8SrpXPNIyvQDSBIK92YS5XnfWObohr82GovKyWkzA9OXhU
	li1fQapMqN+KWly1gy3GmfMgL2Bj/U8k58AWHQ==
X-Received: by 2002:a17:907:3cc5:b0:c2e:40a0:7978 with SMTP id a640c23a62f3a-c513aace8bbmr2473542266b.9.1796046426560;
        Mon, 30 Nov 2026 05:47:06 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.47.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:47:06 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:24 +0000
Subject: [PATCH v4 10/12] soc: qcom: socinfo: Add SXR2250P SoC ID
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
Message-Id: <20261130-halliday-dts-v4-10-8bd36ef89b74@gmail.com>
References: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
In-Reply-To: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
 Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Georgi Djakov <djakov@kernel.org>, 
 Sibi Sankar <sibi.sankar@oss.qualcomm.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-scsi@vger.kernel.org, 
 linux-crypto@vger.kernel.org, linux-pm@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=1280;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=a5vn5DpVaT8mu1GOsOoTkuEehrYDYhqnWR4mvsXIO3U=;
 b=VU4PP8Xo7jvwC8NpcZuPR+Qbd352zlVm7J6d/6Wh6oVD11p6hMC27TlcC9zyFZFEFwhb/S3fJ
 ortYvx87E91CnpXGI4+dlQvDxgTzKbRt1MS0xBNrY+ixKuy6dFScRic
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Add the SoC ID for the Qualcomm SXR2250P (Snapdragon XR2+ Gen 2).

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 drivers/soc/qcom/socinfo.c       | 1 +
 include/linux/soc/qcom/socinfo.h | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/soc/qcom/socinfo.c b/drivers/soc/qcom/socinfo.c
index 18105ddcf04d..72d282f17b0e 100644
--- a/drivers/soc/qcom/socinfo.c
+++ b/drivers/soc/qcom/socinfo.c
@@ -529,6 +529,7 @@ static const struct soc_id soc_id[] = {
 	{ qcom_board_id(SM7635) },
 	{ qcom_board_id(SM6650) },
 	{ qcom_board_id(SM6650P) },
+	{ qcom_board_id(SXR2250P) },
 	{ qcom_board_id(IPQ5321) },
 	{ qcom_board_id(IPQ5424) },
 	{ qcom_board_id(QCM6690) },
diff --git a/include/linux/soc/qcom/socinfo.h b/include/linux/soc/qcom/socinfo.h
index 317dcc26c504..3a3d7c7089d0 100644
--- a/include/linux/soc/qcom/socinfo.h
+++ b/include/linux/soc/qcom/socinfo.h
@@ -170,6 +170,7 @@ enum qcom_socinfo_feature_code {
 #define QCOM_ID_SM7635			636
 #define QCOM_ID_SM6650			640
 #define QCOM_ID_SM6650P			641
+#define QCOM_ID_SXR2250P		649
 #define QCOM_ID_IPQ5321			650
 #define QCOM_ID_IPQ5424			651
 #define QCOM_ID_QCM6690			657

-- 
2.55.0

