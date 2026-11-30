Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046420;
	b=chsD8laaUyvM+k/QgaWd7N/GXoxI9pvLEajYZS4loWO3BvNEukXmb2hCtqdJtTlyq+hZ
	 EZeLlU1xPfRFs3Isy4esD7DttZrlB0j5hQ7cyG0iOzN7v4mXCTBL/Q1tGowDUxfkwo1It
	 g/GaCDGsG9WwyDGKwRQMJrcnUh0KcAHSzg2/pRYwbNRZKeK26at6T3vjxTQBQmh+JYLQn
	 WanqVqJ7vJmmpbc/0OrYjK9BlcQCruYa6m3JlPQmGd1c4wBOUF5EWxdDLrSirZSqb/Vf3
	 Ba6UvrKuwFOnfqh0tLkpHRw4j+CBX6f9ouLHa8tlwQpEie7tbKMdd6KQ3/HUi8ImBVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=+ZKraDRr1i3pFiLzoYIEWaHhHBRYyhj/gKsvyx4GUpo=;
	b=T5/K2adNb6xyl6P5Vye+F4cDNnjDDrSVTnVtrj3FpcxsS+3cGkzKGWmjkrsQc7pDz8Gi
	 frNc8Uz+xvf/rXRRC8ZeKzo+KdB//0kuLZUywSw6wB15R1Wg4jdfoY7YXjtbd/05gEian
	 4teTC1q5biYVM8tPslufN35nvbxLKlPZ3BDGiUkFiwAY+IXVBaZwa/HdltoEgOaThNhpU
	 Dh/Ir4DNkoDpHtAIjOUwiKmA3TArbYgBDmuP0dz3UEKCDHYo9OoUtmyxk/BVEWTPmvf0V
	 BVbjWdoSr3qntVu0M+oAarpWdWCN1rBXn4pbCUNegCuqAhvCgGkQ9nGIqQEJ6+daCXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IS1ZsVwB;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E876C606A695
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 13:46:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E876C606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IS1ZsVwB
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so5218949a12.3
        for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 05:46:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046418; x=1796651218; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+ZKraDRr1i3pFiLzoYIEWaHhHBRYyhj/gKsvyx4GUpo=;
        b=IS1ZsVwBHzdISeBdwJ311yNj440p1UGWiuKXbh5ySlaVbuXu1JQO4ReqmHVQ4TB3gj
         sAjgej5DqUWOdaFwuxsbaxtOphL1zWzO7I/z1pYU4kZMdyLCLA8tDLtwyq9NCWlKc5Ah
         hzclyp31Bw8drx8uULupWEJKa4Hf9O95bTpCE3cTdjnVMq45hpw/jw5EtWrjE9P/bRMy
         g+hoWWX0Zhijqr2kxEvDSkL/xA3G8f6DvIfPjsAsjvE680p2/ffyswa95kLocIow/NNj
         1cY9DbyN9AhmWwxxIpvg4lZjn9nJBtb4i80J1L5/Kcin0GpU9DamMw1yhgPncFOUkDcn
         ++aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046418; x=1796651218;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+ZKraDRr1i3pFiLzoYIEWaHhHBRYyhj/gKsvyx4GUpo=;
        b=XgljCwkIAdEiNKOGU9TSwyR4M9IjWYBNaeWtWPzNrNddgqy9QLCMykzC212R+gBItl
         7bbjOyfsE/knj8cGNkohFwhsWRfu5Lw/nWWM5dluTmqRECPLPqjmJUxLdG6eIkPqYuQW
         BfU9IPBysLk2SFHmt9PTZEYnr5lQcnFrOZp27KEX8HEOKniNQ+NVjhVpQIApoAa9n39K
         6RjeC10pT75stqHmuyPjakvFX/BlLmgazLgsSza2NuU3QgVN+8xP+IB5hbiQm4r0hMs7
         l6U4QOz1bDE/lvtH/cYNe4gXLR+t1h9BrSsr8v65AWvkRnZfu+ict05E0F+fMOihkPaH
         hLpQ==
X-Forwarded-Encrypted: i=1; AL+hErEa2/eMbj9hryEbwPtTozxutHIgA2RfDdVTNL1ZGfwi4h9tOCVi94J/zgdNyClWynlDtG3x3g==@lists.linux.dev
X-Gm-Message-State: APuU4Z9pNnTPMxZKQj/jRoTXNNgYF5DkXJ8zlA43ExeNfrdnC7zTBYhg
	MoZ25iaCtiAvK2E4YdWM4fly+zIPLDtWx+VP17vaVDT9A49CuVqBaLem
X-Gm-Gg: AZFdTZcLM87MLiE4evo8rjjlEq7s8xLNyvcb7Eu0rlFZzcliZwVgfiU1gCgjYzQXQZl
	4MZli371DmxkKQOP/ti38BHN4b0RqQiGNEn3Ohovz2Ag56PPwKQtPOcWIwFkqBhrP/3dRXDksqh
	iOqtQePfK0ZjmR33eN6Wl4wj2utlZaJhgPiTTry3673cjCe6qQhcRr0TXzZv3Zub0x6Jn1cBIS3
	tMfEBlkUn9z5P9IHxDdoHII8EHXybDhIVgpoA4JRvBS0KbmggE4VNe36v7oF3PCKD0TmqTFA9CE
	UXiDtbSooOuNOr0OUMd1L13UIiJcR0yfkPSR5614XJx5uvbhfyIKP3wOaKvRL3v8v4sGSzYYsqV
	71uMKoC64y+4xUmtuGTQRvUbT7PJN8gBL+IpO0xkexSPOf/pwF4UgYcjP/na/yoegVql8l/JY+9
	TiT91TJXxgJJn0ZwaIdpoKBts62h6Le2NYz40mggtK8lKV0ODixQv3siIXohJ2xOwBmTC0bv4lL
	al/2srUITu/nmB3QTom9sUmyzWIeZ4L9UhEwKp/ptTDBInBz646X+GTfxPzXj+8CLw8npME2AFE
	ASjBQkMCUXKw1U28eqxkpKk9t6OSdKWrY8lrvA==
X-Received: by 2002:a17:907:3f0d:b0:c52:11d5:d528 with SMTP id a640c23a62f3a-c5211d5d579mr200141966b.39.1796046418277;
        Mon, 30 Nov 2026 05:46:58 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:57 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:22 +0000
Subject: [PATCH v4 08/12] dt-bindings: firmware: qcom,scm: Document
 Halliday SCM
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
Message-Id: <20261130-halliday-dts-v4-8-8bd36ef89b74@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=1106;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=OQO+LwEeY64jVYcmV4r5bBUUpcSQt6/n4JPVT4Z/sxw=;
 b=2dGOjP0yAnzCub1ul+PEcSVj/RAuvhsNHgVT/nZ7U3g4RAybqURd/nrxS9VgkdglP8rSiT6GB
 gmycYrHLYBMBIxoo0dLXlqAPcAvCVVHmbSKc/duSNRZ5ggmiyPJeRPs
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the SCM on the Qualcomm Halliday SoC.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/firmware/qcom,scm.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/firmware/qcom,scm.yaml b/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
index 40a267c54b00..fb3da66443ed 100644
--- a/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
+++ b/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
@@ -25,6 +25,7 @@ properties:
           - qcom,scm-apq8084
           - qcom,scm-eliza
           - qcom,scm-glymur
+          - qcom,scm-halliday
           - qcom,scm-hawi
           - qcom,scm-ipq4019
           - qcom,scm-ipq5018
@@ -225,6 +226,7 @@ allOf:
             contains:
               enum:
                 - qcom,scm-eliza
+                - qcom,scm-halliday
                 - qcom,scm-hawi
                 - qcom,scm-kaanapali
                 - qcom,scm-maili

-- 
2.55.0

