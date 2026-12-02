Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200373;
	b=Spqow6H98JQ36dmIIBmMrgvSdWVdPzLisxWsJcG/eBNZGc12YJwq6ND5rdn6ddXSsVVZ
	 46tf5OByfFyCDd/Gexop91BUe11ajH07iBh5ySRTjYN6LAWr9EwmbKe0vq1SOueWSLUZk
	 KMgnfvVZt/Al6IzB9O8ovYzDThXumFh47Ioq4voP/aGs7celVJwtiitiijK9fnZq7mikP
	 AfXaAeg+Iv7O4eH9ZVxQAYZMzEBk1pM9hpxIwmwG41mu4SvHTKGgkZZpXq23nJUgNbdNW
	 YqM4ADOuv8ThQDrZ55EmDci7MjK1toaabPY94/gqJU+DZZ5IuGPSt3v81w1tCWWVOhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=kpsSYU0K8zEDXvoeBsIeQZieWyIbBMD35jFmVCJ9P6w=;
	b=lFpp6H3VmshlPshOW36/IhMQ3cY35drpAkVH2La0ZF0zOJZfws9+kuaY1JD4POenbI3c
	 8uAtJ/FfqjmGzWkbpzwu4sD7yel2LGh5aKbO6uYRfh/udYmjXPXBwxILq9U5XE/9NQVQT
	 bmT0DLAAZh7uuyCluXhgkhiJc660Qg+QyWl+wJwcVOkUc3qXnaLPIdFcUcNANwbGc7icu
	 4KAwlMl5BrBhETYGp8I7BsUKh/0WZSNEQs+yhPYQ7tg1l7SHQn5xI0dXJ6jembKHDrbsa
	 2XoXkE1K6wk7w1vGQaTsGjCCyGOPiLDD+pikhv1rTqyZAjjpSQJKUNHrVOpdxFSSw+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tarunsahu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UwT0o7ni;
	arc=none smtp.remote-ip=209.85.218.70
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com [209.85.218.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B989606A332
	for <iommu@lists.linux.dev>; Wed,  2 Dec 2026 08:32:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B989606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tarunsahu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UwT0o7ni
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c50547b4992so898112766b.3
        for <iommu@lists.linux.dev>; Wed, 02 Dec 2026 00:32:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796200371; x=1796805171; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kpsSYU0K8zEDXvoeBsIeQZieWyIbBMD35jFmVCJ9P6w=;
        b=UwT0o7niKzlO9+SCWZVPgh1PT1MilKTBfhdyj0WQta/TYhxeuaLfrCT2xTbHinSdIK
         ZP+2CuoMmye2usMZ8l0ty3etxwZHd/D8aS9fPWpltAks0VGMd+GDvgiJY3LG9pqX62Fp
         AWAcH0ZPH5iSinRGX7t4bv/Jc0h3ODtzMeCzBmzohpBNhBooKPxQayMpdX7IkhRD+hMC
         WkbohAw+Ha4avDY+xJ4AcsMQQNpSDAt8Ce0M4clkqo+/i3WV6mSdIbPB6uXo5VcF5Y+m
         JG+l+s2+hWwLkgRrXwKIeVV9y7b2z6nm8jp9/Ih/YoRgn7eUbmZmCsvVdYPuk94pn+/6
         UaDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796200371; x=1796805171;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kpsSYU0K8zEDXvoeBsIeQZieWyIbBMD35jFmVCJ9P6w=;
        b=AJnS8Ut7oETgpGJhPLw/1oe5kBBVRRqwotRoFk7LBWi8SlqI1S6xBBaRkA2SwORUU3
         MWKxJv1v5ZF0pkuV6YU6PT/pSIeg17Ah1MMsgYxE0QcO+wtEy1ntmTZ6SppYWSEQsSb7
         /joBzqcWWxZQyUo5fWJ27hbDr/TqpQs4sX6Bt586DDQ9e3SPrPwi+aOs3Lb/+9bEGbCi
         3Xi+Pbb7tedOebPXOg2xue8JFWXgVYGz/8Uae5/j8iT/ndKfTVPurl+KpComxAS9EATl
         /VXjgSpg75uUkE+uUWQiSFZyoY56Da53+Q6chfKlmtmiMOI5IBmZbSp+hF6XfWoW/k8E
         G6Og==
X-Forwarded-Encrypted: i=1; AL+hErFidRKF+w5rv3T3iq4xc4mzdm1gBbc1jOQSa5Ix/37jitPbE5dyqrX832iTK0ujOY53nzR5VA==@lists.linux.dev
X-Gm-Message-State: APuU4Z/n2zxIb63Gp7Uj0prHBwr5TKg4d75ZzjZn3kpANxOQSu2jl8+/
	DBuqLsaAydSFzjVsjBROVIOWyiM3EYwRwBkrxbgPnRqWjpVXt9F3wSh0GXVuAtQfbbuvpLCLll5
	/caKW6ramGwZJh3jr5Q==
X-Received: from ejq13-n2.prod.google.com ([2002:a17:906:418d:20b0:c50:db6d:bc64])
 (user=tarunsahu job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:907:6ea8:b0:c51:3bde:bfd0 with SMTP id a640c23a62f3a-c513bdec070mr3323425266b.47.1796200370925;
 Wed, 02 Dec 2026 00:32:50 -0800 (PST)
Date: Wed, 02 Dec 2026 08:32:50 +0000
In-Reply-To: <2vxzcxrrwjsv.fsf@kernel.org>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261110050202.529473-1-tarunsahu@google.com> <20261110050202.529473-9-tarunsahu@google.com>
 <DMRP21FATCC0.ARAURXWV85JP@google.com> <9huzse13pxhq.fsf@tarunix.c.googlers.com>
 <2vxzcxrrwjsv.fsf@kernel.org>
Message-ID: <9huzse0g3wwd.fsf@tarunix.c.googlers.com>
Subject: Re: [PATCH v4 08/19] kho: block: Add the feature header to blocks
From: tarunsahu@google.com
To: Pratyush Yadav <pratyush@kernel.org>
Cc: David Matlack <dmatlack@google.com>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Mike Rapoport <rppt@kernel.org>, robin.murphy@arm.com, maz@kernel.org, will@kernel.org, 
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

> On Sat, Nov 14 2026, tarunsahu@google.com wrote:
>
>> "David Matlack" <dmatlack@google.com> writes:
>>
>>> On Tue Nov 10, 2026 at 5:01 AM UTC, Tarun Sahu wrote:
>>>> Precede struct kho_block_header_ser with struct kho_ser_hdr using
>>>> DECLARE_KHO_SER. Each block in a block set starts with struct
>>>> kho_ser_hdr followed by struct kho_block_header_ser. Serialized entries
>>>> start immediately after the header payload at offset fhdr->size.
>>>
>>> This adds a feature header to every block in the set, but the layout it
>>> describes is a property of the whole set: all blocks are written by the
>>> same kernel with the same header.
>>>
>>> Blocks are only ever added and removed at the tail, so the head block
>>> is stable for the lifetime of the set. I'd put a single set-wide
>>> header in the first block only, e.g. a struct kho_block_set_ser with
>>> its own feature header, and keep the per-block header to next and
>>> count.
>>>
>>> entry_size (added in patch 2) is another set-wide property that belongs
>>> there. All blocks in a set have the same entry size, so recording it in
>>> every block is redundant, and restore has to check that the copies
>>> agree.
>>>
>>
>> Yes, adding a ser_hdr to each block_header is unnecessary and also cause
>> 8 bytes to get added to every block. This can be solved like you said by
>> adding it only to the first block. But this will make number of entries
>> in block[0] to be less than blocks 1..N. I am not sure if that is
>> acceptable but if it can be then we can avoid adding ser_hdr to each
>> block. Same for entry_size which can be moved to the first block only
>> like you suggested part of struct kho_block_set_ser.
>
> I think it is simpler to do as kho_vmalloc does and just have a separate
> out-of-band structure to hold all the metadata.


Right, I will implement this in v5. Thanks
>
> [...]
>
> -- 
> Regards,
> Pratyush Yadav
