Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796154294;
	b=zEgG7mWfVpdUlkPF0YQJEnRgrHClyPgPgp4PnkEi0v0iAW4ypuL5Fw28YQkg4P6cNxPX
	 WLK75Ke+ByJ+LImPKEZ42cAmzysYnCEnsk1CcINRh4auQWB8pxWNLBgX9/yRYKOCfHIwm
	 gwdA2A4yW3Cfa2P3vQOoFzIXJoUIip8GMl/dNT4CPRh6kXVoPMJC070NT0VjC+W2UqZRH
	 LK5X6o40qtDFSTzhNoe+fgoWBzdk9BHO4PM17xkFIWZEfEMVcBu6MR9stxl9GCjHQGfMD
	 jeRRo2yW3S/u3tQHuue90ie7Ch/0yP8WpWZrU5MUUlnoUCoZrKsbSJ96sV93GfqXmDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154294;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Ozbyv30nG/UkcseEvvfliwUVP5Bqt9QEVOXmsw2VUoM=;
	b=FnPydRZkLXzZtJfYBh4ATKmD67NIKnV4jxRAQT3lZ4HBCbH1WNfUxriBo38FX4ftiXDZ
	 hDBFb9F55EA//K/jMYAzFPdYqxeaBtSRXGaF1ScL1LbQV+Nwqnlsy8BPpuq63QDsGcuAz
	 IZS/Z5ji+u7IXPHZ2cwxDW9mguqR3AcZrj4ylYZ4OXRWtlIf6GhfeCUcqAA/bodkvItFb
	 cfTHgSII36cCoDPthsgRZKkMlGxmuAbvIsx22ks7slO0G+CNGI+tHW18x6XZgOAyuxHVv
	 ccn0fnoeySfcwQJWsgfD3ubIgyDjJSbWNIY9EuwomfYmgiWUjubLGd5piIFWMTaqhiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LtTvEY1G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDEE060A380F;
	Tue,  1 Dec 2026 19:44:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LtTvEY1G
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796154293;
	b=lU9JuRyYtFRKtnKMwyTWaogw7KZkPxO8ehQrJ3tpMewKuecrh5boq00R1YGcOS3gPEXZ
	 1vEx1MglxDWMaSzHieqzXFSNX9FlcsdmwI2XAxU5AhI0k8FBaAiB/+8/XSzZ1TGbnseSl
	 U5m0t+/IWo8RCOw3h8TwJsyyDJyDSD1Bq26tNHXirphGwAjg0tAlNcDlI84jeLHjHSd7f
	 zRSDULxdkP67qbh5Zrb6WUM6/ipLpLT21JEmwdIZ0+NT81FnSUFIcXGgFJBu0VjtUdF6l
	 AWB/bmDNv8BVeil5txZRiixvofFY9hXFsQxe//V1qU2iUZmUAlsrAggg60zZR9VZcnA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796154293;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Ozbyv30nG/UkcseEvvfliwUVP5Bqt9QEVOXmsw2VUoM=;
	b=nptS5XEUlsTW5Gmc3NTk4sxwmAsVi1HHIIPVyvpj1u62KUGHjjJy6aaSQOC4miQt3jE9
	 llA7/16vvCPPwgtPay3A0flFrk6Q6nazoR4Vn1ewVSQBsqUqT/+joglY2ZbSEPKAYcFK9
	 iRe/GoQiAnCDC1pDTQst9j949pdlkvqjia+0ZvjiHxdBaQCT4uYpBoZ3va1YnRswYDoUL
	 booiuRDVtBLS3hOb8NRNGQ2HE/jJrdyTpCE8E40kF9Jp3l9G0pOgS6ZqKAYigzQjHojl/
	 XmQ4+qjC533IJ5TBONKrx4bHOfw74cacEngd4TFk0JtL1VDuTjYjz1tJUuCP2MfVjxw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CAE731F0089A;
	Tue,  1 Dec 2026 19:44:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796154293;
	bh=Ozbyv30nG/UkcseEvvfliwUVP5Bqt9QEVOXmsw2VUoM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LtTvEY1GFhUqFNiWYAEEab2YGJUl3zqqu1IXX+98FBbF/uPqOMz4SHe8EW/S69Nuo
	 Qt8DvA2YoOjrn5nsKy6bX6emjz1o36HdyY32/BDLrMX2dgO55rTS3AsRrLltUYZ7+3
	 BBxmYeGR3f/RWNzRhVhkMzMlaKJ3ei+30BvMvft0T1jq2h2mbIIHZY/rXmhMjmK9tm
	 sR2wNwfED1bbTozSsUIzvPkjE32Uv3yx+iJTvVIa+s8EE2IJnxM2/qYCF/9MQXG2Mn
	 l1D0xd3GSLlfnGSGauF3RX4edUINBo32ZbvmvjUuXq1yxZE1D8Qt1px3kbR6tuwbM+
	 nlNvjw4/9fBRw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 554294F03B;
	Tue,  1 Dec 2026 19:44:43 +0000 (UTC)
From: Muzaffer Kadir via B4 Relay <devnull+muzafferkadir.mainlining.org@kernel.org>
Date: Tue, 01 Dec 2026 22:43:45 +0300
Subject: [PATCH v9 3/8] dt-bindings: mailbox: qcom: Add MSM8952 APCS
 compatible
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
Message-Id: <20261201-msm8952-initial-support-v9-3-06eea7c97f69@mainlining.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796154276; l=1080;
 i=muzafferkadir@mainlining.org; s=20260816; h=from:subject:message-id;
 bh=I16+XN8K8rNfKU1L0bsdcINi1E7crcKCXkZEZKHHdNY=;
 b=RjOTv+tAZVnj3lWmqIfhXhNp1zf2bRxmdZ0xOg5/yAUCZk66hoOgIFFbVBl+DGVPAmsHdnzj+
 NIOKpD0tliHCI3iDkKsxlLVapTrlFSnaYJsjEg67xMWX890hYnuJbP/
X-Developer-Key: i=muzafferkadir@mainlining.org; a=ed25519;
 pk=4zkv4suQ3cYcO4Z7CrV8JSSjEGLBGepUtvQCFjgnYIU=
X-Endpoint-Received: by B4 Relay for muzafferkadir@mainlining.org/20260816
 with auth_id=954
X-Original-From: Muzaffer Kadir <muzafferkadir@mainlining.org>
Reply-To: muzafferkadir@mainlining.org
Content-Transfer-Encoding: 7bit

From: Muzaffer Kadir <muzafferkadir@mainlining.org>

Document the APCS mailbox compatible for the MSM8952.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Muzaffer Kadir <muzafferkadir@mainlining.org>
---
 Documentation/devicetree/bindings/mailbox/qcom,apcs-kpss-global.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/mailbox/qcom,apcs-kpss-global.yaml b/Documentation/devicetree/bindings/mailbox/qcom,apcs-kpss-global.yaml
index 5110363a0717..c2b0d7394f36 100644
--- a/Documentation/devicetree/bindings/mailbox/qcom,apcs-kpss-global.yaml
+++ b/Documentation/devicetree/bindings/mailbox/qcom,apcs-kpss-global.yaml
@@ -31,6 +31,11 @@ properties:
               - qcom,qcs404-apcs-apps-global
           - const: qcom,msm8916-apcs-kpss-global
           - const: syscon
+      - items:
+          - enum:
+              - qcom,msm8952-apcs-kpss-global
+          - const: qcom,msm8939-apcs-kpss-global
+          - const: syscon
       - items:
           - enum:
               - qcom,msm8974-apcs-kpss-global

-- 
2.56.1


