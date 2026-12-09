Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796857399;
	b=Ft0Hxdd1Wbjutkc3e/5NmJcp8kDEEYh4nQly4VPMvQmYdWjIxmAeDsq1dzoxFtW062Cy
	 azxxh1y/1x0Lc5KA+BbGGVWN6/VM89Q3PJR4bw6qSiQVjY1jf2Ia+9u1hl8B2e+ImdyUp
	 s2HiT+aKfQF8MFi3/l1/TiFHSTOrdmyg27NWOcVZHMlnpwLdcUstM2RcrOo/7xSvbNwJY
	 lA3cWR52NZGDMY1a7rNQDNXgB0gGm8mWKS5dNxDpGDEC5aAZHOJvBMhnQpHEM6xaSKV5i
	 GF+o/Gk9Vi9mdm+RfeXNmNDqkTnnroyArKfFbraSC3JkU0yajNkd1XVyzcchlmlmFJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796857399;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=DdQ1UR/MBfBVPfclWYjUgF1iumzgkb872KFm6Y5ZaZQ=;
	b=RPwjOV4+m344TwFp9FjBIFOYeWERniGqgkb3eJPqUgYoye8v6ThVtAZXrsbA64zRUdha
	 LgqVvTDN3B8L96cSiR2IBZYTcC7Guk3hw1Suk3kx4AAHyaFPJ1Vuc8tpkOm1UO0M3fsT8
	 sB9R51wSgDhsG10yWiufPie6Xt2cYqwV+x1l+3v2tiCNqKtCSkPfsZILOaNNJcRWZGR+9
	 b/tlHYSdxaUdOCpOcDf1XP5EyPBMIPQCXmKl9RBL4rOaIZLuRDwVpdA8zEgBYn/P6CHTg
	 393oZyUhptzp4Y8qQCcTHZIabGwjKwHBCS3Etq/h92Tq5eI1UgFmeumScK0sXHmvWhw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hgo9x+4n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1798B606A31A;
	Wed,  9 Dec 2026 23:03:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hgo9x+4n
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796857398;
	b=fpNghUZEs/j3zGUn3WtY+eIst/uw2Ji3ejGA7Hj5/vjOCHLllyF0TyaTpr18pZi/g68+
	 DLzJJOmGT0iuogiAZyzCPZyOYi0Lbd3O+tU8Vd4lKH66qvYYV/VgXEeGhFHy/eaW/PAwo
	 M3kYM5gIKKSWA3i7jRkHxt9v2UdQFeuS0Gi5bLxFAgp4QlA9MoFnly7AHakXMImuH9wzg
	 2bMdKf68as76cM9cZz9IB+cxqlOD8o7fODZ9M+J2lhXgXQOoHSifh/xoiwzf7TsCjmrdP
	 8jhhF2w1w+FImfT+G1zYqZtywtIJ0d3W6eVBcAsAoR9Z0gQVi0Xp0v30f6rLOCZ/aAA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796857398;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=DdQ1UR/MBfBVPfclWYjUgF1iumzgkb872KFm6Y5ZaZQ=;
	b=SPe7mkE78MWn7UtnG63d3s/jvsCBrwZqDdCTD1NYbYi7bXU+11+wrrINGhAWA0YFqjg6
	 tuTOTTQpHXSwvMx1uQDtB7RTWrccuAyWp6LMMtSBy0CVYDIHydNpvz72VyISf9HQw7Nwy
	 574G+yv3gRR61jsmelkKkFE1CDZCWea40efvuMTSd1is2WOW3iMmpSaFgNKeRVvvs/gUB
	 Uq/5NzvPBdGZ+pyoMSP/ta27ZbNATk10kwK6WnCIf8rgc5ovqFMTTwI8Bzq39O4+U33r+
	 OUVXsQPQm6ZQauASxm0W8P1rRNRQO9hlk8EyjOQ10SDgil7V4YjW40odPv9uXmD5Nlw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2770F1F0092B;
	Wed,  9 Dec 2026 23:03:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796857398;
	bh=DdQ1UR/MBfBVPfclWYjUgF1iumzgkb872KFm6Y5ZaZQ=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Hgo9x+4nyakTzayAcg35qyO7DhBtccEs2T0mZzDiSMzr0Hn5QtrQUsn9ZXs+In+dJ
	 jk4aNvW28jQ+go9EdejLo4AYFO5j9o8ONEvjjlBpU8ZuUtLjYKWMotCnf8fiiniXVA
	 nIQg8KtmI7x7eglpcNTdp1ohSPLb3WT26VUfDxzzdjT3EW+MIn8PvTOiNSaoA5eI7a
	 KOnGJ8bte4i25UCNz6RDsrNFUHXrlv1PGJLJzkUUl75A/5RGe4yz+G+c5ZM+uuo6p2
	 dGBgJVMfuUnzu8sbnVnEDfri41fUsPx4ytBJx4XbdYvO4XTTNvwsLbxume8q3VUKn7
	 9EOFPuKYgjKpA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8139C51C43;
	Wed,  9 Dec 2026 23:03:17 +0000 (UTC)
From: Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org>
Subject: [PATCH 0/2] iommu/mediatek: mt6797 support
Date: Thu, 10 Dec 2026 01:03:14 +0200
Message-Id: <20261210-6797-iommu-v1-0-773147f5c53d@protonmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBCF4avIrDVRoqOuIhbUYCRFWkQi7q7Yv
 ORbvP8CT47JQxld4Ohgz8scIOMIzNjMAwnugiFNUiXDCIUaBS/W7gKVzLoCW4M6h3BYHfV8frG
 q/u33diKzvQW47wfeDzUubgAAAA==
X-Change-ID: 20261202-6797-iommu-7613d87bc795
To: Yong Wu <yong.wu@mediatek.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: iommu@lists.linux.dev, linux-mediatek@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, Roman Vivchar <rva333@protonmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796857396; l=726;
 i=rva333@protonmail.com; s=20260510; h=from:subject:message-id;
 bh=fJZt26cTVXZCDkVXKwsYJDKq28hTsetKYiU7Gc0a3Rs=;
 b=NToItIvPDXLM8ht4C6sp1DoEs6/vr0pPzZc4ai7PRMoHPtFHvymk3rnOQMZi0xTnVTzIpPHZz
 YgNygclMWL6B9AIwbPGSJ1GKHdEEqHHbIehij/0g6EvT1KIoqtMBLNZ
X-Developer-Key: i=rva333@protonmail.com; a=ed25519;
 pk=zww/nWjBGoQ4POXCG0BV6fx2iuXK6jx77rsKPA5YK5Y=
X-Endpoint-Received: by B4 Relay for rva333@protonmail.com/20260510 with
 auth_id=777
X-Original-From: Roman Vivchar <rva333@protonmail.com>
Reply-To: rva333@protonmail.com

This series adds support for the mt6797 IOMMU. It was tested with the
out-of-tree DRM and SMI patches on the Xiaomi Redmi Note 4 (MTK).

Signed-off-by: Roman Vivchar <rva333@protonmail.com>
---
Roman Vivchar (2):
      dt-bindings: iommu: mediatek,iommu: add mt6797
      iommu/mediatek: add mt6797 support

 .../devicetree/bindings/iommu/mediatek,iommu.yaml  |   3 +
 drivers/iommu/mtk_iommu.c                          |  14 +++
 .../memory/mediatek,mt6797-memory-port.h           | 103 +++++++++++++++++++++
 3 files changed, 120 insertions(+)
---
base-commit: 799dd936553182df5770dde7f38d94c8337df75a
change-id: 20261202-6797-iommu-7613d87bc795

Best regards,
--  
Roman Vivchar <rva333@protonmail.com>


