Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796244190;
	b=r3ylT8hq2ODDpLmPfdMzMaCpxMD8NhfsJglEblyyBohzbXV4FxjYPgizwRV2N3RaASK6
	 b+AvbqU7EYSZSrdcS3haM/js6H5oDc5syaxLd8FVcrELiOKDkobNQ9smamdLmcgSlSW91
	 /UdA3av1Bmi/n7H6Vp3azzeeaD0B8jZgHbUTYE5Upu4ZHyPDvJzimiNmBbfoMBEcJ89/9
	 wr7c8qFDrafJxoq1342EE7HB+mPO+M8ZX7Ymakd5JA9yU3RY7kCe4i7rbM2+pGJq25udz
	 YZVOobDiXZqvsJ9mqFOeuzFpY9j/ahfepS0dWe3EQRFoo+tsa8jn35yAuCimVIYwh9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796244190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=QCC9O2ptNhRdDyCbjN9sXUsQ1+vsrkEmfu6nZ/hiGcc=;
	b=SNlaGfGNbA8RHpdrVVhv4XMkOyQVai+crYhFCyjGWW+/YZMXMV45EXz+VV6H8olbU0ks
	 Og08s9CZxC17191lEIBDxntKm+IgNQMIZrMYyKO2y4n3pFTJsIC8hNB0WJKfztVxLufbv
	 7dxwRY2VhGq0MzzMCcdAfh4zmW+zw2jcWtq2BLO2vV6B7TKUq9B/Fh0sR/+Rpp2tahXSa
	 hY74Y/NzklQ08eu7jDLKkk1WzAuXfMwmhhgflRzxKHhSIcVxOR1ffrAHbxuI+OAEVJpZv
	 h75V3omVoucImFGJUa9otgaL+k21Ud4PEx6O5VRFSzCGet3oCt8r2qNzYrmobYGTPdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tarunsahu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pZkVxXZ8;
	arc=none smtp.remote-ip=209.85.208.70
Received: from mail-ed1-f70.google.com (mail-ed1-f70.google.com [209.85.208.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C855606A32C
	for <iommu@lists.linux.dev>; Wed,  2 Dec 2026 20:43:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C855606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tarunsahu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pZkVxXZ8
Received: by mail-ed1-f70.google.com with SMTP id 4fb4d7f45d1cf-6bb082d3146so1478562a12.2
        for <iommu@lists.linux.dev>; Wed, 02 Dec 2026 12:43:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796244189; x=1796848989; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QCC9O2ptNhRdDyCbjN9sXUsQ1+vsrkEmfu6nZ/hiGcc=;
        b=pZkVxXZ80ShShmvDP8eZ1ZeMUcmO+7ibX+VNArWRDalYlHgy+ETaTARcB/JUoV0UcS
         ARjmO1QpK2/Sc2LWubCyjwL2hv/LvdO+U6EvXRWM+gbqAnYankhWKZh26SGAO1bcc+p0
         /kTZzASnQNsUaLhZuSlAfj3VvkkYc0YsPVLS9jWkwu5prnjfNWCQRrY+QDbe1kAW2oey
         +WW4rbW62xjqQCyPsRVdy3xHnDfCH1JUaJURwcBGkII6IVIa+qNNXz4cttRp4lLxPt3/
         U0z0wCPt1D2LpRvPyyi7KfMUZWEpTI6E9Pn+rGoqoMNoyGe8wZbdxa6VDyD4q590/JjW
         TqYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796244189; x=1796848989;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QCC9O2ptNhRdDyCbjN9sXUsQ1+vsrkEmfu6nZ/hiGcc=;
        b=wkDyl141Agi1stnqw6OdyUl9SAjqIVLe2//wi/oL7rZ9apme1iERvdHGn1ucFhl48V
         spQeHbho8ArZA/0viudvlEYwaetfH0CcGyUt5EtIczUp/SfNzprHM3ESjCnShiiG++i3
         SO27oJFSkdwXGxbrpSbLQSZXHf+3EuO4/IOM5E5j5kAE1qfnStAzYGevHw+oe16NyNp3
         04pKf3zKJyKqq+sSCCv2r3p/PpAZhgS+DpeDWIDKjmNxmrW+SVxq/lkqGTlsFC5bf/6W
         YKV8xZkoxdgSWYsyHbgBGB14sL5iuQ6HUWCw9Axi58cy3SZ3v1q6pOX/o9nkP7FfsB3Q
         yBeg==
X-Forwarded-Encrypted: i=1; AL+hErHyNMtjV2+1DdMbTPdXCGq8/sOM8htyq9GagXnm5D93u4sYf1OiT3N3Xtq34Ug5wpvIXTA6Ug==@lists.linux.dev
X-Gm-Message-State: APuU4Z+cOwwFCiicJWC00hpUNzQp+F1Q1Zo0kXl5v7VP4P1+T4nUP0HE
	fKOjmcU5mIi2ziCosknyD/pYL9E4NT01ChTXOlEkXuEGH+p+f0gz4a4Cw+i59wtFDcRlEKHeV6g
	j1VaIEF4xmCc672eejQ==
X-Received: from edew5-n2.prod.google.com ([2002:a05:6402:a205:20b0:6b8:785c:1f3e])
 (user=tarunsahu job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6402:1950:b0:6bc:31f7:146a with SMTP id 4fb4d7f45d1cf-6bc31f71491mr5776591a12.26.1796244188486;
 Wed, 02 Dec 2026 12:43:08 -0800 (PST)
Date: Wed, 02 Dec 2026 20:43:07 +0000
In-Reply-To: <2vxz7bhrvrx1.fsf@kernel.org>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261110050202.529473-1-tarunsahu@google.com> <20261110050202.529473-6-tarunsahu@google.com>
 <2vxzo6bbwlqv.fsf@kernel.org> <9huzse0imhob.fsf@tarunix.c.googlers.com> <2vxz7bhrvrx1.fsf@kernel.org>
Message-ID: <9huzjylro1lw.fsf@tarunix.c.googlers.com>
Subject: Re: [PATCH v4 05/19] kho: Add feature header for fine-grained ABI compatibility
From: tarunsahu@google.com
To: Pratyush Yadav <pratyush@kernel.org>
Cc: Pratyush Yadav <pratyush@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Mike Rapoport <rppt@kernel.org>, robin.murphy@arm.com, maz@kernel.org, will@kernel.org, 
	David Matlack <dmatlack@google.com>, Alexander Graf <graf@amazon.com>, seanjc@google.com, jgg@nvidia.com, 
	loganodell@google.com, arnd@arndb.de, dwmw2@infradead.org, 
	baolu.lu@linux.intel.com, Bjorn Helgaas <bhelgaas@google.com>, oupton@kernel.org, 
	alex@shazbot.org, gle.com@google.com, pbonzini@redhat.com, 
	Andrew Morton <akpm@linux-foundation.org>, kevin.tian@intel.com, joro@8bytes.org, 
	kvmarm@lists.linux.dev, linux-pci@vger.kernel.org, kexec@lists.infradead.org, 
	kvm@vger.kernel.org, iommu@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, skhawaja@google.com, sagis@google.com, 
	linux-arch@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Pratyush Yadav <pratyush@kernel.org> writes:

> On Mon, Nov 30 2026, tarunsahu@google.com wrote:
>
>> Pratyush Yadav <pratyush@kernel.org> writes:
> [...]
>>>> +#define KHO_SER_NR_FLAGS(nr_required, nr_optional) \
>>>> +	DIV_ROUND_UP((__u32)(nr_required) + (__u32)(nr_optional), 64)
>>>
>>> That's not number of flags, that the number of bits in the bitmap.
>>> Reading KHO_SER_NR_FLAGS() would make me think this is just nr_required
>>> + nr_optional.
>>
>> I could think three name
>>
>> KHO_SER_FLAGS_SIZE
>> KHO_SER_FLAGS_LEN
>
> This one sounds the best to me.


Just to be sure, your choice is KHO_SER_FLAGS_LEN, right?

I will wait for others if there are no objections.

~Tarun
>
>> KHO_SER_FLAGS_WORDS
>>
>> which one is more clearer?
> [...]
>
> -- 
> Regards,
> Pratyush Yadav
