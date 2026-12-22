Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904440;
	b=boSnQmiUiCpqnSCdzzHwaGRqAHq6HDgOie3uZZYu4lwHpkCLGRAEaiGNcwuP+NFll7xS
	 6UVREGGQhzHlUWT5UdYi0xn5U9+DvNpH5vVROrj9QrR/uEePdOrSc8LYh3Yzp4/K5Y8BK
	 WEDuF1fnraVKZtcTIySUOFW66LVxk5SLqsYj7jD8KSu4I03AK9nc7VfOMIVMCorRlAGf+
	 nzSr7cHojoNusrl2/+SxR2m2xT8HEqUUn0vPV/w5JcmK3+WOX7n6hVbadX/HATpAnfC8A
	 lEfjRXrci1ok+lC1vREKcLJLUlt052TPZ86tYyv4Wx1cLAgI13EPRBh5U7A09/TXQuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904440;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=4M/9GQTqA171usx+zegw+660YLTWv2yhIgX+wM2iR34=;
	b=hJP7WJcExQHLi1AMYdOS0eZGgjhD4KHX9N5voadbzbikrJmIWsVQMndZQXKChLcxiMwj
	 SvlqBsducHf6G2XJnnNbG72IxSKfqQGlgSfLx7ZQwB/hipcDe/vZwiHlyQfrUpH8d16YP
	 cjDIG6t26d0OSiUFBMRLE14JugWdIeVHDZnLHHsZDB+e7JuOTRCewBYsY1z9kwxEvmdgj
	 3eafoJTEvRmoBfx9Zfaw4dEhEMH/MqtF4QMpApD1JfYvQkXHAMJ8heDqP40n7drITsckQ
	 51L45myG/hHmrnLFV6R9W1/3PnPkffb7jhcn5XPNnVKthWRdsiQX5b6qc8VCL7BeKBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fUa9lL1m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8827F606A336;
	Tue, 22 Dec 2026 01:54:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fUa9lL1m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63F1D1F000DC;
	Tue, 22 Dec 2026 01:54:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797904440;
	bh=4M/9GQTqA171usx+zegw+660YLTWv2yhIgX+wM2iR34=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=fUa9lL1mYDTxB/9ULz6jzWsw53yRGT9r8P3YNoZuC+1PFDjzQhaGQuXBA05tYP/Uy
	 L1ndw1Epq2ysJQPQ8dA1pDDqDYoEMhnz3I5SheZI9NihazVis56ouV5uoP7mVt3vsA
	 ngFWPuW29qetJM7IorF1egYtyh8DN0INf6KQC0vqK82OERa5Zzaj6ACyHMG4IHP/up
	 s/UqE8xqQE0oUSGoABijvOtGOv3AzjglUPalkIYxq/l6yBUz5mJUFqHBzv42Umltbx
	 LF93Z1EFKfCtuh2z0nYIBDkLNp5JMUlLfC3wIV4/vnCcYY4nUxDiRSOAb5TmbeE13I
	 3notckD4GwUhw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 54AD23809A0D;
	Tue, 22 Dec 2026 01:54:00 +0000 (UTC)
Subject: Re: [GIT PULL] Please pull IOMMUFD subsystem changes
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261221232925.GA401290@nvidia.com>
References: <20261221232925.GA401290@nvidia.com>
X-PR-Tracked-List-Id: <kvm.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261221232925.GA401290@nvidia.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/jgg/iommufd.git tags/for-linus-iommufd
X-PR-Tracked-Commit-Id: d12d3eb3f966ae074e5bf9acc104650920ba6811
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 9fc5f7c9f134ac982b8c2257167e808c90afbc49
Message-Id: <179790443899.532978.10849156342797365363.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 01:53:58 +0000
To: Jason Gunthorpe <jgg@nvidia.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, iommu@lists.linux.dev, kvm@vger.kernel.org, linux-kernel@vger.kernel.org, Kevin Tian <kevin.tian@intel.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list

The pull request you sent on Mon, 21 Dec 2026 19:29:25 -0400:

> git://git.kernel.org/pub/scm/linux/kernel/git/jgg/iommufd.git tags/for-linus-iommufd

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/9fc5f7c9f134ac982b8c2257167e808c90afbc49

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
