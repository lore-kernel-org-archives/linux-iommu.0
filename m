Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002118;
	b=NE90fpE03YEoeV0BdxKzXHuOtlpKBaJAkLZFcEn4fxfQGv4ek0uOEbL/69GC6Ms2Lohj
	 a8zcR5uQlxpx0fYWBlx5v3RWRt3ad6UoGSs2w3O0T+yaVRR3ox2ebm8tZL1q3OfdnEwB2
	 AyDjhRv0lZnpt7gHS+U2vbDekL/OC6NsWN6ksZ/Re0kcLNG3nRJFGrPIxBQ4Kj/VwaBcB
	 f6buWaXjFPjg8zSugsH38yHepCcPxmIk5paUeAWImn0FLoMQHCFll2NLTSMR3m/xAKN+p
	 VFFPGQI04Lnu9NjMGXtvQTodEzQzNwSJcqs2A6Q4F3Kqhjzb+RCtcwkgwSuWDzWChGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oZTPkOyASglDiZKPgQrfJyxg5BRGxc9Wf2boL1vXeJc=;
	b=mHBWEURFpwpVkcWaVA7o+yVsxHgaLszRlCwYElEDlQokqbMPmcMfIy0+3cwmI2fTrihl
	 MchxjXFsHSCKlG2/ENHJc2cB5TuKl5Jm7KwFyOf3oSOVusVsXTIexxt6dDNKCUuN1Oav7
	 wx66eNb+lA0GVD2FLdlsDnPkKLxN6j48Ig/qeOJpl4pkNwqQ1D3XtQD0nOisfxerWCTGl
	 x8FKhJTcaKTLV49NI1x7xJWZ76dKVQ//j61NdBt/LUhAQxOv/N0HvgkCcMtuZU4TpiJ8q
	 9afA4KtkVftRyVmECps48rnIcu/IgOaSaBulFWG6/JQnfmelTfEJSoX3tRz5IqqdJDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kwbiIyri;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 623D0606A32D
	for <iommu@lists.linux.dev>; Fri, 11 Dec 2026 15:15:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 623D0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kwbiIyri
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b51a9606e8so757305a91.3
        for <iommu@lists.linux.dev>; Fri, 11 Dec 2026 07:15:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797002117; x=1797606917; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oZTPkOyASglDiZKPgQrfJyxg5BRGxc9Wf2boL1vXeJc=;
        b=kwbiIyriCOwqZ5c+8CJM8hqxqOMNq1IsUgv8YZ3tZyarnEWIwieQt7rokzwxa/qfXT
         yq37gq/OmTORgQUsLL4q61fjQxdIBWr043EKQrLNKinwM5ZYx+eo/rVCr7hwxt6z7Kho
         GUckDWM4sszqAFpgrjHQL3kWBXE1olMdZG0ovO5mHZcQqvXBFRPgE9PJaQpdhHYNpIAt
         3/I6I1sgtRHDOhe2Nlcj4AaYmYoXvfwkQu8yza3fbIElnwT728aBHSvYjBpt90IT658B
         z1N2BBvLw6QlL7dMX4+9ABb4r6JhTxuL2p1Y4FfVC28B1qachNq0skSD1cDQUvZjuSqB
         smEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002117; x=1797606917;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oZTPkOyASglDiZKPgQrfJyxg5BRGxc9Wf2boL1vXeJc=;
        b=2FfHR7owL1CcjKZqimSCqbvcNOn40Anp4avByrz5658qVBLOp1mMoZmjm+gQ1ko9xo
         /jdpP7JDj77eqoXQjbK++Ntr1HnpuVxKjLwh0+N+ctOKkwhjBxOR2KVqpWX7owOE3Lxv
         lmaY6GMtJoyW16VArkx/lt5V6KWKXm3kIUedylbb9r1Smyyu8RKSxHPyJAo+8T5dVNlu
         j6wmS0SU3HKpSIxyMxvLdqqGFlm0P8CGbevqeD17sw1hKwFV5Q0W+7b/mzlhhC1bdcSk
         eZ8a/4E+vgdp4EWDLETwEPImtnEIdat2DOEf1YLmKvV1YHhp+eYC4kPYFGH1vA8ORl3O
         M8Nw==
X-Forwarded-Encrypted: i=1; AL+hErHgsZEH6IErYnoOPcgKFzpUd6xHJ88PNdFIhG/1ewjFRfHSVdrDkWTUfnEWqt6dtDEBQVtMhA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGjk0Skeh9VHtHsz+WdtsbjDksq7LbFYqlK5if15ud1H9zuScVz
	Gae8Hc1xlmVq/xmMRg1FUbF+vNk5iutRrhM6+iS+WduTAVeQY6MQ610=
X-Gm-Gg: AZFdTZdFrq6KmOM+fMcvzWy8mt49qFCxKifNixQoXVCtX5OiqaHLS5ESwnl7nWmiHGK
	xWCG/baSLPjlHY9tIvmr38++37GiZztXr74qIBu6cs04T3AkxUhQHe+/NIGZwrhIVhtePFCAuld
	rD0NlxSK4CzuY66Z9cQqqJJcGc836Gzqy4a5N7XmqKdhTWJ+KTsNSYl5fBiNg6jxZqZnr99larX
	tGxe2hdNojh7M1fWzMzCwKjLEUy2pBb9cZDkyMBGjoAIulY6v5mKRJ4W979dIxPhcyZuz1lLp47
	0XC+e89x5xgCY35PGcaonLbBZVH4QKfGrB5OrShiJLIDnojJ8ZTqp7VvcYCu7JZxcAiF6mLV3go
	WyyvU8so5BP+5i9AxkukvZU5oFP1e3Uxz6Nv0IFzR3sbPwf/8eVm9knScic4quQOpfuxloWeUUn
	FxRkOcE3uRrwfsxKJCUObhsFrdKxZLk6v7DWqg4Nz763cVpHdxl3ODgCYCumdbpBUo/Mrik5NmK
	q+IC1B6HGN2imp+5lmGda6q0VjFRNV6TgvCm46zyBXoVWtTEkg9cpIWDa44rOJoo0wTv2Qb3cZK
	gcfwsnbR24vuuFk24FoE+Hcpu5w5wmDRFnJdI3JvwMoGayVVICYsE2t6WlhAAlW206pQA9+0
X-Received: by 2002:a17:90b:314e:b0:3a4:b0f3:6597 with SMTP id 98e67ed59e1d1-3b8ba01d7c5mr2734334a91.0.1797002117356;
        Fri, 11 Dec 2026 07:15:17 -0800 (PST)
Received: from ryan.localdomain ([27.63.254.148])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05b685sm4341514a91.9.2026.12.11.07.15.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:15:17 -0800 (PST)
From: Mohammed Rayan <mohammedrah1289@gmail.com>
To: jgg@ziepe.ca
Cc: Daniel Drake <ddrake@baylibre.com>,
	Matthew Wilcox <willy@infradead.org>,
	robin.murphy@arm.com,
	iommu@lists.linux.dev
Subject: Re: [RFC] Subpage allocations for IOMMU tables
Date: Fri, 11 Dec 2026 20:44:52 +0530
Message-Id: <20261211151452.2672-1-mohammedrah1289@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261012132810.GE14213@ziepe.ca>
References: <20261012132810.GE14213@ziepe.ca>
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

Hi Daniel and Jason,

Daniel, after I sent you the first Pi 5 results for the two-list
version, you suggested I take a closer look at Jason's ideas in
this thread. I started with the next-pointer version. Whole pages
and packed slots waiting to be freed go on the same list. Each
entry needs one link to the next table, stored in the allocator's
metadata. The DMA flush queue can take the whole batch without
walking the list. The tables can be freed once the flush completes.

On the Pi, both versions used 48 KiB of backing memory for nine
live tables on a 16 KiB kernel. The metadata went from 576 to 288
bytes. I also ran a workload that freed 24 tables per run, and the
trace showed the invalidation finishing before the tables were
freed.

I tried the array too. An eight-entry array handled an unmap that
detached nine tables by flushing when it filled up and then
carrying on. Putting the array in every DMA queue entry grew the
entry from 40 to 112 bytes. Allocating the final batch only when
needed brought that down to 48 bytes, plus 96 bytes when there
was a batch. When I forced that allocation to fail, the unmap
still finished and the address stayed reserved until the queue
flushed. That took one extra flush.

The cache-backed array was slower in QEMU when most queue entries
had a table to free. I also tried a separate descriptor per folio,
but the extra allocation slowed down ordinary whole-page requests.
The enabled KUnit suites passed on both page sizes for all the
versions I tried.

I'd lean toward the next-pointer list for now. It cuts the
metadata, and it can queue a batch of any length without adding
a flush when a fixed-size array fills up. Would it be useful
if I sent that change on its own? I'd also like to hear what you
think the allocation interface should look like for callers that
still need whole pages.

Thanks,
Rayan
