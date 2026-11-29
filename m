Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795929397;
	b=ox/iGsI9o7wuf/T38W9qLZ9z7QmZuy+k6K1NHVHxrGL6salkOWKuJrd75q88AAORcYn8
	 4vP5j8b1+QCDZgSFu8hPAyXPBI5Dd9HEbDlOtlebmlcwWFrfFrpoC9nCKmr9i7REA2QBp
	 qfNl0t1/+xzk5owhLikC324PRRMzKfZbB26hC13S0jdb00oJsLcZQ8QsrZMOP+spUCWif
	 G6kyg3siXCS2x8R+kxUNuU82XWMGWamfY1jQL0tm5JupPzWGlJGi7K5uOw9FT76vQMYGQ
	 DkDsNd7M/BizoD0d0Gsdi5JVDf4Ref0s6oT93g2kNv60P4ZjnPX9bkRmoBYoDSs5fZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795929397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=L2DZT68uAihI9/8StpIcHM/fogAanbAqNF1vpefgI/I=;
	b=q5J9dpsKP7Qm5uCs+aPlU5KOd5S0HU1osDZ81eo7EMHaXYXDnK2xp9wP0pnqGI3XKFYr
	 BUYBiBwGlDB6oojZsRCxasQP7DZC4mlxgreQeWhwn973Ud7OYMV8q8g66/cgSF72Ol0cT
	 ZmdoPv2zS6KoXG4b82zrE8tuB66f5h/kaa75O3O/ev3AKwx26YglShThq6JCkBiBqajTL
	 sNX8jmslzHiaHOmsrjy/3LlVNwUJG7SjXFz0IGRAWfXY4WXee79fZpEnLNRh4+ELq6cO4
	 9E1FV6yms3p4aY5VliM1otXefPBEIW4znAs+HgBDfmhBkA0Ynk1oo26eJMm3QHiJ2ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=NqxaQx4g;
	arc=none smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27F46606A31C
	for <iommu@lists.linux.dev>; Sun, 29 Nov 2026 05:16:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27F46606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=NqxaQx4g
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b4fb5d96b3so141950887b3.1
        for <iommu@lists.linux.dev>; Sat, 28 Nov 2026 21:16:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795929395; x=1796534195; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=L2DZT68uAihI9/8StpIcHM/fogAanbAqNF1vpefgI/I=;
        b=NqxaQx4gU00DcwOzUldM8wpn2fKUIRILNcl97pLH/7AC5ybAUvdS7ZiGmb4RhS+iUs
         7uLP4lmX0wOUsu6UXjKOg4/GqwYkXsqur0HGW+QxYuQjYvXqwZwoIxHxisaZwRaUfnMm
         7gcqm9EzhRdHN9crcIwbifLtAP+ACnaraypNE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795929395; x=1796534195;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L2DZT68uAihI9/8StpIcHM/fogAanbAqNF1vpefgI/I=;
        b=a8duBl+miKUilnNkcEyPgfe5bMmqZbZsBGPg8ccgAEzuvLJXQfYHOoOwHa//kKaEfv
         ZHBY/9zaPt6kd9PJRQu25WV2P6jhobakszUfbzXhQPRcWw/kimujYK/5ss+XWrf20Y6t
         pEd+baERxComqt4Vgpc7ue3TZ652IOUpwjlAM5kExQurXA9wp9QcxAO+oquOaJ4yE9qD
         Y67TAtncRQ/IhqM1FzQNAm1Z2gB/LtakKhIozOvpjG81zkpVsoLTIHCf5uTkWiCh4DPO
         TfprLLGcyHxNI2FXoAibZ0OVFhpOPyGJJr2CCiEuhp2B7MnR64K7WBvArt+wGlhY7YD5
         mzdw==
X-Forwarded-Encrypted: i=1; AL+hErFU2xSjphyIBtngowOq8u3XO60e8aE5w9ZPrc6Wh+O5kdlyB7PGwNnptH1iUx4p4SHDkvbRTA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8bVh4a0ZYewkeSovwpfpxrc+axYE4gMY0kRvFmC3Yt2DCXarKT
	wVsOWQKdGLnRm2ZKPpAv5GWlSv2l1j6671ZFJQV0995rSTIwjhChhEwCl6spDWRkMrE=
X-Gm-Gg: AZFdTZe8ht7FbiHmMsX0Pqf37l5DsEuUAa0OuwLm42MY7Snq/zr1ZbGrfKPSqj6Gwb2
	knNZYPgjZkftmXMaAG9vwyyQD0jJgrZsHy4DTRduWkdhxOj3aTh7fPYnlaIuWaSVqoKyN0dL2GI
	IwDdG8ClJD9Y4RpSHMf3ZcBS/G9ZtGWKfTWDYC5RYq9mkqBSxdJgVb2UfiL0Vwb9Z4AzssWfbWC
	MEQqJXSsCI+mRPbBk6GBgZ8IPIsR8abC+qSgd+aD/SjQAyWLScZdCb1CuDI3c/hLbALUNkAp/25
	aa2GZ5hwcTDGuHoUaG8dDa7A0n0J0w9KGJ8tItIhO8vC+Vnuvrjpkui/S4bWSPS+kjMi+3WHznO
	wdkxVLvT78tlEHOJ1WrZJRkJ6EWXgNdQxerNlXfhG6gLbrIk+yk1w/S8GKGExbxEJ1TUMsa2L3R
	UiKx5v6K6mBQpTUvXAjUUWftubwoMMnsfQENXetF5vlrQxmLQbRo4GcQ24NSSFotXcuEkE3l9Ke
	fIZ/qKQKzOrTwSMz1v5BpTJ5C7WkZQm39QHT2c95rI+JMf3WcNKAYdo2lnQ5OVxXEAtloFyxYtd
	EYT07HZhkuF8hRUN7EnFdBGNFqL7I5zAhmImzAdUqsm1f+CfGjzqClOh7o2tv7w4FNlzb7Q8Plc
	0GB7VzWzBaRqzigUE18bBWG5Br75o7krOUsJXGtbNnbZXF6x3dtsVHZpFePLm9+bbmMXRGqSs+f
	S9X8MqtFVAtCjyiUwMzHbmqkfw2PtsAl9dW6XT8PgV8A2YII1hHDOmuFynJoL9mt4q2wJ9MbNjB
	+yg5ihNX57LErXL+GHanC4=
X-Received: by 2002:a05:690c:9986:b0:8b4:c8f1:666f with SMTP id 00721157ae682-8b52047a8a1mr106267807b3.17.1795929395170;
        Sat, 28 Nov 2026 21:16:35 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5203325adsm114089737b3.37.2026.11.28.21.16.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 21:16:33 -0800 (PST)
Date: Sat, 28 Nov 2026 21:16:29 -0800
From: Chris Down <chris@chrisdown.name>
To: "Harry Yoo (Meta)" <harry@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Suren Baghdasaryan <surenb@google.com>, Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>,
	Roman Gushchin <roman.gushchin@linux.dev>, Hao Li <hao.li@linux.dev>,
	Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>,
	Muchun Song <muchun.song@linux.dev>, Hao Ge <hao.ge@linux.dev>,
	Pedro Falcato <pfalcato@suse.de>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com,
	"Liam R. Howlett" <liam@infradead.org>, Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>,
	Matthew Wilcox <willy@infradead.org>, linux-fsdevel@vger.kernel.org,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>,
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Jiayuan Chen <jiayuan.chen@linux.dev>, netdev@vger.kernel.org,
	Kees Cook <kees@kernel.org>, David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
	Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Casey Schaufler <casey@schaufler-ca.com>, Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>, "Serge E. Hallyn" <serge@hallyn.com>,
	linux-security-module@vger.kernel.org, Richard Weinberger <richard@nod.at>,
	Anton Ivanov <anton.ivanov@cambridgegreys.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Eric Dumazet <edumazet@kernel.org>, maple-tree@lists.infradead.org,
	Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
	Jason Xing <kerneljasonxing@gmail.com>,
	Willem de Bruijn <willemb@google.com>, Mina Almasry <almasrymina@google.com>,
	=?utf-8?b?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	linuxppc-dev@lists.ozlabs.org, Niklas Schnelle <schnelle@linux.ibm.com>,
	Matthew Rosato <mjrosato@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>, iommu@lists.linux.dev,
	linux-s390@vger.kernel.org, linux-sunxi@lists.linux.dev,
	linux-um@lists.infradead.org, cgroups@vger.kernel.org
Subject: Re: [PATCH slab/for-next v2 00/14] mm/slab: mandate SLAB_MAY_ACCOUNT
	for __GFP_ACCOUNT allocations to avoid wasting memory for slab metadata
In-Reply-To: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-0-7c680f02a734@kernel.org>
References: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-0-7c680f02a734@kernel.org>
Message-ID: <awu1LR649K_1PMrJ@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Harry,

Harry Yoo (Meta) writes:
>While I tried to make sure the sweep is exhaustive, there can be a
>missing conversion. However that is not a correctness problem:
>the objects are just no longer charged to memcgs. Patch 13 adds
>VM_WARN_ON_ONCE in __memcg_slab_post_alloc_hook() to catch such a
>missing conversion.

This series looks good, thank you. But in terms of documentation, I
think we are a little bit light on where the SLAB_MAY_ACCOUNT
requirement is written down. Right now it's only written next to
SLAB_MAY_ACCOUNT in slab.h, but with that it's likely that people
adding __GFP_ACCOUNT won't see it. Could you also perhaps put it in
the __GFP_ACCOUNT comment in gfp_types.h and in
Documentation/core-api/memory-allocation.rst, which both still describe
__GFP_ACCOUNT as enough on its own? The comment above kmem_cache_charge()
also still says that only KMALLOC_NORMAL objects are skipped, so that
could be fixed in patch 14 as well.

I wouldn't block on that, but it would be good to improve this. I've
looked through these and am happy with them, and have tested where
possible so you can add:

Reviewed-by: Chris Down <chris@chrisdown.name>

For patches 1, 13 and 14:

Tested-by: Chris Down <chris@chrisdown.name>

Chris
