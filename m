Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831261;
	b=bgPSt53PXP4dY/jXysBDuS7qmB5b4+q+2Lx1ITBsWpORJ1oH+ly4RhMArYEFFC9ldDJs
	 k7kkogzaqAiqT3ReryNKnv9aJLI0JvrmawewNADDJId2hq2UXhZoDlqYbEzauQvNS0h1t
	 N349ASM2Rp7e8OqhZDF3BokRX287N+iuBiuBFotYO6gkv8zlObv6AuN/NrYgGOvFVMM0V
	 2apaJrxzSF2kM7Jr2yzjLYUL1qPUtgQ5Ru7vfx0pQI24VWzsgNX8pvgy+OThhLUruV5TS
	 HUg7R67GW0D1UmfnJk5JyRMwU2NmQE9rGu5GAkehhtbJi93ZN9pEKa3atT/OMsDujrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831261;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+lCC2Xaw0LJT7fL/dRvkkhoR/SPtA6v2grQqUt7OWFM=;
	b=deIoLJ5YsgIVHBcRVbKt1+7UIXkvSV/OlHZB/f8r/JT61Ciu5qRoHUHEGeAUxLWYFBF2
	 4U/gxLFFZNybJjuJUUAdgJFC6X1RpnwYKqMv/4MTFG/i4efnmeTM+NFgl+TzlMaEpqh5x
	 PUXi4Dov7RSHFnSgnh4Pt+KGx+KdqPR/NRg08WJNnDOklDhKrL7brG4ejLJoH243nhuDq
	 FZMzVGetaF/CUgaFP3R7f8eW4Kfy+24OHmRW7m+Gp1R9euQISvEoczGV+iJP2g3+MiZNE
	 hTb95vqmtMJZg1zTlK9EFwtLahhIH5d76E998zzieNSVVdv2t/8jfVVZwFZe5pyBzFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sVdK402z;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63332606A31D
	for <iommu@lists.linux.dev>; Wed,  9 Dec 2026 15:47:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63332606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sVdK402z
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2ed3df47bc7so2999035ad.0
        for <iommu@lists.linux.dev>; Wed, 09 Dec 2026 07:47:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796831261; x=1797436061; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+lCC2Xaw0LJT7fL/dRvkkhoR/SPtA6v2grQqUt7OWFM=;
        b=sVdK402zII972FXZX+fev49SJVMNkrXSLqD206wrAHQTt/5uH+LRxxZ1ielYcxdirS
         LVj6qx6og0Q16ZqYJwNx54zxjeuZphI4QKUz1EGYQl2wxdt7/3hyFca2Q8fMe545nIwZ
         xNowM4bCjC8Z/JUb9yXxp7tBlCx5DidhKoa0oFYzKPeE0AmomThe6OXdfzOX0ZNnFyfn
         4Hpnbi2Br7E9LopdWri2GYV4yV2PMwhGs1LoPOpqALAhT9NfOFAIWviRD9Jbotm8CCuf
         nbc3qu6aXslniF2O/YZBy+UStrmkthauT7DG6tkcdPmuZ3SaHYVYEaWdwV1V9PwhMWDR
         k+Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796831261; x=1797436061;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+lCC2Xaw0LJT7fL/dRvkkhoR/SPtA6v2grQqUt7OWFM=;
        b=0edJidmkkcJfAFHrVvdAXMAvh0hgIOSeygAQy1hs5sfEWdSeqSqrzcWCo/en+DPFij
         NF1uYlaOWavKQYPRCudHm++/e2CKVbdrwrK5qhobKmmF2QXDmP/ElQ13i6KnzJI3PlMp
         WQTYi1a5o1FVd3mFJBGNsu3cjeLZYHtGLxxfgIf31vngT6QNLMpttgvUIPBVhI5MmFFD
         T7rSctXnAS4AuMuBj8zb63CXzdFOUZ44EByC0W1z489H+SU0M+UY2QWdlcYYk2cgqKru
         KOjAqXWRwav5PAVTfAXl3riy1497p6EuQ41Pt3sXwbXCMWkoxRDkfhMO9wV2G+vJsPfi
         OXNw==
X-Forwarded-Encrypted: i=1; AL+hErHskuqS0NCVkTKWFboWmhbLC0GL/fOAXPv+P/lq/8enbM2gfbpZ/HsXw4oem4loYgsrWrQJhg==@lists.linux.dev
X-Gm-Message-State: APuU4Z80noA6YpwyAP5OqdQgA7Yu7GtHu8K68VEe9AjwObsWli7yr06n
	6dPY3pKEjXwntZ8VC3YrxcTQBkiwZjxwjRUpUlcprwFvTneO3z/39Pyq
X-Gm-Gg: AZFdTZdFRe+4/B+U3MFcDaANjLUEVnXYL8Qe5WvdzrEdv48JXvYC7BzDy+D+a9JAk3a
	TJowJiseX09iwsTxCyhLmHVIWO3mHpH1zn79OrnUIXbwAHnmG7qkJRn2CASbNTix/HUDY+IIF5c
	b7SslO63kvFwXhcfQF9O47UoQjCHrlH+x4mVsV0vGgoXdCLS58YgxYZj88i7J29o4d8J1Rd1j2r
	JRTFGL9faSGt79S3NFHMb1+ggaLXksYHtyD9ZV+QBQVz7iFt6mBUWGlqiLYr9dV5zaaJSJYWXZZ
	oOH0QHciQzaPAFZC2X1tReJKRHtiDfT0pL+/fuw6LNxn0cis4Nh3jzSx29NuwQXDFZ4W1Komn1T
	XzqKC82V1MaMWCaWPnQnuCD6tBpo2I2+vRvJrgyBIsjqRgc6pD+MQXL7Hxcv2ZrA66R3Vb2fsKv
	tpfqFO7jgQ0r4P1X5oW39Z6U0/foYL8/GU7Uo8j72cu53PLAU8ffLeax42nox+vi1n25QQDXT+J
	8k+grcsGjK2Zi6soSIgZjm3ZpwHXELYDfisRarOwsLz2jdZooo27UNvD53upIZxhqwOXGYGs2/C
	mKmcXgyUh0OnBd6scQzA1jIjz+fI5T0RwwDI0K3R3MCUEenxkIDQYnHoQaQl6uFY2SR1Kyz7oTw
	ZOThc1UbH6De13iQN30Ufg/FoV77F0FkmyDKXlPlB8z+RoxFpLl0zCagj2Z5ohk2CSNH8Anv42+
	pkEfnxO3tqg5oskuc=
X-Received: by 2002:a05:6a20:4da6:b0:3fd:fb41:55b6 with SMTP id adf61e73a8af0-41cd0bab8a4mr2607958637.0.1796831260481;
        Wed, 09 Dec 2026 07:47:40 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([119.127.198.117])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17475a365sm1681872a12.28.2026.12.09.07.47.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:47:40 -0800 (PST)
From: Qihang <q.h.hack.winter@gmail.com>
To: Nicolin Chen <nicolinc@nvidia.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>,
	Kevin Tian <kevin.tian@intel.com>,
	Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Baolu Lu <baolu.lu@linux.intel.com>,
	iommu@lists.linux.dev
Subject: Re: [PATCH] iommufd: Validate hw_queue dependency against concurrent destroy
Date: Wed, 09 Dec 2026 23:47:34 +0800
Message-ID: <179683125462.72613.13841513217117458746@gmail.com>
In-Reply-To: <axhOFX2YDUjcNZdi@nvidia.com>
References: <179559231210.4471.14931493215349444982@gmail.com>
	<axhOFX2YDUjcNZdi@nvidia.com>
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

Right. Jason's applied commit 114ea395d96b already returns -ENOENT, but
the kerneldoc in include/linux/iommufd.h and the commit message still say
-EBUSY: the two -EBUSY mentions in the log and

- * published or has already been removed yields -EBUSY. Call
+ * published or has already been removed yields -ENOENT. Call

Jason, could you fold these while the commit is still in for-next?

Thanks for the review and the suggestion, Nicolin.
