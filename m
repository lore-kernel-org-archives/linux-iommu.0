Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796154293;
	b=HqMOiuaA7lHpgfUaibbZm402vUWqHROvQJ5dkhc1FpuB4c0gv7B16ptP61noE2DUbRQm
	 TXMy0MRsmL0yYxEFnHDjwQMqRw0lWlh0h0UHar3+8nb9NQL5WBJGtFV6T2RWu5DIRnBUX
	 LZYpxzRwzCMEbSieO9q99S6HejrdShyD29K+wFqHT4C/Yv+xs7h9KnWopYixr0P0jHnl9
	 15LJEp9Ezc4Qt2J26wFWT72gOtq4XILt5oYwgmifPPTyaTsBV60tjihqyqZKsY9u9ojO8
	 +KQFaXYYGAI9Oy3DK85KZ4rnrMa9GHw0JGlR8IC1djavzl0YFsySTDzOtHxaNlOXzVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154293;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fu+i9B8I7C0Ojy1aauYY59ocTQoAfS2CTafBu4GXbrY=;
	b=oo8rQHnE+Dakqc8YkN4zqhBDAAnzZiSQfytdioTt+BhPbYYf59YwPXSkAuCJQHlnmyzd
	 W6309jdm6+6/RreACmPf80SZGrIFBaVnsjJycfxTrw9D6Ii2PxBzhgx49cvUTcLxiOIWo
	 BP0dJQkVt6Z+mru7N3DsUo8ClK72/A0ggVhPkUdZbYtAtIK4ybHFB0VLnX8RefqOc0Iuh
	 Qt8QgWY3ZAtQka65KsWLlHvsMkxtJuEtHxMBnshI5WQ7BBrnG9rTXkJj+XB2BsVHZ6nq8
	 1IlUhCZcNP3XlRwM7HpeQ04QpaUteSN+gtgp7qrqnEbeCIHTsP0umKcH2gB8256MtPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="eC/VvE7a";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 234A260A2628;
	Tue,  1 Dec 2026 19:44:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eC/VvE7a
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796154292;
	b=GSrNrzChxV5xiiJiA4ueQZkzk60IcIMHpzanTDRMwpOWmbJbccdNRsTRsIkIB0pZATdt
	 vqHy84wnNNtm0BfQgK8/U9gxg4Qe9PVFSedG99Cs5uhXTr22T6cxhVK8SLqXX6WQRWw76
	 uNPq54aiqmPADny0cZDcJ2VruFDKIMmqAfn6jj6/45E/cdDFDhipgp8wtAY2AYpesF199
	 nWWvUtXIVg0vURxXjTJZxLNui6tgo6CkiaYVf0V7a0aCoc4A2Cnh/Daq2uM0MKBIgdrXG
	 dDti9uVtOtU/7+iJj+SYi5Of+9bZxwv1OUNIkJzVM+vxTeKVxpnEkuz5226pcrHt5Ew==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796154292;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fu+i9B8I7C0Ojy1aauYY59ocTQoAfS2CTafBu4GXbrY=;
	b=VKT6x+1GODWnLJUaLraKW133tVBMl8Ob0XcS6lBrMwpDdaoRKTaq0ML5Sd3IzhDh6s7Z
	 XaU+dn2f2nnRxIQihlu8tuaYQ6Z7A7WBNuPVwJCId6GGTJS9kVxOLEwErFudP2AUlFcbw
	 QCHKvhcGws62Zxz8w3EYL6YEiYKntS/Q/xwkpi3WOwXlxpZevpop/n7fWH+Sd3h4jqaeu
	 0xpQsg8xHzyyWd/wsoItT4MN6L/5iqiXA50SlMbrN4NyBVdB5uWs2RibXg0CjINMjH398
	 SQf5F9R276U+f0OX9r8hoegxGfPhBHLIYNoSyEVZeIIYHyTu8Cwt6Wx90MFQZHTVfVA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DFDFA1F008A0;
	Tue,  1 Dec 2026 19:44:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796154292;
	bh=fu+i9B8I7C0Ojy1aauYY59ocTQoAfS2CTafBu4GXbrY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=eC/VvE7aH2eN4bfORg0y+GaXftrvFy2RaPm3r/oA0CtHohYAhGi899465Y0Ia8XSl
	 SRbW4/gc19nbuStfUPczzhv93SHq1yoOaFlzhKR/Y/GiMNontxLpJM0G7jZkeF4ehQ
	 myJJTtLB4L58KkY+7w8jwG7yenfuO0r28+PvsslKsB+jTPYwyDZgFKQNK88KMt9/mI
	 m7Uh2uxKRwo/B5RVHvSpLcWr7oIn77pf4ePVdyCXyAyL165w4cpLhA06C+FfE9z3wg
	 HLzijji+8k0MjKuUA3ScCuSJNeWISG6FKLbJWrFN7fiOxos7Fcyte5SwzChkANdmOY
	 Z1+xvH3TnZNvg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D41684F047;
	Tue,  1 Dec 2026 19:44:43 +0000 (UTC)
From: Muzaffer Kadir via B4 Relay <devnull+muzafferkadir.mainlining.org@kernel.org>
Date: Tue, 01 Dec 2026 22:43:48 +0300
Subject: [PATCH v9 6/8] dt-bindings: remoteproc: qcom: adsp: Add MSM8952
 ADSP compatible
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
Message-Id: <20261201-msm8952-initial-support-v9-6-06eea7c97f69@mainlining.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796154276; l=1785;
 i=muzafferkadir@mainlining.org; s=20260816; h=from:subject:message-id;
 bh=wpqVMr5fwe5Z16ddkZnbACKFNbo/0MVtRLCZxMsU+yE=;
 b=ixI8OmIlzEaXtp6bnByUC/br15H1XfvWMDe3EJB9OMjnrxZXMIPqo6eNSrTk47I4odSnXLLYO
 AK/7L8HL/WxDKx7nsPCNhojiWcveFTfqg/8+lkw2BN1J2Fso76eBUGt
X-Developer-Key: i=muzafferkadir@mainlining.org; a=ed25519;
 pk=4zkv4suQ3cYcO4Z7CrV8JSSjEGLBGepUtvQCFjgnYIU=
X-Endpoint-Received: by B4 Relay for muzafferkadir@mainlining.org/20260816
 with auth_id=954
X-Original-From: Muzaffer Kadir <muzafferkadir@mainlining.org>
Reply-To: muzafferkadir@mainlining.org
Content-Transfer-Encoding: 7bit

From: Muzaffer Kadir <muzafferkadir@mainlining.org>

Document the ADSP remoteproc found on the MSM8952.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Muzaffer Kadir <muzafferkadir@mainlining.org>
---
 .../devicetree/bindings/remoteproc/qcom,adsp.yaml  | 33 +++++++++++++---------
 1 file changed, 19 insertions(+), 14 deletions(-)

diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,adsp.yaml b/Documentation/devicetree/bindings/remoteproc/qcom,adsp.yaml
index 6cac1f77993b..4398e808b908 100644
--- a/Documentation/devicetree/bindings/remoteproc/qcom,adsp.yaml
+++ b/Documentation/devicetree/bindings/remoteproc/qcom,adsp.yaml
@@ -15,20 +15,25 @@ description:
 
 properties:
   compatible:
-    enum:
-      - qcom,msm8226-adsp-pil
-      - qcom,msm8953-adsp-pil
-      - qcom,msm8974-adsp-pil
-      - qcom,msm8996-adsp-pil
-      - qcom,msm8996-slpi-pil
-      - qcom,msm8998-adsp-pas
-      - qcom,msm8998-slpi-pas
-      - qcom,sdm660-adsp-pas
-      - qcom,sdm660-cdsp-pas
-      - qcom,sdm670-adsp-pas
-      - qcom,sdm845-adsp-pas
-      - qcom,sdm845-cdsp-pas
-      - qcom,sdm845-slpi-pas
+    oneOf:
+      - enum:
+          - qcom,msm8226-adsp-pil
+          - qcom,msm8953-adsp-pil
+          - qcom,msm8974-adsp-pil
+          - qcom,msm8996-adsp-pil
+          - qcom,msm8996-slpi-pil
+          - qcom,msm8998-adsp-pas
+          - qcom,msm8998-slpi-pas
+          - qcom,sdm660-adsp-pas
+          - qcom,sdm660-cdsp-pas
+          - qcom,sdm670-adsp-pas
+          - qcom,sdm845-adsp-pas
+          - qcom,sdm845-cdsp-pas
+          - qcom,sdm845-slpi-pas
+      - items:
+          - enum:
+              - qcom,msm8952-adsp-pil
+          - const: qcom,msm8996-adsp-pil
 
   reg:
     maxItems: 1

-- 
2.56.1


