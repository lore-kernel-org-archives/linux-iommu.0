Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797897187;
	b=mixIqNJCdwIIAi+BmJWr+GoxPlwdo7g/lOsYiR9n9Amqq1XNxMHzD/11bfqXFO035JmZ
	 gRPElx2T3SZR0IO/hz9L6mDg+E8y57bQdEH0nR9KxRAm0wYsWx4MtEovFZSuST/c6RrfR
	 rIMHhtIJugUy3t92xI2RePy42ZWCilIOtf11fiO6zSRQGn8b0ce7kKAXLBKL5exM/UxU3
	 7OPLFUfFDtKsEVnwuA/wsTjS57EKd3nndHxQUMdt1TTn1RQicjEvz5P1Qw/zuk4TzPope
	 sy9ouyPfrIMbm9KIhUjsDWPMMKLikh3J5o7b+uBzDtYw7TsLX7a6hU+VGUwdKyadXug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897187;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=oEelS1DhrCbZJfnHDvNgu0mT/giKUykjYjST6T2d6xM=;
	b=XfEDHumWGFGfrJUeCyOBiEWXqVZGG62jgvw92FXzm3UhMXBLkN0XPxle7U97o2SqfrRv
	 ZchQhNhP8Y0XMscPDoHazbKyGPtb7nXGhiGBym2UwKO0rIj3o5WLbisxAnB0mM61km3NV
	 qdmfj8X5SMmhd7hV4RDBWUxccZAhSZHkDnXgtgRRxX1B3tBY/8iVEv812+kEqUvFR/vkN
	 nyxmrKEo7O2uc8I2qNcMPUnnRJzyNSQ5OekA0PxXvJCpkYj+iKJE82S/HM1V0Qpy+6jpS
	 6PVLSavog8OeMkeykPqJDQNUQh0AvM32b1eM7pTyokFDTxz+E71RV9FCOO3DOTaau3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OKmTs1Sp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCE88606A31A;
	Mon, 21 Dec 2026 23:53:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OKmTs1Sp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B668E1F000D9;
	Mon, 21 Dec 2026 23:53:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797897187;
	bh=oEelS1DhrCbZJfnHDvNgu0mT/giKUykjYjST6T2d6xM=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=OKmTs1Spqd2BuSR+Rtj035CNdHlPVKGaVlB5cIxAMdXj/nSurQ3qpH2FMz6X7AwYD
	 AxK+g92Vm/prxbjnTDJTuvjdP+cvyBmUIzZFqjFVzZPB4IR/vPJ5FXeMHmFP7KugqZ
	 emdt7QU20NIJwy43k8kmTKAGTHslzgPCKbgNW/tr95KwwLENORODouSNjTa9vUck0g
	 PR1Z09pLuhT5bAyoxeXKg3V2x/WNzXDRPisam7sLWEt3bYAJzsFZC1mG99wOiwk10y
	 erncKMfaznq1c2Z42xDHZEXpnLuwKBj1Xp/WIEyi5JOB09GZ9444H3s/5zyU6iC+w5
	 PKFxczzPAmIMg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACAD03808236;
	Mon, 21 Dec 2026 23:53:07 +0000 (UTC)
Subject: Re: [GIT PULL] dma-mapping updates for Linux 7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261218105419.3571860-1-m.szyprowski@samsung.com>
References: <CGME20261218111027eucas1p1e7ff72137476493598cca0cd90b3a0eb@eucas1p1.samsung.com> <20261218105419.3571860-1-m.szyprowski@samsung.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261218105419.3571860-1-m.szyprowski@samsung.com>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/mszyprowski/linux.git tags/dma-mapping-7.5-2026-12-18
X-PR-Tracked-Commit-Id: e264120ed55a981479dd004fed19cc5e95a0a1f5
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: b75839f64c538fa41354c8d76f4b0a3c18fc2a3c
Message-Id: <179789718628.470419.1918599209380496028.pr-tracker-bot@kernel.org>
Date: Mon, 21 Dec 2026 23:53:06 +0000
To: Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-kernel@vger.kernel.org, iommu@lists.linux.dev, Marek Szyprowski <m.szyprowski@samsung.com>, Robin Murphy <robin.murphy@arm.com>, Jakub Kicinski <kuba@kernel.org>, Magnus Lindholm <linmag7@gmail.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list

The pull request you sent on Fri, 18 Dec 2026 11:54:17 +0100:

> https://git.kernel.org/pub/scm/linux/kernel/git/mszyprowski/linux.git tags/dma-mapping-7.5-2026-12-18

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/b75839f64c538fa41354c8d76f4b0a3c18fc2a3c

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
