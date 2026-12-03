Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796265483;
	b=1C4Hm3KBxHqPghJQKtllm0rUKC6Bwg12G32w113nBpp2JupZhIxyc7KCbafJVovfo68p
	 PRi1uHX6ln5RZJ281RgBg/4dJeEHTRlDZdldtfWyysS07OeHKLDrytOJWitwVQn3TCPz0
	 +Bcpj58MKogydbsz6iz8sR3iHY0UslYhwBYUqVUD+C+dbpyZJd3ox80FF4VTR7yGoueT9
	 F/ygjc6Lr8qdF1mDc4vjVZYGZrDo6XmepNxfUmiw5yIjdt76szIGxDygxrkfymCI6rYbX
	 0Q5sCsoEzDtf7hbHA547J5Ipk52zrte4t8RDisS75KticBN4ObG8AFxqJEqBQXYhzkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265483;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=cFqqSwOWskUZsbu0uWI2YF/cfh0W1OAY6+s9PWNFthw=;
	b=cN04o+Pn59QDJ5i4ZeRqYn0BjKj7v9I5ndJLifGvifU9zNLiwgPVMPdUEd917/MSbrLU
	 ND0TMQKFbb+UNqLOVKExXmmGAIPQcdVEyKNfZ4LpwPjHt/WUM75hVDywTaJhCYARxHT0/
	 5YG9x/GtHiRREVRmJdUfmNMFmHlf0VGpOEijiNhzAX3kSYblwkGqO5MDZKcdg4GEHmx5v
	 a7XnZ1dUSigRUp5cifcBpxqot5N7bo1GtbS0FmiKrj45EofZYDSYPcIX+BxwiKPg90ZdC
	 6Hil+ABnsjaxgzHBS+C4SCT6bO/quooaQvPzkJoWQYJ2DQZHVQfHTZhXOTXDNwEEN1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KK6WprtL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F102A606A322;
	Thu,  3 Dec 2026 02:38:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KK6WprtL
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796265482;
	b=RVbdEJ2fYgspBO4Zk/1oA1HCkTYGi+7ILIlrfuR8J5GD8+DTWYKwj65heTyeoy6Sq4Zb
	 M6wkQV9yUI7yJ6YE9Z8cbLCWLZqz6/MnZtJHDadUDmRZV46sykV4U2haGH+Wm+SdaW1QP
	 M/qbHVuaA3HW0Wc4k9hlcH/CkV7sD6p4PwrHsZuhwtG1VPIgh7V1jaFt+oB0gS0EFFac3
	 nEblxlQiCenwCA+uEmOno9Qqh0nozcs/NP4x6DDOV/lpYx0ebTP/ic2GufuICn5uA6Sq2
	 1VkIrYlwoLdnhXblfjjRYAl5no9FyDcbDuvc1Reqy6Y1cyYZWuW4eIJruJWc1msV12Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796265482;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=cFqqSwOWskUZsbu0uWI2YF/cfh0W1OAY6+s9PWNFthw=;
	b=OKMOJkBx4aIKZae/gukQlSZXLWL7eUkhTkMs4aCMmUq2iMv48lq1H4VqpX+6g2KmfIqA
	 7u6dXSQFLpncf+GI9WOgae6iNLmC39tUR1YHTZ0ZFxSogGL3qtPkJC8h0sT0dSPxiK9rt
	 3wHq/p+hH7KJ5y5TNZ0N7P7Vy+oOMmY1/wK75RWUPcGg3QxNEznYJKYoLWBssjh4EaK3o
	 NUB3hoipL7a4UEfP+4BPLhw2Aqbf+uQB+Xh2HJPZ5WODCbGpUqK0wwgQr4LxIYcb4mlLm
	 bXLkxgUN1wtboKYkauCHdtnyXW3idbDy/er8okkNMBszPIcfZnE9MuBS7OdXaT+U3Ow==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DA17C1F000C1;
	Thu,  3 Dec 2026 02:38:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796265482;
	bh=cFqqSwOWskUZsbu0uWI2YF/cfh0W1OAY6+s9PWNFthw=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=KK6WprtLQVkc/JDcclB1XHhACdP4iW8e0mC/Wm4qYJU8DFIGT/4MvsS3A60qhEzO7
	 mhjUeQmAojO3OlHCracJs7Bg6qbyU9q9Cuvucv3VYzkiTGBoNcjluhNIlyBaIq/iPj
	 0EwpN5gb7PmvxHWkDVg44J5JVov5Y7ZAlGHxFOxqHqkOL19PFSgXLKVDn0+tBxslwq
	 6VSUN+dEEzE0DmKZZYUbKrRYpRvoZkeH0gAoRAlwDE2Z+7ja3JxgzOovKyqYsZmYDq
	 MEFiyueYd3kbvtsOMLuyNc8i58OYARETVY8pqeGHE3VdFC9XAlLUvjXppRAkDizu4y
	 dfYU7DWONBElw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 356814F774;
	Thu,  3 Dec 2026 02:38:01 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Subject: [PATCH v2 0/3] iommu/rockchip: page fault and reset handling fixes
Date: Thu, 03 Dec 2026 02:38:00 +0000
Message-Id: <20261203-iommu-rockchip-faults-v2-0-40e11e3132ef@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNTQ6CMBBGr0K6dkwHUIwr7mFY9GeAUUpJC0RDu
 LuAB3D5kve9bxGRAlMU92QRgWaO7PsN0lMiTKv6hoDtxiKV6RURJbB3boLgzcu0PECtpm6MIA1
 SjibLyBZi2w6Ban4f3Uf14zjpJ5lxj+1Gy3H04XMcz7h7/z5mBAkarVWXIrda38rGKe7OxjtRr
 ev6BX9jIxrMAAAA
X-Change-ID: 20261110-iommu-rockchip-faults-0c1e41c33ed7
To: "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, Heiko Stuebner <heiko@sntech.de>, 
 Jeffy Chen <jeffy.chen@rock-chips.com>, Tomasz Figa <tfiga@chromium.org>
Cc: Simon Xue <xxm@rock-chips.com>, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796265480; l=1861;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=VlM6nvv6bE2mo4PRTBD4H58lsnLLEF2vi5gjYqMeDvo=;
 b=otyUFKSZRoaeqoXz3wuHgKza0iY8Y2JEj7Xyby/YCgF0SmOZK1+jXET+/M4mbUXjrSJBpakGI
 f9Syo+gmUetBDxbczUVjLzp1AZ3aV7O/wyPqr50vLdbSG82i2TBy/ek
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com

Fixes for the Rockchip IOMMU, found on an Orange Pi 5 (RK3588S) with
codec jobs that fault (Hantro VEPU121 JPEG encoder, rkvdec VDPU381):
the fault reports are rate-limited, FORCE_RESET had its poll period and
timeout swapped, and the stall/paging helpers skipped a bank whose
state differed from the other bank's.

The faulting encoder job itself is recovered by the Hantro series
"media: verisilicon: Recover the Rockchip VPUs from faults and
timeouts":
https://lore.kernel.org/r/20261113-hantro-robust-v3-0-82383c722ad2@gmail.com

Tested on the same board with bad JPEG encode jobs.

Developed with Claude (Anthropic), which wrote the code and the commit
messages. I reviewed every change.

Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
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
Arun Iyengar (3):
      iommu/rockchip: Rate-limit the page fault reports
      iommu/rockchip: Fix the poll period and timeout of FORCE_RESET
      iommu/rockchip: Don't skip a bank whose state differs from the others

 drivers/iommu/rockchip-iommu.c | 82 ++++++++++++++++++++++++++++++------------
 1 file changed, 59 insertions(+), 23 deletions(-)
---
base-commit: 052bac98639386c83fc5d6d74a645fd993855fbc
change-id: 20261110-iommu-rockchip-faults-0c1e41c33ed7

Best regards,
--  
Arun Iyengar <aiyengar1990@gmail.com>


