Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796519872;
	b=FUvG3ZrI2GX9X0hOPlRNFMHtKYVpJ67wlUmFIYsQpl+WaJVmrydl9x3HTI1TGTPvmjNl
	 paANTJX4YOujl7BA/eNRBeiHawKe5SEM0f3cOdNakSSApLqnKvDigs0WVuwNRvOeiwSRd
	 WqDEcUJs3T7j4OtkRw9tGQDY7FEKhkwKk0e9yMmcxoy0/hB9ZBxK0TwfUUjFWi8AVUq1S
	 +Gw2DtDu9NVlGZkWF2X6Kp13lPKitHRO0KoYDpkszdAFJhrMOyj75it5A/uwo+SMJjBBd
	 s3nCl8oIC9UMgs350vRAUmpz5cEu+Dj20mfJRZN7+JFJGl2ixUIbYovVCiDtVXIr+XQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796519872;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=7N38hqPIxM3L8xrLJoN59WTt7yOY5AfeTrFf9ozVDwY=;
	b=MEG5v+N2sakJHdqdRur+VisMS0yIZMejGCWkluycdlVVGyum/8zSxOTvDNbQW/r3kVr2
	 o+R6oDulk+7ClIvxDqmweYpFUHBfWxuHZN2cKG0YjUUC8QTfe1/Nz8Aj11q2EhVDjNsNV
	 ZcJcqER4xczHEZEtyyYKtrguEr/kHnwrKwLWqw8EQUw1vvvpUvNDMjDrxLnhza5p7sKYv
	 mTSeXbPT0zdAffpps+xkhvf+CxWHx50RBsVBrorpjs7MT1NT1xKRg6reaW4f4nbfMFsRI
	 WClFG8QxQu2Fg2Gb8PpI59Iq4hR4FP1rtbFdF0kvijAyaLkKXITWBk2egBdfQltu0UA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mag2DqvG;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6A85606A321;
	Sun,  6 Dec 2026 01:17:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mag2DqvG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796519872;
	b=b/Arj7Y8T/eJgQMATHC7bM2lvCQlYPND4b/0b78sdDLsvdpP13Sf8fUjnBvtSLdBeOrM
	 //ijSf8K/X6FWfklNwFi+7oT6loTfx70xFjaR25tkrmymy8PaPiB+S8Z+T74ymO4Hqfbp
	 9WM7iVFcDjorY4HUkmd33p8TNEdq52sD1VvgmEZW1S80ADdiVNPEX1ALkayDSTkLZKcV8
	 7uDuHEeEqj62JPUoWdrfxp1JPN0lfUh2JQzGvjd4VmXox6TXMAF4GBsmo8rD5DVgaPkTH
	 imoQmY2MjAjQJhV95hMRIHW4L24nmOkCADYqRc3hqMPx2U/+0evJHwanPJKoZlZOR6Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796519872;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=7N38hqPIxM3L8xrLJoN59WTt7yOY5AfeTrFf9ozVDwY=;
	b=fdfUWrDQOMl2mIh+83QaZ0Tmr4lRgGz2u+kXy7NbZJ4jQTx4+KVh+0TeHJ0z4+L9gg1W
	 tm4CVSWAyp3nDtTPbe8h1UPKmRDY+XMl/UCS6+8hzH3MGGrnKq9lzAaGaObSfmakCM7zK
	 zKOBzaAanWX9OptwtdlLjv6PaPoHOgJqGMLyv+ksYPA+UY/O33miDAvo/JsHH9vDPcTrq
	 3+EeXONsYoc8Ic6GSwZAS4QvSHCHIomCE7iHT6SQfVfNnZYbj3rjSWSK+Z0u5vbRRJ8hW
	 CTBdzx5iK4QDBtIgaSAP3k5A6YVT3fpMT2zI/2H8dwv5xADnW254b2UUCYYRu+lVvjA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CB6A81F0092B;
	Sun,  6 Dec 2026 01:17:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796519872;
	bh=7N38hqPIxM3L8xrLJoN59WTt7yOY5AfeTrFf9ozVDwY=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Mag2DqvGFLQhxpOukHO162BibrxKHkIYOw2a3pSbcZi+vJIzddYJps9C31WAYSabR
	 M58briHvyGQ/W9zJ6b6QG0TATb9ZzytZaeHTK8/DNUP/xjHdWxUvhVoM81/L3qZbCM
	 cDpwKXrHxPufHJ+inAFY03zBds7/xQ0tjwZSWrobUsrk1rIWKExr5fcAZW+8dlvVa7
	 0n4AjDjzbFBapLsb17+j2hO3cw6wG3LFBAVMCQdru15tzzIDZ5mFJmeEYiwIVzxA+I
	 do9bi7zRZhOhlX19OKc+wWl45SyjbFqj5lPaY0hEO6m/Qi8eHjuxz2QoT8gJYPJO+D
	 hNxV74DDei+bA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5D8F55053D;
	Sun,  6 Dec 2026 01:17:51 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Subject: [PATCH v3 0/4] iommu/rockchip: page fault and reset handling fixes
Date: Sun, 06 Dec 2026 01:17:50 +0000
Message-Id: <20261206-iommu-rockchip-faults-v3-0-c74f38a3b6eb@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNwQ6CMBAFf4X0bE23RTGe/A/jAdpFVoGSFhoN4
 d9t8aAX43GS92Zm5tERenbMZuYwkCfbR1CbjOmm7K/IyURmUsg9AAhOtusm7qy+64YGXpdTO3o
 uNGAOWik0BYvfwWFNj9V7vrzZT9UN9ZhkadGQH617ruEAafevEYALXoEx5a7ITVUdTteupHarb
 cdSI8iPRQr1yyKjJRcIgAqUxPrbsizLC0pF+doSAQAA
X-Change-ID: 20261110-iommu-rockchip-faults-0c1e41c33ed7
To: "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, Heiko Stuebner <heiko@sntech.de>, 
 Jeffy Chen <jeffy.chen@rock-chips.com>, Tomasz Figa <tfiga@chromium.org>
Cc: Simon Xue <xxm@rock-chips.com>, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796519870; l=2446;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=1pK+g1ixdHpkdd014++UAbHgQElKJq8XkiZSuwuRmWw=;
 b=h+BQmeDAnmEylvwW7dCSG4pieMt6NjNsrg95KzhLLzfK94BPnUFaEj85bQV+BN+YLYfWo95HC
 qDj48xUrRKZDiO1/xLSh/LSj5Xq9FpGK2wV/GexjAPPN/Q8wZxGAFjW
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com

Fixes for the Rockchip IOMMU, found on an Orange Pi 5 (RK3588S) with
codec jobs that fault (Hantro VEPU121 JPEG encoder, rkvdec VDPU381).

Patch 1 fails probe when an MMU bank cannot be mapped.
Patch 2 rate-limits the page fault reports, not BUS_ERROR.
Patch 3 fixes the swapped poll period and timeout of FORCE_RESET.
Patch 4 makes the stall and paging helpers work per bank.

The faulting encoder job itself is recovered by the Hantro series
"media: verisilicon: Recover the Rockchip VPUs from faults and
timeouts":
https://lore.kernel.org/r/20261113-hantro-robust-v3-0-82383c722ad2@gmail.com

Tested on the Orange Pi 5. In a page fault storm from bad JPEG encode
jobs the page fault reports are rate-limited (10 runs). With a
devicetree in which one of three banks cannot be mapped, probe fails.

Developed with Claude (Anthropic), which wrote the code and the commit
messages; I reviewed every change.

Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
Changes in v3:
- New patch 1: fail probe if an MMU bank cannot be mapped.
- Patch 2: don't rate-limit BUS_ERROR (Joerg Roedel).
- Patch 4: rewrite the commit message, problem first (Joerg Roedel).
- Link to v2: https://patch.msgid.link/20261203-iommu-rockchip-faults-v2-0-40e11e3132ef@gmail.com

Changes in v2:
- Drop v1 patch 1 (log_iova() on a reset IOMMU): superseded by
  b62f4603b0d5 ("iommu/rockchip: do not walk the page tables of a
  disabled MMU").
- Drop v1 patch 5 (hold the master in a fault storm): it masked the
  fault interrupt, and Sashiko found races in it; the cause is fixed in
  the Hantro series above.
- Rebase on iommu next.
- Add a Fixes tag to the bank patch (Sashiko).
- Shorter commit messages and comments.
- Link to v1: https://patch.msgid.link/20261110-iommu-rockchip-faults-v1-0-b1dda574dbb8@gmail.com

---
Arun Iyengar (4):
      iommu/rockchip: Fail probe if an MMU bank cannot be mapped
      iommu/rockchip: Rate-limit the page fault reports
      iommu/rockchip: Fix the poll period and timeout of FORCE_RESET
      iommu/rockchip: Don't skip a bank whose state differs from the others

 drivers/iommu/rockchip-iommu.c | 79 ++++++++++++++++++++++++++++++------------
 1 file changed, 56 insertions(+), 23 deletions(-)
---
base-commit: 052bac98639386c83fc5d6d74a645fd993855fbc
change-id: 20261110-iommu-rockchip-faults-0c1e41c33ed7

Best regards,
--  
Arun Iyengar <aiyengar1990@gmail.com>


