Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.58.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798297435;
	b=r5xhEWAMur86ovWhV0/CtPEK/E1HmOTYFZ5VFRfvl+pg6pobsCGiJ+eZjUBg2SGnXcYq
	 iyauOuhMwHZfM1yT7PZL93NLQg24nSrzvWhQHr/XUga46B5QaCU0WH5YEnYPBloIM5rtR
	 qWOZIwIyCGO22CwyuW18wT2CiaoolpAexrGvHEB7onNY1mNLVpRu2NrGretwBZJ9CAtnE
	 xvUER9uOLAarIu7mgak6TdwduQLf2/+2A2S/R6Nd+AGB5Hfk1DwvtPmXjh3WKFrCMuoL9
	 nbA6eaGrXA6tLjkaltP5Nw+WSYAzOV58sqtF7WI8ZxEeXknFJ0/xHyjxsbL9hwjvsPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798297435;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:X-OQ-MSGID:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=HvtRjoDC7euU3s6+h5z1vATlL9oDBjYG91io0dZr0Nk=;
	b=nM1TJWCkuETjnPXa8PWPjOSVsLel5wott2AwS4oCKQM/ipD7xARHhbftGIijncjzz4P1
	 jUnDrg72tbmIFMczR5efO12OeO8BhA+tYpHR/3TG8Xb+Lm3HvORn3y4ym/gxeIuJYJpyr
	 yhFMvEn3a9J/7GMAT0P0Z3RDc+K8eG+3ClQZeJA47jndzxSgqbXprUXX8oUxfQtqs4B4h
	 WQ09JYyhKbP5TL6FBMO4i50da5kpfWZsKxWEaPFvdfiCd0I4dJ/t+ZISa0C5bSVmDz+jq
	 NtNKAM4bBvLFTmSdQXm1hKUXZWpEBf3V32Kx14wrGzFBM5KIMN2QUG5DqARMxVdhLrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=nyKDTL27;
	arc=none smtp.remote-ip=162.62.58.216
Received: from out162-62-58-216.mail.qq.com (out162-62-58-216.mail.qq.com [162.62.58.216])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 203E7606A31A
	for <iommu@lists.linux.dev>; Sat, 26 Dec 2026 15:03:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 203E7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=nyKDTL27
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798297423; bh=HvtRjoDC7euU3s6+h5z1vATlL9oDBjYG91io0dZr0Nk=;
	h=From:To:Cc:Subject:Date;
	b=nyKDTL277EhqDgcy96p4zpHXhcodLtVei2Dim4HpH7XqTuUHxXBsmhpo/ES7nv5eg
	 rB4bT3gtqDzzvBUFZ1XH3U2YoUrWsNDlEFKnnY+JOgL1By26kE8+Ms0PUq7LPybNA6
	 4YCy7DgcfBGdARz0KnE07/ulWIYrxTkz+x2F5GOo=
Received: from [127.0.0.1] ([240e:604:792:356a:b81a:ac08:e16e:2244])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id E8B26AC; Sat, 26 Dec 2026 23:03:40 +0800
X-QQ-mid: xmsmtpt1798297420thiqau6y7
Message-ID: <tencent_F8D4A257BE73776DEA1C3F7DD05929E8060A@qq.com>
X-QQ-XMAILINFO: MllZffuBkEb55YPWptQ3VRzhAuCc2l2/vXTRv7wZPvHxTJ/oiNSGz+zU1KwqaS
	 petXMZVv95L97IaFPIneFZHiVBz8nn/E44tJftOAXPxbgQ9LEc4aQZqL+SiGg+/OfQVCSqAIhC+X
	 4lNsfy+ld+IZwca7ws1ZenQMdQF74Q6SbZg0GyuR0A87wI8kNrOV2VUAF2DLPcda/RXukGGm/rPy
	 S8QjXo4wa/WbVkopYFlDsHs7ILmg77LLjROsFYjyQJfiOe11C4sru3kGzTaQb37WrBOGpsIdiaWI
	 13umFeZoGGKuvAENg1LhK7rnBYucULGeY0Dzufq6SzZjMBbGIsBULM1aloQVa9ZzigCxbztiQ7+o
	 TC4+hHmbBTyy9VbunnijsEO0jXtCio5kzlwOFMTIcwPbkYSubgUc/R6tvuFvSsOHG5g0++BUOI0f
	 vwhmlxRNdF59TdrMClN2vMWe7drVtE75eGBYbAVlqyur1njX/MyjlH4C5YxZAgxcu7eqNeqDBcLR
	 6HpwZbIiRLW+R0JGarXpfig4rR3GNpSWUfteD8rMazS4N97z3uBLuU0xgmrzmosL+PAKUrcd94Sb
	 ahhHLIdH80BDHfWwpWGMIj+yS28zICpLrR2/tzHsScaDIPgag7FInExvLpxOjPFOF0lXt3cTkR4i
	 APEc9i0oMI95mn+sEVFbcHgZxmoCKFwj3dzolQPFyeSe6iVmwJ6Pt2p5QwqAL5lCC1SJGDwIyphq
	 Ax9RUL1BdGFNElokgTXxFAzYHfMje7F5Jv1ka9oKjweyLFbf8Ig7BzkQe8M5beYV2Y+njl9Ceyfa
	 u8fZD0UFiyj2LVg3EPRmj9VKluoPziqQTKaySTvNrQd7pazqx7vew9a3k5C/NLiRgV8g8lRjOp5Z
	 5J8EF6o7tWpP652hW1J5gkPBHtf0Gt2QTP5FfTuPVRErG5JyppxNMk/VD5YboqAmVG/GSA6g7fj2
	 pSR63ymkDSQHLYXo/l3vBPoxRitLuBqPZAHfEVl6uI1mEFwxjKeYTS5DVIb4lVwQbe3SuV5MRzQd
	 4k1OhhvIiP4l6hEx0pwCrhOyw0tSy03ru+6KL2zoLMbLrmKRTXSNyTKKpX4qBmsSUhyzpo5g8Ljc
	 2tZHtHnGY5geHHuyPpQhxg8Sracu3LPGAaqdbZ
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
From: Anlai Lu <agicy@qq.com>
To: Tomasz Jeznach <tomasz.jeznach@linux.dev>, Joerg Roedel
 <joro@8bytes.org>, Will Deacon <will@kernel.org>
Cc: Robin Murphy <robin.murphy@arm.com>, Paul Walmsley <pjw@kernel.org>,
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
 Alexandre Ghiti <alex@ghiti.fr>, iommu@lists.linux.dev,
 linux-riscv@lists.infradead.org, agicy@qq.com
Subject: [PATCH] iommu/riscv: Propagate IRQ lookup errors in platform probe
X-OQ-MSGID: <1456e03b-f6ad-1e97-357e-ac51e0dbb684@qq.com>
Content-Transfer-Encoding: quoted-printable
Date: Sat, 26 Dec 2026 15:03:40 +0000
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8

In riscv_iommu_platform_probe(), platform_irq_count() can return a
negative error code such as -EPROBE_DEFER when the interrupt controller
has not probed yet.  Checking "ret <=3D 0" and unconditionally returning
-ENODEV swallows -EPROBE_DEFER and causes probe to fail permanently.

Similarly, platform_get_irq() returns a negative error code on failure
(and already logs the error via dev_err_probe()), which was stored
directly into the unsigned int array iommu->irqs[] without checking for
errors.

Propagate negative error codes from both platform_irq_count() and
platform_get_irq().

Fixes: 5c0ebbd3c6c6 ("iommu/riscv: Add RISC-V IOMMU =
platform device driver")
Fixes: 553a127cb665 ("iommu/riscv: Fix signedness =
bug")
Signed-off-by: Anlai Lu <agicy@qq.com>
---
 drivers/iommu/riscv/iommu=
-platform.c | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 =
deletions(-)

diff --git a/drivers/iommu/riscv/iommu-platform.c =
b/drivers/iommu/riscv/iommu-platform.c
index 952a24858a13..40f7fb1a98b0 =
100644
--- a/drivers/iommu/riscv/iommu-platform.c
+++ =
b/drivers/iommu/riscv/iommu-platform.c
@@ -116,17 +116,21 @@ static int =
riscv_iommu_platform_probe(struct platform_device *pdev)
=20
 	case RISCV_IOMMU_CAPABILITIES_IGS_WSI:
 		ret =3D =
platform_irq_count(pdev);
-		if (ret <=3D 0)
+		if (ret < 0)
+			return dev_err_probe(dev, ret,
+					     "failed to count IRQ =
resources\n");
+		if (!ret)
 			return dev_err_probe(dev, -ENODEV,
 					     "no IRQ resources provided\n");
=20
-		iommu->irqs_count =3D =
ret;
+		iommu->irqs_count =3D min(ret, RISCV_IOMMU_INTR_COUNT);
=20
-		if (iommu->irqs_count > RISCV_IOMMU_INTR_COUNT)
-			iommu->irqs_count =
=3D RISCV_IOMMU_INTR_COUNT;
-
-		for (vec =3D 0; vec < iommu->irqs_count; =
vec++)
-			iommu->irqs[vec] =3D platform_get_irq(pdev, vec);
+		for (vec =3D 0; vec < iommu->irqs_count; vec++) {
+			ret =3D platform_get_irq(pdev, vec);
+			if (ret < 0)
+				return ret;
+			iommu->irqs[vec] =3D ret;
+		}
=20
 		/* Enable wire-signaled =
interrupts, fctl.WSI */
 		if (!(iommu->fctl & RISCV_IOMMU_FCTL_WSI)) {
--=20
2.55.0

