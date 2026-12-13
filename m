Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150852;
	b=YaT+TXXpl0llhROywGxvEIU0kQbxN2o1z44BLNoYArDie8p/0aL3ZLWFXwoYCsyscvCx
	 GCc5bLqbdDIeGKW7sLY3WPPcvATMe35C0uPCmjA/jVp5Deuq1pnj79b4X/oTAfjai5vEP
	 RFO2ZfJoBpwm58kTqG+k0nhc8yW/8j9QqylinKOGXbXzciyO7loAsNThM4nVtOtmG6ia6
	 nIUX6bUPvvNekpTdopjsYSOvbi7bJPPKi5fP5stUQnyIFIthT7n/FO02O3i/hUY2H7b/q
	 PNJovpxgK6/rHnPuKVy3DbNW7lblzUyNH9hrvTjD8ELHO1H020dRQ3x/ddHqGCHSjgg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150852;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=5+4j2/3oygfxVK7D2xlml5sPpY7TvmeuLW8cTgYxk0U=;
	b=F2r57I4IWyyYj36uF87f8bfBS8IyXeZIJA/4V173g59Ie6Al8SITV8ardDFJ5atKNdcj
	 txH9aKAgDP7U+aCfw/bHKQUIT1TpX2xB1v4ZGRnzM2eHF9GBf2Yf2YQwS5OLHA/gpcauJ
	 IQgVTBDns8PA6sNp6XUx1rOR+IDsBTQ+rfMA1CEh425TD3u6o9Difxe243GeCaVrFoNoY
	 dFF7UWFKAIqwub8c6TgKy3AvnmdpaTmHUOLfzWgX/Z+nbwsD8vOIiKMkuuGC/c3O4GlVo
	 eR8v0pG+vW0kFWT1dkibzC3wqrdWGGDAW4eCP3lw2Il9Uyi00CewrAN0zSix0/GfP2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YJrozu+5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 258AA60A2604;
	Sun, 13 Dec 2026 08:34:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YJrozu+5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150851;
	b=DR0HxrLrdTWsEPDH8SiopMH6rsanKww/IKHWr3ay7426YAMfN/oZxNRjddYEzGYD3/g9
	 RZeEv8VnqxgVzrKu/KPmOhEJdWOUogc6hKaPCt9gpOmBZdjutKDnWlYF+t0nNMTdzKlHD
	 RiDZ893xFiH17tNz1pM/zDgOQB/MNulfepGfyDHKJ6PgUIgan9uBCroNMiYeH8fogeCgQ
	 H/1uZNrfsugsu4U7uKUxppDgRn1eDfU693kz5ZPLOyB9X4XQLN63BzNcGW084K86fXOMf
	 X8iE19W/GSPGI7G5/bp0JmxJekvagY2O/OxMUCV5vvWUI51GOBktFoNCQ+Jzwk3Ulyg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150851;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=5+4j2/3oygfxVK7D2xlml5sPpY7TvmeuLW8cTgYxk0U=;
	b=c4JM+nlwCPAFPCpYKYpBMFYq4XJicHHoeAgky04pzg2agSdPZdGv8Aip4BUcKHrfIrtP
	 j5N0s/BTLi05h6vO47AurTOHJhAwnQThYhwrn99NQ0Ix2TyWmDa4hVlQ3aiIDfSPDpVOf
	 GzrYd0rNXGtWgRuh1D89pYMR1oxwKPawOyAimCM1284t/1xpKiBDYde4a4OZg4Mma2c+L
	 o9nwrXFCvMb1XOI+lKFITAuBAOQRO5TPO5YZmrRpS3pUnUySMmWHfkd0K7cZrbSBqKtou
	 pVshhKkiYLrbS+ZRRUwJsHkx2cL2zXyBGqu1QH6FwQ41cfgbf0w3muTdp4z9PlHl4SA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 19DB61F01562;
	Sun, 13 Dec 2026 08:34:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150851;
	bh=5+4j2/3oygfxVK7D2xlml5sPpY7TvmeuLW8cTgYxk0U=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=YJrozu+5AKf5SGMt2TqljQa6W/UGdSa4i4iSNDZ2lfHCCONanYUUIVfujNLIqutHS
	 h310ISXMs6TuKmN0FI8HOFhU1Gg0Bg5NwSoJZqynLEsyBZAXC1GuaYCJeMrmv7ANUF
	 kNsLQr2qD5RPNRVmqYEP6c2Le1MYMSI7fqimGcyZajHNi2MRtoX0V3O+hFrnMuo5M/
	 g3M3DGTy00v5NPGSsOu30OLCNzyGJFGTpGF/9oRXqzYonhLcO/W+ncwxZmputk5qAt
	 gp7W3mla0Gc0bdHlF0snkB6GkBkCLDo2Hi7/cnQS/cOdRkv0d2IdE2U4IHkz/rvkdq
	 QZYYPPcIT0Qtw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9AF1753317;
	Sun, 13 Dec 2026 08:34:10 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Subject: [PATCH 0/4] iommu/mediatek: Add MT6983
Date: Sun, 13 Dec 2026 14:04:08 +0530
Message-Id: <20261213-aries-iommu-v1-0-707362ad3b10@yahoo.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqAIBCF4avErBNSQayrRAvLsSawQiuC6O5pL
 T94778hYiCM0BQ3BDwp0rok8LKAYTLLiIxsMohKKC64ZCbPGa3eH0xpXUluXG1dDemxBXR0fbW
 2+x2PfsZhzwl4nhes6X0xbwAAAA==
X-Change-ID: 20261213-aries-iommu-688031af9df9
To: Yong Wu <yong.wu@mediatek.com>, Krzysztof Kozlowski <krzk@kernel.org>, 
 Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150849; l=1122;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=0m/QePkXUPLsPvrSBRUmrVI7XsNurFsuI3uUKvfGgh0=;
 b=YIV1u8DcaRRyrLwsgyF+CgnrYIboPGduupeFa18249BLKX8FxYSAlA6hcDzrTxANFfr364Md6
 SUX6ZbVzyabBVT4EmXC4N0y3CRr52NSa8v81IiNbSxA/t+2Vpw3V9Jh
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com

Add the SMI and the multimedia IOMMU of the MediaTek MT6983 (Dimensity
9000).

I used an LLM-based coding assistant to help write and split these
patches. I reviewed every change and tested them on the OnePlus Pad.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
Venkat Yadlapati (4):
      dt-bindings: memory: mediatek: smi: Add MT6983
      dt-bindings: iommu: mediatek: Add MT6983
      memory: mtk-smi: Add MT6983 support
      iommu/mediatek: Add MT6983 support

 .../devicetree/bindings/iommu/mediatek,iommu.yaml  |  24 +-
 .../memory-controllers/mediatek,smi-common.yaml    |  39 ++-
 .../memory-controllers/mediatek,smi-larb.yaml      |   1 +
 drivers/iommu/mtk_iommu.c                          | 295 +++++++++++++++++++--
 drivers/memory/mtk-smi.c                           |  30 +++
 .../memory/mediatek,mt6983-memory-port.h           |  12 +
 6 files changed, 378 insertions(+), 23 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261213-aries-iommu-688031af9df9

Best regards,
--  
Venkat Yadlapati <venkat.yadlapati@yahoo.com>


