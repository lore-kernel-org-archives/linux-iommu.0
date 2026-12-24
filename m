Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798133897;
	b=wx4qug9JrNE5Djw9NlD57xndxgBC40ME4Ae/wdlWpjjzm7kf1qz1/WT7fbEo1mXSceow
	 S5PcyIhCQMWUuMwtjAMlLe5oufebLyEcfQkEqic7G8kWbZioA3i/tvw60ChdXOIyoYlA4
	 4Xklzu20qXRyBx2IVlMjQkLacU3xdfzQAwB5rO57tGZ8GwtIyHk3MT6ndRA3S1TZq8jZ8
	 6sI+0YUuxfhJAukGa2T+cvZqTM+2wYSi0qF2ouu5+ALh4jNM0We+5fMxtxhoBvoJNyLfn
	 2g95zxeLF2hJv0FOaaXyN1ty9jO9J3LUYWu21vnnbmBxendKcY2d+Wv2ympPBMXc1DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798133897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=s47TgodlgAoGhi27jgd2poUq5fKs9+yUV7yTbUVBZ9s=;
	b=lUxVCeSs+CYgsGuUR7l7SJsmp+Jx0dQVMGj/BKb3d4HPETnnuZ6vHh1b5t8klHVLXHaJ
	 DzSgMXunBa6V8qgdVhwfDMeklUqA7LmdjcjxGXRprSrbO5fcCjQmuBMrbaXndoXI4V/5A
	 rOwAPxxWX5rEh0dmnMtz0dDq3dT1jurwKnvOn0AnqAmyKxSGZjS9OTK4qKZYCqKy6yEcd
	 L4IWLYpw7NpmfaBuvobBIEg4Ga1JnNVGsc7DYbwU+R3tlnBqc82tiFOzqQUTLYziOXZ+w
	 ksT4KWIRy8genMulfrjEuKSGEqF72xvPYHMBprv+Ly+fLlqUtS3vgi5ItI1llbRgbaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hHO5pmeo;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03B41606A31A
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 17:38:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03B41606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hHO5pmeo
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so2022898c88.0
        for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 09:38:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798133896; x=1798738696; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s47TgodlgAoGhi27jgd2poUq5fKs9+yUV7yTbUVBZ9s=;
        b=hHO5pmeoXLEbJENxdeLY6gyfdzYW8HKJq+p6/WGWivxVP2WUDC0poqybFsujw2tjCu
         zl9xmc+ULE6Qi/jigzV2MYoYXu24YxGT7F6Ni/SKDSRugn165n6T6xbt3/VHl1BuIH9E
         svY5yjwFstlm22TCw17PUmItnjSp6QOJ1g+CETd3okWOR5nNAU1nacFcVNYJ5Sb2eWjT
         9/SMhrZ101hlmCs42NK7ds44yMDw50cCuW+GjSm/57BRj1kWuwdqXNcZ2iefR+TP7nFm
         eg2LUBiqeDpM4SQyiDhC8oeqP9PnPylJCAS6hyl4C2h8rSsjGI9hwULGW1kRAvsgKhaI
         I80A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798133896; x=1798738696;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s47TgodlgAoGhi27jgd2poUq5fKs9+yUV7yTbUVBZ9s=;
        b=gmacNGICsRL6XpAlPg9oMQQX4m7fyrrIoS0+RL1HF5sPIlV+55XVyH9rgNmH9DVDwK
         Q35SN02H4mGZHUZR81xRdVlaR3bTneegCB9obABAK/h8lyO5bn4bISieV+BYbYB6v3FQ
         aCGbQGTEhGdKrFi2B7KtgXlbobI96tNV/PPSlbI2BXezGF+5M7zRZCi05/OytJujly5w
         RjNXHc4z8DtWZ3gl1vkZUnRQCStSK1byWQV6w8pYeKzYQwn2rvq/bV8d5t2N8ovORPvo
         fUMhu9GiHjsvMXtrXXA1FAjoJ8L/YKb5rEA691Ykg5u/t4JVJh89ZHWzWe941ZCqNwCL
         vpUA==
X-Forwarded-Encrypted: i=1; AL+hErETOLfCrRCyJCkbcyp3VcAw99k6sVqoqNeXKSAxTPzIG66qHKtcAvgnSG3WqQkYBJ7lEHRP/w==@lists.linux.dev
X-Gm-Message-State: AB4q+uFNV7ko6b7TagJEEtCuU7FLMNqX1C226ucw9/HsBoSFt4HjJubf
	PYuAKGD/Z+oxGb2wB7Bz5S6I6hspLcpX7sFoZVqNyeYD/2r+NRmj3ONg
X-Gm-Gg: AZFdTZebfle0RIH0BTTvJeVKDeEXli/fqYH+jRfB0wKbOC05vTqyyWCK0GhsUFpoNYs
	DOTduUHvACAao+VwxUPEgHBQP9WVZ9dRjGEwqeWT68Aynq/NBLRwyYCcEVcCS7o5KDMIB7ABVTP
	NhMTIQxAYhi88XpqKg5rk+EuqCtJD75yxDmV5dvLSItI0rGB5K25NznAqgVVC0yIbLGk3gbbymI
	PVv2XRfQHaRSJ8lS0moOxFRpLQ1Krck8QQjop6Ev/8kqsnhy2KhfLDeWQhf2VoN16nyyVw738m/
	s2KHsdd+IF9afUytvqXxZFLwsFGIus7dV5MFZOFnQeGdoyhW2EMtMWB4Z8/wm1UUYm6bL+ebcf7
	gg/xYQhkYI3uX6lWLiSeEn+KZJFYppeGuMTnUuJ+LIU0j2xo43DtRlDZNcl5YFlbUlypguwR7Ch
	I6IE79HV2VzAdps/9XlZEwq+yBRnYIAm0yihF1QLd3eiV+dE/6rD24wdlJ45ng6fzqvOS6WPhoS
	7Za84vk5dREX6TwXhBTbJdOO60RDKROnzoi3Ob8kaK3AL6IbzjhSbnvlH8yeoSYfwECreVW45wI
	nh17/zCy152BMwLQmIHVKmEXGVcBbJKCU6A4aJWbVBgV0li65rBi+/7BRGmX
X-Received: by 2002:a05:7023:e4f:10b0:1c7:1da0:9928 with SMTP id a92af1059eb24-1c9b89494f1mr8356129c88.21.1798133896143;
        Thu, 24 Dec 2026 09:38:16 -0800 (PST)
Received: from [192.168.0.108] ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm49907083c88.12.2026.12.24.09.38.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 09:38:15 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Thu, 24 Dec 2026 14:37:56 -0300
Subject: [PATCH 1/4] dt-bindings: iommu: arm,smmu: Allow interconnects on
 non-Adreno SDM630 SMMUs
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
Message-Id: <20261224-sdm630-mmss-smmu-path-v1-1-59eb5f9fc6d7@gmail.com>
References: <20261224-sdm630-mmss-smmu-path-v1-0-59eb5f9fc6d7@gmail.com>
In-Reply-To: <20261224-sdm630-mmss-smmu-path-v1-0-59eb5f9fc6d7@gmail.com>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
 "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, 
 Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>, 
 Martin Botka <martin.botka@somainline.org>, 
 Alexey Minnekhanov <alexeymin@minlexx.ru>, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798133881; l=1544;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=udpQj7HdhFOCCvNitOvoqoCcuUX2LmaFbvHTU6RoHfs=;
 b=iUtqWxLHc7zfU+O6/AkTkKdXHGx+UoIqqv9y4zTihqWl8aveeqd1SIE2Xm8U7G5V+KrdavO+/
 SQuiSd8MolgD3ctyIkqfLRWJen8Vz8JubIX5YnLZfneYqdhpHnyeFLG
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=

The MMSS SMMU of SDM630 and SDM660 sits behind the multimedia NoC and
needs that NoC's bus clock. The CPU reaches the SMMU's registers through
the same NoC.

Allow the interconnects property on SDM630's SMMUs, except on the Adreno
one, to describe that path.

Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
 .../devicetree/bindings/iommu/arm,smmu.yaml          | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
index e486d369c760..b964fe92af95 100644
--- a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
+++ b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
@@ -670,15 +670,21 @@ allOf:
         clocks: false
 
   - if:
-      allOf:
+      anyOf:
+        - allOf:
+            - properties:
+                compatible:
+                  contains:
+                    const: qcom,smmu-500
+            - properties:
+                compatible:
+                  contains:
+                    const: qcom,adreno-smmu
         - properties:
             compatible:
-              contains:
-                const: qcom,smmu-500
-        - properties:
-            compatible:
-              contains:
-                const: qcom,adreno-smmu
+              items:
+                - const: qcom,sdm630-smmu-v2
+                - const: qcom,smmu-v2
     then:
       properties:
         interconnects:

-- 
2.56.1

