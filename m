Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261463;
	b=FcUe/8fAnPX8EoI4/vpVqzlpX2NBqfdhLX3810mUCDIt9OglhorfU8Z36zQQgxlGrPt3
	 L4ZGbofsqovbVnPp4RmEY+HjNaJhZGNBnOysGnMbRb6cbwJRTqaXw0E/i7qS0c/PzYqw+
	 9QN+BKNVkxD9RPn8tFt4t9tNfvJVzOx0HcI51TtjK8J9qvXMZKSyKXJoW9eMgjVlTi7c2
	 AWDdBgYeSja3C+1C1BtyISrCVgvP/OIFbDOwAE48H10/tX/yJ3AoNPo6OOx6Xd/rar5L/
	 1aP8z2xmJoBaHQV3kTUpz2QjGti2bi6zVo1jnpnjgMKXR9SAfagNsxd4G+utVwdlpcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261463;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=o8PicQq/AE/17jvaju5c/q0wwJ0o96aZjQAjJGUG83w=;
	b=BZqMmb0wBIqmQydViYFeXXdONzR7YTkF89L63wQUCMmUYCE+heuLOOy17CnOdsNBxGIv
	 C4AybeP7FV6f9g24Z3ODYXiJzPIu5E5hgxnqJp6f6IjFElme+gF76BFSbsLxSTT1q6p2/
	 twEM28MSQuw4a4WIjUu9riMHzKF47Vp5R44C/B/LA6gTj2I4dwtGUHjdKMtnwICd0fGKH
	 jkOeIyIYJ4/msIcV7HwnYnBYaP41DSOezUlPgaBmSeQUfKiX5hGeLo3EnnTplp59320UY
	 TiawGvztndcgKtglkvRP9E5hcIDmBFn9o3B9wagFJWUCJwSNxh/0nFLCnifN29txO3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K8H6HP+F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73431606A329;
	Mon, 14 Dec 2026 15:17:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K8H6HP+F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32FD41F00936;
	Mon, 14 Dec 2026 15:17:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261463;
	bh=o8PicQq/AE/17jvaju5c/q0wwJ0o96aZjQAjJGUG83w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=K8H6HP+FniolhFoKWyv0NgBz6haREr55pfdzEDCgigKZn5FW5k4FTstzk79MYmSGR
	 vxBHtCYOeJKwxJb6+1OXsmly8XtLDK7QUvZ6M2F6LuhIW2RMx2E2A2rjXoz6vHKtB1
	 IG6QWljVcoUo3KB6cVr3XA0MizRjrpRIX9dcyhuta4wnIq04AmEVajQSOptB2xPQhw
	 PMkIGubDIre0Fmq5fdtG8GJ0pU4bzx+Xnb1BzLN8S4eFvSJTkPSvnLnbNY+zPHIVOV
	 T0uoI78mIbyfjYfJvqLf6Yx1uRVq1B4s/PsT9GtfIzThdQ5cPWyeB6qlIJpyt/r6p3
	 3Y/CWsyQBnhgg==
From: Will Deacon <will@kernel.org>
To: iommu@lists.linux.dev,
	Daniel Mentz <danielmentz@google.com>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	robin.murphy@arm.com,
	joro@8bytes.org,
	nicolinc@nvidia.com,
	smostafa@google.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	dawei.li@linux.dev,
	jgg@ziepe.ca,
	praan@google.com
Subject: Re: [PATCH v2] iommu/arm-smmu-v3: Align memory attributes for SMMU-originated accesses
Date: Mon, 14 Dec 2026 15:16:53 +0000
Message-ID: <179724940739.319347.9265247812413394495.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261004195027.227748-1-danielmentz@google.com>
References: <20261004195027.227748-1-danielmentz@google.com>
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
Content-Transfer-Encoding: 8bit

On Sun, 04 Oct 2026 19:50:27 +0000, Daniel Mentz wrote:
> The SMMU specification defines several types of SMMU-originated memory
> accesses, including Stage 1 and Stage 2 translation table walks, stream
> table accesses (L1STD and STE fetches), CD table accesses (L1CD and CD
> fetches), and queue accesses (CMDQ fetch, EVENTQ write, PRIQ write).
> 
> While the memory attributes used for Stage 1 and Stage 2 translation
> table walks are configured in io-pgtable-arm based on whether the SMMU
> is coherent (ARM_SMMU_FEAT_COHERENCY), the attributes for stream tables,
> CD tables, and queues are currently hardcoded to Inner Shareable,
> Write-Back.
> 
> [...]

Applied to iommu (arm/smmu/updates), thanks!

[1/1] iommu/arm-smmu-v3: Align memory attributes for SMMU-originated accesses
      https://git.kernel.org/iommu/c/753e6b43e69f

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
