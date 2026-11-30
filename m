Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052513;
	b=CKV7OJ/Z6+UxK9dBGXVhj+OxVjzjU7uDXllWSOqxj/gj+fAzDZJh+7vfyTT7D9iQUshu
	 SWN5Qh68WRxo9GvhmJNXzfN9VHg2zl6k+TDUJ1Om+FcpsKREkd89oe8OnwPImnKYAfBor
	 mePWcBkyPWAPz7pJaN0KEzH9QaINXhsW6ZgO9e2rVoSjQ8+XxwLH59SreQOItXPGUKYNd
	 IDGqCdLXhsYe67MLnegvA92YKLmDYtp1gJBlY9O0sKJbT+B8nOq9WKADjhFmFvJCWr8OY
	 VUtepRpU1bfZkrK7UybyOecYsLTwJPGYm5oOVU2GIJNe08ly2phdNdXN4SRpGWi+QJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=d8vKOm7VnbyhZx+y5NJ/tPt1nRv5OjF7AlTfX+7bj0c=;
	b=HUl6aHwMtWYhbwsH9Gs21T3rZ95tYpLHBaC120zolrbjSeq8VJ730Gf+yUqgVMR2I7Ye
	 b+RX38aPXMdpYhMk2LszRhlT2F9UU5gcNX/FWdYgABa+YPiHLy7QkZEnPj6QC91JwAZz4
	 NlK0IuWJcUZ6XYXF42PNsq6yHFNA8CMHLwM63EjIA5kOWn5BlaCGf1dUJD1TCgJfoww8f
	 k81VWXFjmoNgaFrockdv+peKkj2IkxYcntkzAbMNSSGpcGcMlcwZhoY6ABhBeH85J88to
	 rGyepE2khM13ZmDDDreHIV+IhQmwGQvvHV1/PZYv4Fu2wwnb5LvWvA+9u41FJg7nr3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PWrwr9S5;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B399606A32A
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 15:28:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B399606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PWrwr9S5
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f048bc09d7so532065ad.0
        for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 07:28:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796052513; x=1796657313; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d8vKOm7VnbyhZx+y5NJ/tPt1nRv5OjF7AlTfX+7bj0c=;
        b=PWrwr9S5OwtZGya/K57vGfGWGlcwPZUyYz7akOQAecnga+5jhkbYU8beGZpOuToLOk
         5aVMPHFPZOu7ZkVyKG1zDcZpF9SMVDnSAPaqSjwaH3ihujZciXh13bCJ4BRJI/Ct6V2q
         MKQBvz8GF0JspZAD9HaHdmo89rBYywD4GddG0K00z+T/9Pnu2KSAFCix5O8EtHXfn82H
         wQ4/khYCklhNxCkWEmUW/d+G5RSZ8sH6UnCEF48ympv+YufcWeedjUCwz2FhrvFNgh0w
         sb9Q5MdemEh6uaSFjYr+HE5N4WjFhDzwl43LIPGIVOVrEVyRDNEaFouh6UmqRgX3kblx
         MPAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052513; x=1796657313;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d8vKOm7VnbyhZx+y5NJ/tPt1nRv5OjF7AlTfX+7bj0c=;
        b=UwvvMtDuT73fv9TIg23r/4dQ3yBEwnFJKRlHau5tA75oQlQAbcpn2PQKi0VJmzpLtI
         suEib+FqdhQOF54rBCTuwggWDKfMrAUB6VzrvoGca7Su06ZFnKpSIHUjCQOhzKKJ7BhL
         qv4j2lOI6NRkOR51Ip8eZj/rQ38VkwtNYvPDx8mOWwWmY3F/K0syz9GfNulh8Bm3Q84f
         A0poxpB+weTMqEtPOm2HsWQpP6EQG/j6MoYPaO5g0f49eUBkN05ScSVdoEBnvn/V1UbX
         UJhsyhngJcyTLvtFadqjxZzkYZI3txSufP4agDz7n2yRtA09XQ9LU79W3U8csSiVG+Oi
         R6Rg==
X-Forwarded-Encrypted: i=1; AL+hErGsBx2UMn1MoiP1sY7uFZpVj0bWK9qDJEHAvcHEquITz3LNPqDu4O3GTGCw7bfiZ/Q1ALTVIA==@lists.linux.dev
X-Gm-Message-State: APuU4Z/+v3kLllTw2qGmevd9LFhpeycThvQVdjPgIMFNBYCd0QbcC0+0
	CWYK8WitMGyc8aqrHE+sOYbCgz/VeJtNlShLH5ziOVvWrvqO5KS9MLL3jRORBEKDyA==
X-Gm-Gg: AZFdTZeNMwQe8q6YFzZUJJCAYTPtMPTMEhO71JtEFfXjxJYwK0Jk2GdNSjtHX/NUfIn
	DKeaVi1SsQ+ZYkxRbri9rheF41yLGR90/ZeZRRrye4EpRjmImIkh3dB9C5UWOXtHQZrTPJgUUEd
	oyaItDwCUqXeMTTCZ9UrIhcaamdz4j1nFHRityPkXHE9LXFOPBUO847Cq4oRFN6NZp1l5zqm6Jv
	5lKZ+SjdP+QVxQGqf6Cn+7BFnSLMoJcxbFvSTeUWgCP/SarHKiOomiLJdo+lodFwsq+yhog+4iV
	SBtXDb0k8ZXAtyFM3QbXkYi6U/xXOp4ccSgfjX06XpNfg7T/cWiD3zMNAzMgrK5dAn7AwZWz4Up
	UJF6NS5F3fFxNKqudqx+AUuHlXzH6ht3kwZS0Gxr2M1uHhTU3UqkbzM635yo9mZKqRjvl9rWC/x
	suF5Mcc8621X7vFW6yZYVW+S8401Bilu2bZ9AfANyi6P3HwPWmj3sCWFsXn9fd1tbKxcwdrGXVA
	U87MRLr3Im0Wzj9XcHNWrPAmVyD9hBa794i5UqSJJjQr/AH1gC+FulE0F720Md0vW9G4stYcax3
	irfcR8YnvRHoyJ0B5y21jM25BCZI2pRGcNbi5eT4aYwXFYY3aPmmnzSjX+G5WYfUimk=
X-Received: by 2002:a17:902:cf42:b0:2eb:19f0:6e2a with SMTP id d9443c01a7336-2f066571064mr29044095ad.8.1796052512113;
        Mon, 30 Nov 2026 07:28:32 -0800 (PST)
Received: from google.com (105.211.142.34.bc.googleusercontent.com. [34.142.211.105])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f1207f1sm167915035ad.64.2026.11.30.07.28.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:28:30 -0800 (PST)
Date: Mon, 30 Nov 2026 15:28:22 +0000
From: Pranjal Shrivastava <praan@google.com>
To: David Matlack <dmatlack@google.com>
Cc: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>, Jason Gunthorpe <jgg@ziepe.ca>,
	Kevin Tian <kevin.tian@intel.com>,
	Alex Williamson <alex@shazbot.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Mostafa Saleh <smostafa@google.com>,
	Daniel Mentz <danielmentz@google.com>,
	Samiullah Khawaja <skhawaja@google.com>, iommu@lists.linux.dev,
	kvm@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org, Logan Odell <loganodell@google.com>,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 7/7] vfio/selftests: Add observability test for IO
 page table usage
Message-ID: <aw2WFpzpwJFF0r_m@google.com>
References: <20261001224531.765278-1-praan@google.com>
 <20261001224531.765278-8-praan@google.com>
 <DN4PXTY768YS.3I99BQYLC8VXI@google.com>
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
In-Reply-To: <DN4PXTY768YS.3I99BQYLC8VXI@google.com>

On Wed, Nov 25, 2026 at 04:33:32PM -0800, David Matlack wrote:
> On Thu Oct 1, 2026 at 3:45 PM PDT, Pranjal Shrivastava wrote:
> > Add a new selftest, vfio_nr_pages_test, to validate the iommu-nr-pages
> > fdinfo metric across all IOMMU backends (Type 1 and IOMMUFD native/compat).
> 
> What's the status of this series? Should we expect another version
> (e.g. after the discussion on the shrinker RFC and at LPC)?
> 
> nit: Please use "vfio: selftests:" as the shortlog prefix for VFIO
> selftests (see Documentation/driver-api/vfio-selftests.rst).
> 

Yes. Following the discussion at LPC, Jason would prefer to expose this
only through iommufd rather than VFIO type1, so I'm reworking the series
along those lines and plan to post it soon. That drops the type1 fdinfo
patch and this VFIO selftest.

> I gave this a try in QEMU with an emulated Intel IOMMU (which uses
> generic_pt, so it reports iommu-nr-pages), on top of this series. It
> fails in every mode except iommufd, which skips. Details below.
> 
> [...]
> 

Thanks a lot for testing this, and you're right about both the fd
selection and the PROT_NONE mapping. Your point about the final
assertion carries over though: I'll make the iommufd selftest check that
the count goes back down after a full-table unmap, rather than asserting
that it stays up.

Thanks,
Praan
