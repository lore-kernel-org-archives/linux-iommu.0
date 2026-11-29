Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.55.182.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795949334;
	b=C8O+07wiT5L9zZ6fYFnkADnOGXnQNrsfBuzxlRKD/3clC3+JLL2dR7TWpIEFdo83Bd3K
	 LhWDRRypURgqnv0zBfAtvwZ0pXnr97HF23diMbF0DYNxrrEQToiyiJ4m4SCpBAv9lcCLT
	 UOFb4+eNfCwn4tuTae7j7mK1e8IH598hP9jCDZybUjTlPWKjdr15GldGdrSOOrYRg8nVx
	 8nTc3TsiexR4DgzsahQ7R5ucT1aK5Pk+0Q67gd28DYxArDdC3za1WeNdRmdR3oY7UZ4qW
	 1Jm+TLBEVEZ1HXj2qKyXlO2EY/WTORSolnnLPQfDoIXtNWX93lYG2jKCvUqLNUJ1AkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795949334;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:Cc:Subject:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:In-Reply-To:References:Message-Id;
	bh=G6JHF/xRCZV5Wr9pYQCuNzMTAJnlLelH5RVkMZdD4vQ=;
	b=q/7H5d9om/S5jAn1cjwzZBWgs/BwwiDogfwca+x8a/HMD9remKATVEIXIjeQ1zVovVv9
	 6+J5n7XeQC/mLIsK5veIBCGTP7lWq+Ofg2QnYvGlmUy/f2vsug5P+OjYmDjnMt+622Pqq
	 J+sC8rg343zoP3m70KATxvxtAG4h8eGV1CEPVC3CvQlOMwBXDCoCYrOQrABT0qh8djkIt
	 sL6giOjoRlmWQq7RpJ4l8gtI5mVTMZZsVk2YB7m81LnT0IDsSFdwuQ9hHr2wPsJ0h9Ms+
	 azk4Ul7aOASdDHj7Tf4c+FwgkZlZU85MGKkTEipa+Tv0+y4mr+41ZjvIMiTPAYQG1gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=docomonet.jp;
	spf=pass smtp.mailfrom=docomonet.jp;
	dkim=pass header.d=docomonet.jp header.i=@docomonet.jp header.a=rsa-sha256 header.s=20240125 header.b=Cn4asTMz;
	arc=none smtp.remote-ip=180.55.182.99
Received: from ocn-ckd-mts-122c34.ocn.ad.jp (ocn-ckd-mts-122c34.ocn.ad.jp [180.55.182.99])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 243A3606A31C
	for <iommu@lists.linux.dev>; Sun, 29 Nov 2026 10:48:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 243A3606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=docomonet.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=docomonet.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=docomonet.jp header.i=@docomonet.jp header.a=rsa-sha256 header.s=20240125 header.b=Cn4asTMz
Received: from ocn-spm-mts-105c1.ocn.ad.jp (ocn-spm-mts-105c1.ocn.ad.jp [153.128.190.234])
	by ocn-ckd-mts-122c34.ocn.ad.jp (Postfix) with ESMTP id CC81B2C000BD1;
	Sun, 29 Nov 2026 19:48:44 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=docomonet.jp;
	s=20240125; t=1795949324;
	bh=y9IG+SXkTb272tXemjcW58MlQe8rFyEXWwm4XBDOOis=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Cn4asTMzdoN4l0GNVHPrWzpLxDrnjC8WUQiDUsJ7VkSuHz7/rWXKGifdkTuks1ULj
	 OfY93HUwzSNTwWz9mLk4wtNbdII9RtAYtX/98L+eX+JBNQxN060qVqIiDCoywc/bT5
	 j4yT9iSFjDphDeoOPPS6r8LtWMiCQq9GzK9ty7b4=
Received: from ocn-vc-mts-109c1.ocn.ad.jp ([153.149.236.232])
 by ocn-spm-mts-105c1 with ngmta
 id 9990b1cd-18ec7e653ff9ec30; Sun, 29 Nov 2026 19:48:44 +0900
Received: from ocn-sdpx-mts-111c1.ocn.ad.jp ([153.128.117.205])
 by ocn-vc-mts-109c1 with ngmta
 id 8a552321-18ec7e65015136b4; Sun, 29 Nov 2026 19:48:43 +0900
Received: from docomonet.jp (p3688129-ipoe.ipoe.ocn.ne.jp [153.238.101.128])
	by ocn-sdpx-mts-111c1.ocn.ad.jp (Postfix) with ESMTPA;
	Sun, 29 Nov 2026 19:48:43 +0900 (JST)
From: "Shigeaki Asai" <y-asai.0816@docomonet.jp>
To: Young-Jun Hong <nirvanah@nirvanahyj.com>
Cc: Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>,
 "Joerg Roedel (AMD)" <joro@8bytes.org>,
 iommu@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH 1/4] iommu/io-pgtable-arm: use inner shareable for Mali LPAE on a non-coherent GPU
Date: Sun, 29 Nov 2026 19:48:43 +0900
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-Mailer: HidemaruMail 7.47 (WinNT,A00)
In-Reply-To: <20261106054210.2893230-2-nirvanah@nirvanahyj.com>
References: <20261106054210.2893230-1-nirvanah@nirvanahyj.com> <20261106054210.2893230-2-nirvanah@nirvanahyj.com>
Message-Id: <6DD7FEF33C53392F3006A@docomonet.jp>


On 11/6/26 14:41, Young-Jun Hong wrote:
> io-pgtable marks every ARM_MALI_LPAE PTE outer shareable (SH = 2).

Tested on an ODROID-XU4 (Exynos 5422, Mali-T628 r0p1),
kernel 7.3.4, LibreELEC with Kodi.

With this patch, the board ran for about 4 hours without freezes or
errors. H.264 1080p60 (over 10 minutes) played three times and HEVC
1080p30 (over 8 minutes) once, without any panfrost errors.

Without this patch, the Kodi GUI never appeared after the splash
screen, and the following messages were logged repeatedly:
[   25.284080] panfrost 11800000.gpu: AS_ACTIVE bit stuck
[   25.295125] panfrost 11800000.gpu: gpu soft reset timed out, attempting hard reset
...

Tested-by: Shigeaki Asai <y-asai.0816@docomonet.jp>

(I used Claude (AI) to help read the logs and to check my English.)


