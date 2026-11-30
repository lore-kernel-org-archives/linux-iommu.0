Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046389;
	b=x9eCrAsB0VxK5f7XX1nMZwgnOHv/4ODcx4aBdEAf+zi9EeYVR5T/T228BM93YIqZzlpQ
	 md3F61G1srzieuv5gA91Rh1A8OLBz9l9TeLsRJxf1wQa/xFxtUHl0okrZmNoIfkjVe3lh
	 iYNhQR8K7yk/j1MEA1JEGvQpA7wQ59dWuF3am/9iaoWmOuLzWJozPT0V7vdgvYt4fcXHk
	 RxlC3QPI87mChzZHTIbCKohd9S2pe8ef+npX+vSu4Zs08JyJPETCUOBlF6VMaMcVBboeR
	 zz20ox2mnewfbp9VRw6N+NadkvNApb2F2jKCVeaTpRjZC8rIO3+AAibgsL2RDa7e3pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=drwleRdoQE3pkKiq8NvL3TA0ZreOLUUT7TR68lPFDhc=;
	b=X0pECw4aQXowQf3HfHnJ2jIcwVt34ivcnJu1F1XqXztHM/sx4q+XIvwihD7+b9yg3fHZ
	 GBr/KsHbPMm0IUGWYX7eh1M1tIc3SRT0pg3Z82i1x/mQl3gRRwaDKsTv+Zq+4kj2Qwcsu
	 LSu9RvzB1d+mLYgY1uCZx2XFlx3eGBeb4YyO9sZt/3TRMUxm7Nmd7AGfBQuvyu//5q2Wc
	 ZurNiJs/89M7lL3fcKjmZJiL0zETXiOjK80ZmFoT7TEw+EJlOeyPmS8Sktu8plZ3y+SQ8
	 QuBlTOmVK62PidqTnYlfSh7h33+xYSkfLDqa8PXKdyRCH3SqyekbiPBWVzpobis+Ylg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kPzH4YAc;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1219B606A68A
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 13:46:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1219B606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kPzH4YAc
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb606491faso54772585e9.3
        for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 05:46:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046387; x=1796651187; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=drwleRdoQE3pkKiq8NvL3TA0ZreOLUUT7TR68lPFDhc=;
        b=kPzH4YAcQTNsP7jaFO+G7pS427S43QVHrwQido0kpRGWv04x86mNx0MXqEc2XdQsFN
         TmoFJgqitLEJxEOAG4lAfEPo20NQ40j8MNeWYmYAEN8S3qJe7n9w74zXyXmimqe7JqB3
         jyxPk7KgyI5A2m/E8yhxgrGtCrK6HE4lBF83aFNNW6F/xtflxX2zkK93r4ETk3HzTszu
         vNfwAlvbhA8tZ3qpu1HrdfyqTMzQEcXcxs5wNzK2vbqY+93nzWDdZWRpMUsQQlC5Zlhz
         FRF/ubIu2xCIyUSugOTsjDGFcxlcrGt2G4hYO+TJr9uPdMM4JPUyB5m//CQy1CiV63JP
         FPgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046387; x=1796651187;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=drwleRdoQE3pkKiq8NvL3TA0ZreOLUUT7TR68lPFDhc=;
        b=qFS8SdEzh0Z+/fXTaxTrO3MTTe9i+lUbq4zQ/9y8MZLad3+5gNK+10WPkrA+q3xJuH
         dUFfaQzOovy1pr+ttoO+Io0lJcj7MkuAG0gXF5z/o11gZJdStdm0V3pfZ0STr42vmqby
         CJBRYMDSBC2c29lEGu/o/UNw4usW1yr/W4rD1MuL6XnN3CzWdqZMxNwWWXCnp5zjMRuo
         Bo3J/kEhNa2dOVpme/MJvBiDLblVldrY3b2Mg+zhJmNv/yud3DSshCHvmEvb2h+qSvwa
         SBvZUe+2t4o6TCnzr2ztm9kTg+Ynd8W1M8elV6Krzi6icVbfmnHG2ttjMqGkH8+d7eRU
         jHxg==
X-Forwarded-Encrypted: i=1; AL+hErEiO+G+s69ieUD+5M52aHHx1o8n2A6zvasDVlL8dijnSk9J0/smV/2+n6E4GJ7T6iO00GwGLQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z/+4gAc6wX5C4UJ9Jpd/BAKV8p3o9kEno2n50bG1HyXevKzCUMf
	If8GzJ0wL6DuBRKqQs0cgAQWsPQLVYr/55auNLSwP/Jxvxu4adezTqlg
X-Gm-Gg: AZFdTZfxjUebw7ghCsRoHJ5C9cTEpRaWWZFfI1uPjT3pSDJElFHmgkL3leeWk2wdAWL
	/jSmn/CcwHWx5X4RI8cCHhKqOH6FcONnQGlF3e7JgGXzX8jg39SyMKj+72uKf67dV36Ya1GNQUy
	5MptItS9PI+ILL6+vvoJhfwbYeHLLzgaBUq7TqlQZbyUF9vlWq0uxc64K4nif3Um1VPpAQ/ep5D
	pk/gwqfW2drmCoGUSE5bNL32MrdVh2RyEHauLvUZnpefPu6Xf+frwrlO8rPce1Xp2mP/bRMkYL0
	g/9PAe7pNnS5wzMFM152aH486DS9PUAo+y7rgPjSuDqT9MSFjC4LA46CHEOzXXQY6tYIJLKxSzs
	HglB3CkSRlz2Iq0VaTT6LLGJNCrByQa/Lr8hEcwJdi0HaXCEC2aKfzpjtoi53K0Ziavvc/Jcht7
	QiOR9zBxvW36udsH0JA0t51GRYFlLEpDDrppt1H9t/NM9Pbc0s1OfU0I4bfEz79MSHRnwdfZhxM
	XZBRReB0nDoIrrvUxxClFK9l1D1ZaFjBk0o+l4KyQKep2jcbthjWM5GcLfr2omYpyMHVpjPFIae
	Eum8pXvLB4gWuAQ1V8SjsSe1GVFj9rFNM/K4Ow==
X-Received: by 2002:a05:600c:46cc:b0:4bb:6f41:399f with SMTP id 5b1f17b1804b1-4bb888236a3mr695890895e9.24.1796046387490;
        Mon, 30 Nov 2026 05:46:27 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:27 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:15 +0000
Subject: [PATCH v4 01/12] dt-bindings: interrupt-controller: qcom,pdc:
 Document Halliday PDC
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
Message-Id: <20261130-halliday-dts-v4-1-8bd36ef89b74@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=910;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=TIEe9N/cyAzKgpuoZBtDZhrBfZnBIMsVZBId/jMf7sU=;
 b=rEZ5A5Jk5Y9C0QCucITkftTgHHuBiyDror+kWFc+JuROQgIjqiU2Tg8C1IW9iSHBqIcPc5aWs
 qJBrw/KbYMgAMRWpV7z1bXEpS+hLB9XOboXJ2MSae4WOU45Mb7gbYiG
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the Power Domain Controller on the Qualcomm Halliday SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml b/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
index 8401d3b48e0f..cf20041e86c8 100644
--- a/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
+++ b/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
@@ -28,6 +28,7 @@ properties:
       - enum:
           - qcom,eliza-pdc
           - qcom,glymur-pdc
+          - qcom,halliday-pdc
           - qcom,hawi-pdc
           - qcom,kaanapali-pdc
           - qcom,kuno-pdc

-- 
2.55.0

