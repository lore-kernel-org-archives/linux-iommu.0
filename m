Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344387;
	b=G6q7Fc7Sn17VF5rGENpCJPg/oGnVyW5Za4YOl0Gec+llV5snxSDGha6DW7GkOZVf8x1A
	 A3o+Lu9NyYfkDGGEAMoqsxt4y2744xXXjmUGLDkhX33YvyiomQPNzaNg+7BfbHDnip5Xs
	 Xn9AJDQwQw6Qz360f+LxHxoFHTB6s5RlcL8mbJm/1OeWT48UOy+druDsyKGWhkPKX/3jl
	 TyexdJTdn93J44Nedl065pd7DbmcD/uUN21R5/6i8qBZejjBfEigVNlVpMez8FnCv4Wd0
	 lvLWN8FDlWI0bKuet31MOUaTD8I0NyKVqL6LzrRztLOXgwQmcAVhQAHYs78EoxIY72w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344387;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FT3xo+l8/o1gEsMiRkST8mDyurXGqdIFaG+1Mqt+T8k=;
	b=4yZnouxqFgmEprbgp4GIX5hkAGNNIyz+Kz321syFK/7yhXfpWuQi9y5yOJdCeHUM2FFp
	 rLYTNOASy3OQr6gCYhf1RkwA20WffbEe9pJmHgIo3Ri9AdOH21uhOcBTsE4fdoa1dAOQ+
	 P2NUzvR+wMTUiqSrafYtFvITlZ+TmoqOeSba9ODVEAlEl86KAZ+ij5xxqXiksw/yltKLv
	 l0N9bJyT9twdonuVlA4ubQLa2+l0ZcmUvHt0FwzR3s0pKpk4uw6IqZqh5eHntzq4aHgyL
	 ipyOgUHx0MHOp1AWFzKxRw5dVilf2kfLA8GO2FAIYv6kCHUeGE4IsbwqWlys79wu8NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CMYVJ1bB;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0316606A322
	for <iommu@lists.linux.dev>; Tue, 15 Dec 2026 14:19:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0316606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CMYVJ1bB
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so366214a12.0
        for <iommu@lists.linux.dev>; Tue, 15 Dec 2026 06:19:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797344386; x=1797949186; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FT3xo+l8/o1gEsMiRkST8mDyurXGqdIFaG+1Mqt+T8k=;
        b=CMYVJ1bBIEYLr6buymrmfKoraC1RlYLm5FsHdCgMvxnMtIllkNIHPQ4h/86095QkUu
         DsdzzsoZwuXEYRqe2uxZ3bRGTg9rHU5DTGyEn2A9DuiED3Cy9U41XWoGC09e6i6/8RB9
         yN2I9or9YyeHD4yhPmG+ipCOiZ84lTI0Y5jdAfOBG1OSO5wAVVQDR5P3swxPZr0mrNFm
         QrMYj6vzVCE79XN4rFpdWgcwr1peSB5hPSeDxJbbYQkR9CFB85rD1V8Om4F9ncFwRPZO
         ZcgaA46o8c72051bvvU9NxbgkWY3EblQR5SDFKweVvuAG/qRDoP973vJ3OXyMmDgoi0O
         mfnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344386; x=1797949186;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FT3xo+l8/o1gEsMiRkST8mDyurXGqdIFaG+1Mqt+T8k=;
        b=gDx021TrU3M1Ngbi3WQ5/lbxytzmRNSCYxKWlAiDygbtqyJ+R03t9ROsQvtt9tQtki
         WIE9sqsViN6yMqhpHQzRar8NjNcyJ9uGvL/ZZRsDQ4ugpKAxCgb5BfEr3y8pJdsaLRAJ
         ItXbl0NbWGLtSxpJd+s7F8i4IuLDfXWRysxeYLTzxhhVefAvmlt/Pd+53Jmp61pxYc0e
         NzO1HLZUqbS8/fMSWYe2J2U1TPblx6+wFu7i4JIcJanNhlLYMeSCa22k7PNnVlKw+knI
         efmEsEvM55jDXThpSBVSFT9h3xVbMz2lPg9bbqhAUJyRWGlkcsjxfL0dnpHCYxZ/QBvU
         tyzQ==
X-Forwarded-Encrypted: i=1; AL+hErFKxJmfnsmbFd4T9JvMG/0yu7GcSB/Z0u7ZZE/DK+yE2VXhCR48p4n1pwvVojzjcHAa1Ud96g==@lists.linux.dev
X-Gm-Message-State: AB4q+uFiOhiAQSRU0KEuMDzA8bE4Rdzx6qhy8c9DCy/NzzEWb7g7E6pI
	Wf7twRgwfdN6WukhQ81NsDxvsdMV4BjoauSyWv7vMODp8T0RFwVyYa++
X-Gm-Gg: AZFdTZdpo6iwLWUEeE5WOouFVP9VbrreTLOSlBVyGXbm3pAvGT2HYSzZIdlwz3+TImA
	F3CVhaUkoN0Hvd1zSD1vrTgDPVF2vbkFy1BZFwl/L2y/nbYiAx3N4VYoh+nj5SGLhO7PovdnTCC
	lXqyki1Y9PPsDfLQkZoTBVLaO+ZYq1fb4/q1wi+atuRwr7/SiJ/qgL60wJ8qjbnuZ47RwDJ3np1
	KrRU8u7FOTa/KkclzXEjO9MY0M7PZGQwUH4xwG7ULSLCgJ15t5WEaEV7TSKzXYQFv7c+hksLxV1
	SWVF9W/6Tv00YXv35wxaOi2kkSfjnAlCa6o9XjyVyun1Q/fkyeo/IhK1Ce6uvL9R13PCSlu8PmU
	VRkQSP+VhQCPENHF8vRDZOdz52LXa3ihjYwhMrG5oNdOcanogqX09ecvm6ANha3o9XRsmOVR74f
	wtmXtmFCdAY0PYv8LhBwPZRP77DibchMm6TvgIKB273TR0F5AYU91xlaAIk4EtAhR/2qHqSX+EP
	DYowxK7YF99hM9gQ61JRuc8IvYVHgc6SNYIcAN6aup0lzUzTYoqT/BvizRUaFWjmr+05E1fv9Z6
	jw2wGltGTAeQkZa01V58059KlxhWEl0+g6wITtKdkjW9pK6+Hg==
X-Received: by 2002:a17:90b:3c11:b0:3b5:a01a:2bde with SMTP id 98e67ed59e1d1-3b93147a250mr1972311a91.20.1797344386119;
        Tue, 15 Dec 2026 06:19:46 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac5:55f0:137d::1f1:1d1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc43a4b3sm14301244a91.4.2026.12.15.06.19.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 06:19:45 -0800 (PST)
From: Ding Feng <dingf3ng@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Jason Gunthorpe <jgg@nvidia.com>
Cc: Yiming Qian <yimingqian591@gmail.com>,
	Keenan Dong <keenanat2000@gmail.com>,
	John Hubbard <jhubbard@nvidia.com>,
	Peter Xu <peterx@redhat.com>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Gerd Hoffmann <kraxel@redhat.com>,
	Vivek Kasireddy <vivek.kasireddy@intel.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	Kevin Tian <kevin.tian@intel.com>,
	Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	linux-mm@kvack.org,
	iommu@lists.linux.dev,
	dri-devel@lists.freedesktop.org,
	linux-media@vger.kernel.org,
	linaro-mm-sig@lists.linaro.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/gup: check write access in memfd_pin_folios()
Date: Tue, 15 Dec 2026 22:19:24 +0800
Message-ID: <20261215141926.23005-1-dingf3ng@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <5992ea98-c733-4b0f-86dc-9e5adaf60866@kernel.org>
References: <20261213005548.9685-1-dingf3ng@gmail.com> <5992ea98-c733-4b0f-86dc-9e5adaf60866@kernel.org>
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

On 12/14/26 21:54, David Hildenbrand (Arm) wrote:
> Do both of these interfaces allow for passing in a read-only file?

Yes. udmabuf checks the seals of the memfd but not its access mode, and
exports the dma-buf O_RDWR. With an fd opened O_RDONLY, for example
through /proc/self/fd, UDMABUF_CREATE succeeds, and a shared writable
mmap() of the dma-buf stores into the file. iommufd accepts an O_RDONLY
fd for IOMMU_IOAS_MAP_FILE with IOMMU_IOAS_MAP_WRITEABLE, and the device
can then write to the file.

> I don't quite like the WRITE indication, because it gives users the
> opportunity to mess up :)

> Ideally we'd just not support read-only pinning ...

The one user is iommufd: IOMMU_IOAS_MAP_FILE with only
IOMMU_IOAS_MAP_READABLE accepts a file that is open read-only today. If
Jason is fine with requiring a writable file for every
IOMMU_IOAS_MAP_FILE, the flag can go away.

> I assume memfd_luo_preserve_folios() doesn't need care (read-only)? Worth
> spelling that out.

It does not call memfd_pin_folios(). It takes its own references to hand
the contents to the next kernel, and nothing writes to the file through
them. v2 says so in the commit message.

> s/will/may/ ?

Done.

> But also, why do we have to specify that only this flag is for
> memfd_pin_folios?

The comment meant that the flag goes to memfd_pin_folios() and not into
gup_flags. The type says that now, so in v2 the comment only says what
the flag means.

> We should probably have a dedicated __bitwise type for that. See
> fop_flags_t as an example.

Done: memfd_pin_flags_t.

> This function is getting ever longer and uglier :(
>
> Any chance we can move that into a helper?

v2 leaves the pinning code as it was, renamed to __memfd_pin_folios().
memfd_pin_folios() is now a short wrapper: memfd_pin_writable() does the
two checks and raises i_mmap_writable, and the wrapper lowers it after
the pins are taken. The kernel-doc moves down to the wrapper.

Thanks for the review. v2 follows.

Ding Feng
