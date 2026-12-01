Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796154284;
	b=l4zNjMG8BQnTKxUtb7k3SJnIWgv3umHBznqXI82w6KvHH9ZqJB41wsmsTVzRshXANDb3
	 7vudnuolDCaYBoh/A45x4wJdFI+xXe6752wniYK4hy6+mw11SUFMCQ/+qmu5uWAwQsvg/
	 oAORr8Mncek/QI/kx9i8uVtomqJ/xgRyyJg+IYdGP2LsSWvAeZDlN/Nf5foqfnA0BfAZ0
	 ijwaoVcnLIgPHXqgjIlhIduR1fIBa3TDXA3YYt5yqc2GYvz6Syy05JiXwAnkkuEou2O0X
	 lKaY/LIUp0yAcRQLg6ngrqIQSUwborNo48/iEO2dHFeKvMbYwg3CEF793XAiRtc50Lw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154284;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qIOXLVGgyDtU9+FW5CywvegVM22b4vrvGnbEWYOp6FM=;
	b=Jw2sIivlB9o7no5F4NwAbNDvx/hgBno5Obl2kZkAAZ4oISD5YDDOZFV8A00BmFwmoRFx
	 2+yp6Im/04kjLz6IWSX5BVx2VQ8M4FkVteE5Bro6Wm0UenBERI+dNVcAL0AgL5/D4tUmG
	 DH9XyTYeKVDtHsNEk2mpTVxb8f009/NTe3EvVFGk6CTMpUENIg8KEy7UaB5gpAn5kuCFl
	 XCKq30eWX6HHJxVMs9jZDVakxEwQ7vQrFgsDaZrPL5v97Y7xgwP9NLw6Yb+dtx34exSIc
	 Dzl0CcuBnp2lEUkH+cm/UeFsVQh+CXUYtPhP8p+AXubMcu1G+JOvjzx/36EXM5222xg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JyHdzbAD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C19F8606A325;
	Tue,  1 Dec 2026 19:44:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JyHdzbAD
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796154284;
	b=2jQ0c59hd5br304iMYx/iI8Qe5+HKdLItFl+a2YgEDmk1ARdLj3hlD8Czb+BGF+DZroU
	 ZgooB9qD1LvP6UljsZ9xOPNBPrQEQiOtAhuOEgNEDv0baQyy049avswbAqlaC0gmLOtqT
	 oogNnpQeciwwJ9y7+377DIOiSlSPMwxF1yfCoN19PY+D80dtYYnkSkZTNGiZMvCnNFrty
	 OB80XrLjproNRWA20BJBC8t+Npzlguc9l21sqNcZguNFmYsrMvtkJAlG9TutYm7qkcQJa
	 jC9IQKt0kW6HkmCpc1Wd2VtFgiYHzW+oSKdFWlazxUOWjZ3gpFx4hhLMybRWm35tmZA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796154284;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qIOXLVGgyDtU9+FW5CywvegVM22b4vrvGnbEWYOp6FM=;
	b=zJOhxtZROs0RvgtFKw7dKJNvIlxItNVCkWrXNic02YgC+7Yhg5peKPiFS9RdHj3bzIcS
	 XAmVjsPMUhINvX17LYEoWTv0mHy5s34zH7VaZwaL5vUzc0P4ki1S7HtHhnCxmKIxhdTJG
	 FRYVPHllIU8qQS4Mkb7or2Sd+Z4DxNYPJodAUXjBSu61FMqHg9l5rlxIMY2Ti/JzlHNQa
	 1hdlZtVNVkzuAWLT0SUewG04jujNN7781saT0BtnIqjU45GuMFWhJRrF4MvRaRkjuGkym
	 0yqJQ/Xdv+3HwEPvc2BlRLpivAnNsYOO6dFusa047wxc5mzU+xbPIH9VI9B3pbc9TJg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7DA941F00897;
	Tue,  1 Dec 2026 19:44:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796154284;
	bh=qIOXLVGgyDtU9+FW5CywvegVM22b4vrvGnbEWYOp6FM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JyHdzbAD3hy5DbpYFcWDuy5/jmBDtzB9yFfBmC+do0+rm9huqUAq36OVK0Y0ASboM
	 2rtfynkw4LFdhIDhNRTaEKamHFogyKm524pjw+yBz/mMJthuYMMhjMXVy8X9M9LUIi
	 nhQnYbBCUx4mh3VEmwkACV4Vhwu5aIZmXR34GqubZkBns04Rz1k8W3JwMwpY4V6+jq
	 01Zn6AsakLdPzWDkTWTUsMKTJPLARrvX+l0NC7NZbbgJQL1hhp0jK2U07G5SS2fuxU
	 G87MO41YUTJEnp49VJy29gH6flEy2XS3rongCZalSooqmh3REV0wapk8JCVJRiyK3L
	 TWNtcSEo5m+3Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 05D754F02F;
	Tue,  1 Dec 2026 19:44:43 +0000 (UTC)
From: Muzaffer Kadir via B4 Relay <devnull+muzafferkadir.mainlining.org@kernel.org>
Date: Tue, 01 Dec 2026 22:43:43 +0300
Subject: [PATCH v9 1/8] dt-bindings: iommu: qcom,iommu: Add MSM8952 IOMMU
 to SMMUv2 compatibles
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
Message-Id: <20261201-msm8952-initial-support-v9-1-06eea7c97f69@mainlining.org>
References: <20261201-msm8952-initial-support-v9-0-06eea7c97f69@mainlining.org>
In-Reply-To: <20261201-msm8952-initial-support-v9-0-06eea7c97f69@mainlining.org>
To: "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Jassi Brar <jassisinghbrar@gmail.com>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Krishna Manikandan <quic_mkrishn@quicinc.com>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Kees Cook <kees@kernel.org>, 
 Tony Luck <tony.luck@intel.com>, 
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: David Heidelberg <david@ixit.cz>, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-clk@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, linux-remoteproc@vger.kernel.org, 
 Muzaffer Kadir <muzafferkadir@mainlining.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796154276; l=969;
 i=muzafferkadir@mainlining.org; s=20260816; h=from:subject:message-id;
 bh=6ES5pbvQz+wq4imWpcKL84ZdtVKeAqyUa8/jCCcccww=;
 b=z2gXpKIQjLBCN2/dfDSKap7yNYxDFGK6cO4sIBRWnCb23B4VOzg4x0qafP2r7e0vFZx/3gjV/
 fl/GdshODLNANTC+8fu2jhMJM/5Chnty/qq9e2mKbkjiRxoz5og0std
X-Developer-Key: i=muzafferkadir@mainlining.org; a=ed25519;
 pk=4zkv4suQ3cYcO4Z7CrV8JSSjEGLBGepUtvQCFjgnYIU=
X-Endpoint-Received: by B4 Relay for muzafferkadir@mainlining.org/20260816
 with auth_id=954
X-Original-From: Muzaffer Kadir <muzafferkadir@mainlining.org>
Reply-To: muzafferkadir@mainlining.org
Content-Transfer-Encoding: 7bit

From: Muzaffer Kadir <muzafferkadir@mainlining.org>

Add MSM8952 compatible string with "qcom,msm-iommu-v2" as fallback
for the MSM8952 IOMMU which is compatible with Qualcomm's secure
fw "SMMU v2" implementation.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Muzaffer Kadir <muzafferkadir@mainlining.org>
---
 Documentation/devicetree/bindings/iommu/qcom,iommu.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/iommu/qcom,iommu.yaml b/Documentation/devicetree/bindings/iommu/qcom,iommu.yaml
index 93a489025317..9952b9da9a6a 100644
--- a/Documentation/devicetree/bindings/iommu/qcom,iommu.yaml
+++ b/Documentation/devicetree/bindings/iommu/qcom,iommu.yaml
@@ -27,6 +27,7 @@ properties:
           - const: qcom,msm-iommu-v1
       - items:
           - enum:
+              - qcom,msm8952-iommu
               - qcom,msm8953-iommu
               - qcom,msm8976-iommu
           - const: qcom,msm-iommu-v2

-- 
2.56.1


