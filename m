Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912495;
	b=oRZ53+0JKbX6qH5JlRyY+9hHTnWit2H+5qWIimguuxBTDmGOYVM3iaOy6kH5sHlqFHy+
	 QK83zpf/utrydIHmD0dUDaMRFBT6vwI3BTyjtM4zOmFa5Na+BKqC6lM2NEfTBIsoc+2rC
	 SvDT46x6VA3uRVLhQcB2w/RkDOCrpB/Wd1hNSW5P3w74jGIXshxayD/30aJ4SXUQ/VcHH
	 Wu9Cii+t0pqjSGGcAJicH7Rrd2YDeIRl2D06bmuIAcxR6GO055VZ3+LfP59vyPYt8CTsA
	 Q0oEMp/gZawCrUqwFQFHqunMKDHDmOQWx3a0eYe52hiz90plg5sJgZxesVpPhPCB2BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=8b3ohC3jpdkYiuwRaefCqaOLaz/crAiVxPqDCG4GDeg=;
	b=3aik7Amfr+3pbw820rr/DKpMo5h7dTgF/0lHSFtgckAZBHcoOavaSiFY2o4So228g0sY
	 4wbmpNxe0tlZGGiX9uwDTkrU4qOY8w+AKjBIVksIhH1Ycqz2MwVg/F98iLTIx0ikDhj3+
	 O65x+M2164dePY9EZD0AT9vsonApv8cgC7H7wvc5lKxBml8WNV+jYP04JMdgiwks0oERS
	 gCpDztBcG9GU/41wgmSCBOXEdGiauIg4loa0GMpATlV/qiEeSlClba1z+yA5TOkzjUb9I
	 bsQ3R/ixkEjb9sL2BpRQs8cUT5bSFuKiZARpRa7MdHmJulFnPx/BJuHRdTNeBe39KQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R2B4kfvJ;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4FCA606A33E
	for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 14:21:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4FCA606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R2B4kfvJ
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so7063215e9.3
        for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 06:21:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912493; x=1797517293; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8b3ohC3jpdkYiuwRaefCqaOLaz/crAiVxPqDCG4GDeg=;
        b=R2B4kfvJ0g6FP/xynFw6tvkH3LKffJT1VnECzQbD7WGTxDbhrJeM/am97pVnwB1g7G
         z+rQSi5zLZV0SV7seyf9WlOViwSi1y2UDbA6uq+8QysQrxQo+4ynyvnEIL0xasXvQGU2
         cEkJUOA66efyyazzY6JrEFz94xmhzq5yiDgcU2bIn+8zhqXL00luvmowOgQRjRF1NWsR
         SqLuF0xKkfA45X5atnKWo4/8rIt/mA2a3vOpFSPiFTbz4NCRSr8L/wvjUtnIApTJynz6
         V4J8mlrq6sIjukY1fLMOl3eCSJvjf6W0laU38ebV26T0zo7esWhVKOqO4cSqiqUbjk0J
         HFDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912493; x=1797517293;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8b3ohC3jpdkYiuwRaefCqaOLaz/crAiVxPqDCG4GDeg=;
        b=qg/NihI6iw0QERvov1gl0qLeiy6VPE93O/arR6VMnqgiGBksfa41R176g1Asp2xUu/
         F9bN6y+yHN7zi8oBsoKfpe666ilTHbqrXKZ1OP6wU9nV84mQjXLc4hiTtjw65paFlrCn
         DDBMwbqidY9hPuGs27NkSF0PjIkXeluXcOTGz4zQCYU8a0beckz2nRzv8kTF23mxBGcf
         5HET8bLrvKhqrziiQFe2SwAEercyJoko1E6u9nLXXgGBMpS7+M3GMDMB2/u491nH86rD
         ochOCuhIQplU4BynEIJ9n+itVaikXkg4V5gN3sAQ496UrdiPiq34b5/83mfFl4trOrHM
         GkKQ==
X-Forwarded-Encrypted: i=1; AL+hErHoV451ZtBPBPDA2FLN/SpJxhmAG34ZvY2viiZ44W5AI0Wc/OGITG/CVE4IFJHfuGFsVk00hw==@lists.linux.dev
X-Gm-Message-State: APuU4Z8jjI3ywXdF+woIsAN4nNOBMWAvR7kDNBdCKwsZLxvrYlVfAfUZ
	eoEzoLT3WAAx5O+iYvA7rQ4Woyjdqt3Ph3Nl0pNbMf+70ODFv8Ug5LfU
X-Gm-Gg: AZFdTZfuiDAarEcQSfaWPtv64buDFggNtPmHPKlaURkLd2dBE13ZQYFHElx5fLmWmO6
	w7Vfvp2Y2P7tnJkAh5VMyJ/S4jucQq+/Tq1lpAfryP3+QmVkOM+WyfB7Nce8tOZYD+G23MN3v8h
	EOhEEUA9uR4xBvGVdJn0CI118w8tFLMkwCmchPYiMlWkBGOXk3HJWPpTJMIySGlaHoYA9ZbWLcq
	d3VhXn4sK/ysn5p7gE4kXBRCQBWXS/aRG5A4KKy8Kt7w6FnuUF+1rCB8V7o+ecQSoLbKRDwbSv5
	DF0HPRNmKXU3gNYpQnx1PLc/jGY0GP+RPvLl+NyDUSZz7oeUKxHZx99Oj7iFc4Pkv/SlahEAzky
	8gGi6J/e2jRBez4LB0akZ23R0S6ghzgawMjKlxBb8yXJLKviddlpDUbeqIl+BoUJd+pQEmJn4qG
	4jlARAlJJnPh/zwpxj7mkG/SUbUDdBRXI8Ni05MO6p0ONUDUQ4oCYdijVieax+XBXelgs5pyI+h
	+mHkl92sIqd+YuE7wKgJCFKHGhoATAl1M/5ES+w0oGRRpC0SWA/lRf7aTSO2OTZR9gmsLX7G5QL
	bGuyj3O11uDbr0esjxq6ztwEImiNPbnoO0+qloT53y6H7uGYfeF7A+76IQ6nICNwZGy5rua2Q5l
	g
X-Received: by 2002:a05:600c:3b83:b0:4bc:1f4e:ba0c with SMTP id 5b1f17b1804b1-4bc1f4ebccdmr30694645e9.12.1796912493325;
        Thu, 10 Dec 2026 06:21:33 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:32 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:45 +0000
Subject: [PATCH v5 05/10] dt-bindings: phy: qcom,sc8280xp-qmp-ufs-phy: Add
 Halliday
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
Message-Id: <20261210-halliday-dts-v5-5-43cdd5b695dd@gmail.com>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
In-Reply-To: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-crypto@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=1066;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=m1sk2hA+3Nxq6t+0dlLFRrQWhQuwxbCLoMu+SE1/ne0=;
 b=TZtxs0l5jlX/tdV3NkOSVg5cQIp+kbW+dRZwweqy730O0zsLzCsOm4II9vimNB+bVfDYD7VQZ
 IMhKSOjAvzICYluZ190nux/I9bIGUYCpPjlzbR8VFLRxVQD+1RaebNb
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the QMP UFS PHY on the Qualcomm Halliday SoC, which is
compatible with the SM8450 one.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml
index 10435a0b5230..a42bba9b550d 100644
--- a/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml
@@ -28,6 +28,10 @@ properties:
           - enum:
               - qcom,qcs615-qmp-ufs-phy
           - const: qcom,sm6115-qmp-ufs-phy
+      - items:
+          - enum:
+              - qcom,halliday-qmp-ufs-phy
+          - const: qcom,sm8450-qmp-ufs-phy
       - items:
           - enum:
               - qcom,x1e80100-qmp-ufs-phy

-- 
2.56.1

