Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904445;
	b=rf9+buh+QTaaK7AqREDkmB3V4EUtZuD4wuFLjtD/yDDkDIqu9ZvHpqazlOeD67aNFINn
	 YPftqzjxEZk1gxwBiGJ8RdK9ZCQDhYsqfSTENl/vv7Q55H3ywfRF2d5wn+dkFkjRfI3qG
	 9X1rSd1I7iK4E1zY2BBcEdrXJlKmIFSR/SUkozDXDYULFV1yfMyH5ojN3MthjfYjSlgOg
	 DSOup7myKh7ayPFcjoGpOre4golpaAcwdh8EK8WED/lnuVZpfZZ3n6KVevY6c1sKT1llQ
	 bGnsncH0pUSJeoMbZsCrPvmoDaoXpHnUsb1vMoInZYJVH4KoENMOn8tP4Vh4ji7sL4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904445;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=jJ4Ey37mnU2rU82l8qfHot3igB45J+T0AvXxhbw46II=;
	b=H4ZSkoiTkRxFs+qp9WW5Vjxjrqvw2PPAzfLjLn8A89LBzN61b+vdqjOaHt5MQThExmYa
	 o3DKbM2HMdEk6uJhQ9ANOJwBcNIAwxWDYzxYISZXE1pEcSBP/FgwTaNB4uhinOHgrxnV4
	 3VahR6mtm8GstUhSEvge0+V89nYXEj9wG144+IvxZzZpXi9KQqZLO8IUVKiGWYbK+olJ0
	 qJ2se6rrPICLpcDkFirTKX7f5Ut2HTX45vQcc+DAqCfYv8Ng9OhTNfRBCKE0vhf/z0C9n
	 Mvaq+o6GEN4NHX947Hq9MW6wvqowq+IceNbOVy2+Cs5fE1bVdQQsiCEXrF6kC3Jhv6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lVwEpCdg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63919606A68B;
	Tue, 22 Dec 2026 01:54:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lVwEpCdg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3ADDE1F00ACA;
	Tue, 22 Dec 2026 01:54:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797904445;
	bh=jJ4Ey37mnU2rU82l8qfHot3igB45J+T0AvXxhbw46II=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=lVwEpCdgtKhvNVxbSsvXn1igOaGPjcPzk99Vmt3/D264qtLpxOZleMjFZN60HJemQ
	 4KHlF1e2QnxKlaS0Roc9z0eZ7/f7wec9YHsjv5ejMD2vTEpjh6WUODuZKQFAFEu1+k
	 AcbHbwHREW1pXsmY3jMTUUhyv6BFcse5cBdalEViikCyMl2WxLFPl9A/+bw74kjw7H
	 jgcev5y2li7Fbp1J/sT8BwgZM/fDiKW8dTcMJGNI4jFXJeO9Xv7+memCtifKtS9Oky
	 i3Iz/LAY+4LN169XGl41mCir4VGd/gJON7dkbgtHCaVvUCooyXAN33poVQAgcOiQmT
	 URfLDVK8+diuA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32DE53809A0D;
	Tue, 22 Dec 2026 01:54:05 +0000 (UTC)
Subject: Re: [git pull] IOMMU Updates for Linux v7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <aydw5zONqgN8AvbA@8bytes.org>
References: <aydw5zONqgN8AvbA@8bytes.org>
X-PR-Tracked-List-Id: <iommu.lists.linux.dev>
X-PR-Tracked-Message-Id: <aydw5zONqgN8AvbA@8bytes.org>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/iommu/linux.git tags/iommu-updates-v7.5
X-PR-Tracked-Commit-Id: 3fa8ec2639bf27bab26120a2030f4bcd6073fd28
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: cc8191c138b4b85f278c35c57b02201d02684568
Message-Id: <179790444376.532978.10379930430363234946.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 01:54:03 +0000
To: Joerg Roedel <joro@8bytes.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Will Deacon <will@kernel.org>, linux-kernel@vger.kernel.org, iommu@lists.linux.dev
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list

The pull request you sent on Sun, 20 Dec 2026 07:09:13 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/iommu/linux.git tags/iommu-updates-v7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/cc8191c138b4b85f278c35c57b02201d02684568

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
