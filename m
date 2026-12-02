Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205648;
	b=eiGs6bDPFnfyJzRDVBRkbNjcjXLxVSyfQuiROxJh++0inNHTSk8uEZ/PE0u6Gfg5CRTD
	 yFhGdlVKQDy1mpRrRwHKvUziS5+5j9iN74JqMTeTojWz9sVAKsi0YiUfMlid20ZR6kIUO
	 mb3Lz2hEWG0JXiAbIanyaiu9bK0DlHdEj/8GSwMBqR3CZf+TInHVPrXQLntVhImTJx2GN
	 ARoNqv2J/rlZuCrzuM+y5VwldwFgt371wjv2wOk13IX6i/uCflliiGwiCJmERRWh587gc
	 9eshw0oxvh0UBJ22SP37y+p/IqqE6Okhgf4U5P7qgYz1Gl21Y3lrjQwC468RN1im5dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=72U8IwQG90LcjDLWJFDfQqzlREXg4vPSgzJSwrS5OnM=;
	b=EG3l3h7lVf18h/C13d77Xi/4YIiih54ipSPukNDz+z0E414lFk6JOUMEfsJHq9QP0rMg
	 KSX8nD8mjEjvmDm/Z5j771/qMX6jNtdkLNlUCkv3DM5ED+yVUBF0Yhfm+fMkzuzwmyriz
	 7YQ8EtqLwk0OhBA415xgRrdZ5/F6lfCzrfxcx/g88McoxS4/+ikLfZp+e23+XbcZtCwMC
	 pVTARbpFRt56xvuk+Rb9yCmMq9QlJ7H6GiQmjrSwxookc/OrGv2hyZk2d9bWAqGYcol4y
	 yQHmpdqCC94n+JUq1nZAYPQoOkZVyyFT0lFE29OajfLjsJgMy0F2M/gn/ahfMAXHTnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tarunsahu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IgXA+bw0;
	arc=none smtp.remote-ip=209.85.218.69
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com [209.85.218.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3F7F606A336
	for <iommu@lists.linux.dev>; Wed,  2 Dec 2026 10:00:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3F7F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tarunsahu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IgXA+bw0
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c50b170ec5aso1094626566b.2
        for <iommu@lists.linux.dev>; Wed, 02 Dec 2026 02:00:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796205646; x=1796810446; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=72U8IwQG90LcjDLWJFDfQqzlREXg4vPSgzJSwrS5OnM=;
        b=IgXA+bw0bQKR1/V8k5EQUGBK8ZdJNViauj12bYH7akJRB8NRE2AegFOhIhM61H4oHA
         mkciKsmjr6m85H/lZ+JGOu6DGzmpwu3HZX+dkUO9lkDnd+VmjBpeoJup5jC00fkdlxw+
         TlWD/Djj/EET7nQonbe1ltf8AVTVq90vMeVow4RIpV6Ihk7tPV/l0B4iHkOwflrDjPzf
         w44+UgVHEDvvWHg5auKWrilEiLiXn6JGKdX73RNGEli4udKDqq9Z5m4eeDtldbxKcITq
         pEF46th36d9rL0O2/ipOpxe66FZ9rGcr/xk5m5YTZQfyQnoXACiNo+adLUvy6q03mTlO
         7Z9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205646; x=1796810446;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=72U8IwQG90LcjDLWJFDfQqzlREXg4vPSgzJSwrS5OnM=;
        b=fAWDff7tRZsEId0FNVi4hVUdUI8SxgfZbtC1wtUeS2kRmUjLc73cvEYNAP9FSEQnrN
         TNzvtxapeivybKyRtDBpFnSFDQG9e5HHP2vxGbuhUTdc3BpkVJbGdKxs3hQz/1t6Ii4j
         85SCwckrNG6gvt1I5gnHoDL/4uLH1QcO99i8YRtvIxJXywH1idOS9roT3QpWRL8hzw7S
         b40NnHPkvSBh6jrnwgrIl4pNKw+p0W4fH2wsN8stLWh6F7h9mmL0U3ntfGdr+kV7K/tp
         cr5nfTh2qdpLhepwWEo3sE6QbDUGcNXAMhZRaQ+uvLTvSie5hh+y/l6x8xyM137VhgEX
         +wkQ==
X-Forwarded-Encrypted: i=1; AL+hErF12dvxH9Ys3WzkVyZDrQhZ18aQdRggRbjYskTLz7kgaYP+xbphVZNoh8Z0NZtsRc6JraTVVg==@lists.linux.dev
X-Gm-Message-State: APuU4Z8aPI/5QtjC62oLMVXUBjHvCyAQqu2687r3qGL74daExIAB6v+o
	o5O+pyZncgZTURX/WjXB0jmhrAqKwwHathhu/CDwvYaTcchAnyf8tg3SpZe01IMGq28Ia/LHkMU
	OHDWcXobKUEHkLV/SLQ==
X-Received: from ejde23.prod.google.com ([2002:a17:906:817:b0:c3f:cc01:4b71])
 (user=tarunsahu job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:906:17c9:b0:c46:7ec3:fde7 with SMTP id a640c23a62f3a-c513a8920damr2531560266b.31.1796205645960;
 Wed, 02 Dec 2026 02:00:45 -0800 (PST)
Date: Wed, 02 Dec 2026 10:00:45 +0000
In-Reply-To: <2vxz8q2fwhqj.fsf@kernel.org>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261110050202.529473-1-tarunsahu@google.com> <20261110050202.529473-19-tarunsahu@google.com>
 <2vxz8q2fwhqj.fsf@kernel.org>
Message-ID: <9huzpkvk3stu.fsf@tarunix.c.googlers.com>
Subject: Re: [PATCH v4 18/19] mm: memfd_luo: Add feature header to struct memfd_luo_folio_ser
From: tarunsahu@google.com
To: Pratyush Yadav <pratyush@kernel.org>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, robin.murphy@arm.com, 
	maz@kernel.org, will@kernel.org, David Matlack <dmatlack@google.com>, 
	Alexander Graf <graf@amazon.com>, seanjc@google.com, jgg@nvidia.com, loganodell@google.com, 
	arnd@arndb.de, dwmw2@infradead.org, baolu.lu@linux.intel.com, 
	Bjorn Helgaas <bhelgaas@google.com>, oupton@kernel.org, alex@shazbot.org, 
	gle.com@google.com, pbonzini@redhat.com, 
	Andrew Morton <akpm@linux-foundation.org>, kevin.tian@intel.com, joro@8bytes.org, 
	kvmarm@lists.linux.dev, linux-pci@vger.kernel.org, 
	Pratyush Yadav <pratyush@kernel.org>, kexec@lists.infradead.org, kvm@vger.kernel.org, 
	iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	skhawaja@google.com, sagis@google.com, linux-arch@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Pratyush Yadav <pratyush@kernel.org> writes:

> On Tue, Nov 10 2026, Tarun Sahu wrote:
>
>> Precede each serialized folio entry in the preserved memfd folio array
>> with struct kho_ser_hdr via DECLARE_KHO_SER so future per-folio memfd
>> features can append fields to struct memfd_luo_folio_ser without breaking
>> compatibility between adjacent kernels.
>>
>> Allocate the preserved folio array using kho_ser_size(memfd_luo_folio_ser)
>> per entry and initialize each entry feature header in
>> memfd_luo_preserve_folios(). On the incoming path in
>> memfd_luo_discard_folios() and memfd_luo_retrieve_folios(), validate each
>> entry feature header with kho_ser_validate() and advance between entries
>> using fhdr->size so entries written with a different feature layout are
>> traversed accurately.
>
> No. The flags in each folio entry is a part of memfd's ABI. These flags
> don't have an ABI of their own. If the layout of memfd_luo_folio_ser
> changes, it goes in the memfd_luo_ser flags.
>
> Doubling the memory needed to preserve a memfd is not acceptable.

Based on recent discussion in hypervisor liveupdate meeting, we decided to omit
the kho_ser_hdr for collection entries and we will handle any changes to
their ABI by their parent structure. So for pci_dev_ser changes will be
handled by pci_ser feature header. and similarly memfd_luo_folio_ser
changes will be handled by memfd_luo_ser which is aligning with your
comment above.

I want to discuss on this approach, same I raised here [1]

collection entry that are allocated by kho_block can easily be
deserialized as kho block layer has entry_size that is also handed over
by previous kernel hence the current kernel can deserialize those
entries based on entry_size. There are no problem in this. (even
rollback is safe as well)

Collection entries that are allocated by kho_vmalloc, are part of an
array which resides inside a folio of order (= # of folios * sizeof(memfd_luo_folio_ser)).
During time of deserialization, kho_restore_vmalloc will just give the
array of pages (a folio) that should be deserialized in array of
collection entry which is memfd_luo_folio_ser, direct type cast with +1
in loop will not work as the size of memfd_luo_folio_ser might differ
across kernel. So, Like I suggested to have collection entry size in the
parent structure (folio_ser_entry_size) is acceptable design here?

struct memfd_luo_ser {

       ...
       <kho_vmalloc ptr>
       u64 folio_ser_entry_size;
}

~Tarun

[1]: https://lore.kernel.org/all/9huzmrrbpb7w.fsf@tarunix.c.googlers.com/

>
> [...]
>
> -- 
> Regards,
> Pratyush Yadav
