Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930800;
	b=Jx9EVmBCcB+nt4/uCVWpJ2psg+ySWe9kwfZ6Up7q70ot24hBSDMihX06hSivOEOI3H6X
	 lHCt3Y3YN08uyBzyy7z21LcCHAIuA4zBCygQNal4T/9cF8rlPOrYcUNXterj8W9BzNYfL
	 uXq48GqIp0XNnyWCsesR7yghGP2VwndooRhFI2mGdbkqA5Z0FnVV4uXTE71thf5b+IfkC
	 JIzfGBfFdBO7XQTKyJaViev9JspcRq/j61IOFdl2eydoL2i5qGKX5BzbTDHzB05T4wCK4
	 Yx5Z7vBQppArop7+9FlGKXQnZ+tuvyey2eS5peWnrOJzVMHamJWoaKjbbdJW2b6rBAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ZzBvliGyD66lInSAse+UwZj3InhvBjdSZAMa1lE3YXo=;
	b=ki9OZhE+HRPiD5BITkxABJ95UkpUlQ1Pj/DWXlxHO2ILf11SyEBMmcKOznl1CDbgyzXi
	 gHP5brGpfxMHYsDqoY6Co6R+sFGx+qkIhMVWKG3xQivIXicO5yt3O2Es6pngL7FZYqeEh
	 kzHSy5jYV5MqfQh4abKyjb66BM4CYM7Sd8XAZU8EGOZbiIsuS+kPkCCGSgx35NfBJcVPA
	 DXagCkzK4AgyLClwnCw3KVSqFJng+svaGW3sKq7WcDhQL6M4Pp66Oz9LRgETOQcNWFBQs
	 CCkpG13vHzTfzLwPF1933p4/PjAgb5F4tEGWI54pLEf1Xcfu6p6uXcrry4BIYjf4CCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=gjREIvfE;
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E0F0606A32F
	for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 19:26:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E0F0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=gjREIvfE
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-9213922de73so2182916d6.1
        for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 11:26:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796930798; x=1797535598; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZzBvliGyD66lInSAse+UwZj3InhvBjdSZAMa1lE3YXo=;
        b=gjREIvfEttHCYAJLQyYwarnz7jwoSw/sTPrZQLT0cND0R2wW3sElspJLLZC2UT43CD
         plhoBYw++japlt7u9YAbJAndkGMcNZp4F2a+hrA817J5mA8ue58xZwheuWaLs/0Fw8Xu
         dofcAeuKJLfZ5VuQheUOf3p4Y6cD9zSyBaDx9HHEnVEOQasQr2liggRg1koYTXfMsMci
         plM6aLg7sZryBg2OW3TGnOUe2cATELjnb/p1pHVLKo92TyA57Vyx4oDVX4bFZfC+ce/K
         JRpQ0jT0XjQwZS8lBL5GYwqGU8gBxDDAWPkI7rzUGrXTrwBDtRpa+xzOpc3O8vfesDEL
         PM9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930798; x=1797535598;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZzBvliGyD66lInSAse+UwZj3InhvBjdSZAMa1lE3YXo=;
        b=os3jPNHJ8gQDkxETcvHuE0lDAAs5MTZVZE0SzEV10xwttj8mVaKw9SS667stL+H4y4
         ks9EwLin8cQ4jQO4MBJTOeIRm/OwXSEqBvXJ8gFix9GDjqOcLLIVmXgsmAwbvUiTtTYJ
         7Ts1CxmSxDyqqGoMrJMzDf3z3EEwzFvfZpsYSBl7InOcwT82ILBC8r788T3JDKmXmo6G
         ZTIF7zZMia+rpRkruw4zpwdzfMkQgHOKOhqT4dW0tKGNYYTb2uSaMOtzZr90paS9enKr
         T3kkoXX7hH3ftQOwzS9VttCk53/ESfZevsR7m4cllDgYo/c59Ha7K1+xAAbrrhcTLNV2
         zN+w==
X-Forwarded-Encrypted: i=1; AL+hErGZJsPh+dKx8OPYU+AoD9A4cQccyf2DvSUplwOHhdN0JuHVIfr4kJZVoF59IIVMbWeNXW/bOA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHKTaKemogmnTBjiLYLXAW5QUHJNLKRpO7YwXxQfsI5p8YJtety
	/jUgnHDkmXhy0lvDnTc1appZkPb5cDQvLzI2PMNxBJzt2/aVE/KqCk2kzaDRBwWP5ho=
X-Gm-Gg: AZFdTZcRrOyXObRU6pqKgNE+7Avm46itt/VsBndvnA8W8hNwaoC8bugk0hyL7gJ4mNh
	mO+Yq9MjArlUGorcIfxKsPEW5SUjnaswAR03ccUggHYmsEbjC4Y4Gjh8QLpTeOFyPQfmh6LQ80u
	nh655pPowBeQjYgxyUpZ+9cKaCoQRxfkdjvvAbGZ2JPap3Z5J22irnoIP5/r3Lkpgi7V9zfpnQo
	ARS0ous4R4IQSqskHc6c9v18/eNF2B2Kw67nYPVJoNixruaEcQZXhfGLICr+gU9XC2AitwV+O9Z
	Ts+xbYMS3GDpTc99xAfjtsuZTv+DobEbhSAQNJmw/2+zuebpIM4IwfWf+AjqbgHkbBmZJygA5yn
	0WhKQ6FkzDKCMatbWQ5JyGjSNF0GT8DlI7l33TxkdyjvrdPubg85b2MCfqGC+mO+HI18iMJ6bj6
	XlYdoyVpSuqriDYOcmXdKIJal1fetGQl5xlM8qRG1DiQQcC32gXksfplukoeiO6SVACTCOOBc79
	Wy1Q7WfPQuyVJC1OqA8Z8Xnp6g/WewwblWNiJzuD9w6kNEs2RjlHD7PLWwQGFyPUsZrGZx5wsqL
	dQkLpZ3o+F3yeph8KE+DOXV8oAq9g1WbB1L+0z+yLhr8iI8GSchPsRbEkSE1243MGiEVrGcOjLH
	ClqoTQUPBkg==
X-Received: by 2002:ad4:5d64:0:b0:921:3dda:a7a7 with SMTP id 6a1803df08f44-923e49b5e79mr1975916d6.5.1796930798020;
        Thu, 10 Dec 2026 11:26:38 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3be7122sm2525276d6.0.2026.12.10.11.26.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:26:37 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xbjmm-0000000AgN9-3rr9;
	Thu, 10 Dec 2026 15:26:36 -0400
Date: Thu, 10 Dec 2026 15:26:36 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Chris Mason <mason@kernel.org>
Cc: Joerg Roedel <joro@8bytes.org>, Vasant Hegde <vasant.hegde@amd.com>,
	iommu@lists.linux.dev,
	Mario Limonciello <mario.limonciello@amd.com>,
	Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iommu/amd: Keep PerfOpt off while an iGPU is assigned
Message-ID: <20261210192636.GB2497031@ziepe.ca>
References: <20261210190452.31717-1-mason@kernel.org>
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
Content-Disposition: inline
In-Reply-To: <20261210190452.31717-1-mason@kernel.org>

On Thu, Dec 10, 2026 at 02:21:04PM -0500, Chris Mason wrote:
> The driver turns off translation for a guest's integrated GPU when an
> older discrete AMD GPU is returned to the host.
> 
> set_device_perfopt() assumes that only the integrated GPU toggles
> PerfOpt, a per-IOMMU bit that lets this GPU bypass translation. But the
> driver misidentifies older discrete GPUs as integrated, so they toggle
> it too:
> 
>     integrated GPU is assigned to a guest
>       blocked_domain_attach_device()    /* PerfOpt off */
>     discrete GPU is returned to the host
>       amd_iommu_identity_attach()       /* PerfOpt on again */
> 
> The fix used here is to keep PerfOpt off unless every GPU that might be
> integrated is in the identity domain. The discrete GPUs that radeon and
> amdgpu list are recognized by device ID, and no longer turn PerfOpt on
> or off.

That sounds logical, or just reject perfopt entirely if 
more than one device was detected.

> Fixes: b32ecac779bb ("iommu/amd: Enable PerfOpt automatically for integrated GPUs")
> Signed-off-by: Chris Mason <mason@kernel.org>
> ---
> This is an AI generated fix for a regression in v7.4-rc2.  It was only
> tested in QEMU with an emulated PerfOpt bit, not on real hardware.
> 
> Mario's "iommu/amd: Don't force identity mode for dGPUs with a ROM BAR"
> also avoids the bug for cards that have a ROM BAR, but it looks like it
> misses cards without one, and virtual functions.  The two patches don't
> conflict.

How does this feature work on Windows? It must be able to reliably
identify which GPU is the magic special one?

AMD guys, if you want this kind of stuff in Linux you need to do a
better job making it discoverable through some reliable means!

Jason
