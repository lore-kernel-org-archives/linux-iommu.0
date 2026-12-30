Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=78.46.175.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798596824;
	b=OfF4uI1XNMtGz6aD3RGzvr+840TUwasBxuEJdUTDEYYjMxse6K3yghgizqi9bSx7UCnv
	 YU5fu+bSsU45mVKi9IDwtEeanwLCuOqlcdFTzf/q5q8gIoJDFh9RqmYB7EJSbUDhk34kV
	 Iw8kCNebyiw7xzAZ5RO0r/sM0e0Ft0a97EJVteF2ftnbufcZlAh7tHxXPkODJwRsyjgoa
	 ADNlt2k9XHXFzvttd7djUFRAcOa0OIwZ+xtjyje99WJYyBssoyggFwxggjQyZUtq7XVz7
	 LuhUxK/eICj7LQIJ1R4xklj5tI558ABV8OrVAbzaeRdGHUm+iV4HadeZNVLCN47jsrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798596824;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=k0doL7937KMEc3WVIsXknTsJrMFQITESqLjQPYfdAc0=;
	b=RDHjMTgVJ0Dl41H9czkFxrD0HCJJigx6kzpKQ6Zhja5A5DCtW1aPOi+Qe9EZG4f03zia
	 MVk8IEKEo3Z2cezQlXDhk92F4pMEv6s+L/z1Vn/o4x9NcKp/uHSySKIogNZQ6L3rXiKgG
	 tuSw6XLUX0SmRpvMV+p/In4BdOOzUDyArzJMSvWJMIzkVCrea+lu3YJoxpHB+zVBXd4g0
	 SjHYB5ENKsEHkmdl4yOMNlOQ9JC71KLq8BAOVw9ZsIQANoH01rvt9IcYssrDxsFqvUupP
	 0XVTJyK/bUO56xb20lJXPU8iI2VGDboDOKjTjHMNAPcZs5I//RDAvhEOGhcZeq9gn2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lucidmail.xyz;
	spf=pass smtp.mailfrom=lucidmail.xyz;
	dkim=pass header.d=lucidmail.xyz header.i=@lucidmail.xyz header.a=rsa-sha256 header.s=dkim header.b=UmRbqwIO;
	arc=none smtp.remote-ip=78.46.175.68
Received: from mail.lucidmail.xyz (mail.lucidmail.xyz [78.46.175.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C7C5606A31F;
	Wed, 30 Dec 2026 02:13:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C7C5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=lucidmail.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lucidmail.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lucidmail.xyz header.i=@lucidmail.xyz header.a=rsa-sha256 header.s=dkim header.b=UmRbqwIO
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2E4361780A7;
	Wed, 30 Dec 2026 03:13:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lucidmail.xyz;
	s=dkim; t=1798596821; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=k0doL7937KMEc3WVIsXknTsJrMFQITESqLjQPYfdAc0=;
	b=UmRbqwIOLtE4/iy7PujVnEvV/qJPoY6zlWfQcZrDIdExXV9HjMXkaLNGgvOyBQKg7Gjf8W
	0V+q3lOIKmB5yuw/xQYXjUYGQooZ4fu7u/tgYnu+TvmGriI89MNkUT1r/8NdKBmJ+a09fy
	apz8HzEW9MVG0zp7ohaclI6NMmcNC4JXeRwe5mDHfp/AnOiqvmLpAk2vMG9WgNWwA+RCh5
	iUILoeD4NTQv9m+sRDo0cTeCrIyt7ex25Hs1KQCBSmd3I/sndvI5ttlZCp7k8E+yRvKask
	4hkiKkGqOtX4LhbWJRtTAOlTocfuXwNJso3ZVKr64ClMPNvLPeY8FfUKhqG1qg==
From: Leonard Widler <leow149@lucidmail.xyz>
To: Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>
Cc: sashiko-bot@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Robin Murphy <robin.murphy@arm.com>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	iommu@lists.linux.dev
Subject: Re: [PATCH 2/2] iommu/sun50i: Restore the registers after system suspend
Date: Wed, 30 Dec 2026 03:13:39 +0100
Message-ID: <20261230021339.2115231-1-leow149@lucidmail.xyz>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <sashiko-outbox-292248@kernel.org>
References: <20261230015403.2105669-1-leow149@lucidmail.xyz> <20261230015403.2105669-3-leow149@lucidmail.xyz> <sashiko-outbox-292248@kernel.org>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

On Wed, 30 Dec 2026, sashiko-bot@kernel.org wrote:
> - [Medium] iommu/sun50i: double disable after failed resume_early in PM
>   callbacks
> - [Medium] iommu/sun50i: sun50i_iommu_irq() races with clock gate in
>   suspend_late
> - [Medium] iommu/sun50i: TLB flush callbacks access clock-gated IOMMU
>   during suspend
> - [Medium] iommu/sun50i: suspend_late disables translation while cedrus
>   still runs DMA

These are all valid. They come from turning the IOMMU off in suspend,
which isn't needed here.

For v2, I plan to leave it on and only write the registers again in
resume_noirq, like ipmmu-vmsa does. I still have to test that.

Please don't apply this one. Patch 1 is independent of it.

Leonard
