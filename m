Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248286;
	b=iWxqv8QtXgTOkb8vcMHcuiw+9aOq/yxUUwLJ8EJXjsho7jV6l5WV+8ICHIe5dYpFg+3e
	 BA1J2Ownx+a4k4qWxvibXP73i2ygK8uHnz4W9bRiaEPBtC9Ld7MmjMUKXGbhgjozPu2lW
	 CugDTISM5J0+64aAeBYWcQBMqKUxDdz+WAwf14xFp3rByHbyJirUkLKirEzfhTu4nsxP1
	 PscAaGhh7A0JP3UbgX0GHthjdlYXgjI9R/tsyKlVPxSGPGIPnH9p4War3h39SLpvEgv2g
	 M08mnPRojI8wc2tFmf4N/3AR3Zxqe7GgbjxNuoTC7BypD7RAeW9/vKMtRwhE8F9+EFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ma48dMdhkRWW+FQMbcHvkREyOFTClTyycfOyvvhoqus=;
	b=BShH/LiK/3AMZ1P6Buq1Q0t6MUFvfvNcArPXXmIITb9oODLi/zL65dArUZAAUm/0c3SS
	 zr1SWe5MYk93bipHKpHIOIFKuLocZn9+NinIdSrmAwZQHGAM7jf4Emn/huTdA9Z5lZun8
	 OdNEnvpWEP5Jk4Cw8kSTLm3DyljM7QnxrtLR78yF68P09/i0LRYm6VA/kANunwPFJqBWW
	 IAZIhtL3+CrqbBZxUqFbHOhzgJ/R8Beq1bPSGJ3py2YuC+s2Hl7DJvxJ5SCINP1F/DXvy
	 jC2zAesw5Q/7usQaqsInHenQBYO+icKtMNgIzEebq5w/fWGJ8jL/1x09zIZ0LdQ6wPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DG8hTDqW;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FC48606A333
	for <iommu@lists.linux.dev>; Wed,  2 Dec 2026 21:51:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FC48606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DG8hTDqW
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so7095ad.1
        for <iommu@lists.linux.dev>; Wed, 02 Dec 2026 13:51:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796248285; x=1796853085; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ma48dMdhkRWW+FQMbcHvkREyOFTClTyycfOyvvhoqus=;
        b=DG8hTDqW/h8t0i7+vHZPRUZ1+Hfzv/7nN9PsH3m40UWIt+tXUJbjRI3kVryZOHW0r9
         aFqimbCCtdmfzEaEGmEYdRVeatre/odb7XFErruYSq6/V52LMTmpULFXrD2+2QWROslt
         5Ak+zjF9+t4h2aa8dBcsfTd2QZgyBFW1wJzqbhE2EKpLlUg7aGpJVWx222YPSplDdRF6
         kn5oix8lu/FU/biJoAuM/6npj8cfC86b1+fKVVHRlyqu5jwRwKxpfOdSANyc2pTi25vh
         r6tStactkgZPaw5t8rgknYjAtPkpWZj9UN6Dsqo9AmXuNvXHI3S0gg5BBGjZ3rTD0RXV
         EfWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796248285; x=1796853085;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ma48dMdhkRWW+FQMbcHvkREyOFTClTyycfOyvvhoqus=;
        b=YikvXDRLlU/O4LWYKZW4MI9bp1CR7nyZF5YXLbRx5vw2WMhLn3d2A0gYZnAtql0+sR
         UXOnD3oxAlhIOSj6KShD+zRS5luyZHWIu2HV3aUxhe7hXhzoCS5er/6ck7HspluDMQ6h
         kD+qE417pi7WlUKgo3+oQa2Hc+Gq83fa8ti6WPp9Jg5cWRyw11GyL2zA5nhkqDmnRpfg
         621+Oqc8CuTxKtTwc+CgbINzLOBoqPzGQ2WTCWP6mItYPW74J0c8qD0P0DIws6suw7qB
         NDO9I8C4K7++9s/J6es8TYTY7SmdXlPYMpX3FCryCUSAdftwHFH2BcVZCHcGlXcllbiJ
         brzg==
X-Forwarded-Encrypted: i=1; AL+hErERfhkM9OcRlTyaM9/H8lofNVk0I71clmJzpcszDeh/ZDjAmrFoQaV+RvegRnE79aBD0gCk8A==@lists.linux.dev
X-Gm-Message-State: APuU4Z+7gPh0/S5yNMVMu7x/BK5kQ/RRnHXxAtH8jFr0n9vkIJSXua6H
	QZY9fuKfQso3hAwWkBuJ9Mul2cGdwg5kDzQdfvqkN1KfpJrO5M9TRu6dWpZ10Lu7cA==
X-Gm-Gg: AZFdTZe7sM1aBrSF2dyvabFYXBCSUl7z13oNiuTTHAwyMPTH6vKjPPV2Qm0nSoIL/SZ
	C8dnDRtMzDzZMGRSPvstPI9NLT682NBjCSyZEbcZMeHcsxwZNC1owKXlnqMPhklecE/wPz8nrwC
	avgmVybWn+NJfbO+gyovfiAkdpXWMSEIn5rUVA/KgPNtmaZP7batQLuAlexV1Cv525bW2zh3Vl4
	2Pq5h18AiaWBW7kFO52Pj/DJ2jKtjvAsT7y0Ols7ELPeHN0j0z/ia/EJhQl/aof4NAzhkxEcJYk
	cS0ynBBczxO2p8N4UaPClSCSBgUmwRVJMsf3v9bPS1DaWUVnLHec3dY1Zj6ha/TjeY1yFQqB7ES
	xVrwO3EIyFLee4lOypIw89Pg7Ti+08T5nVFKKl2xQMq1dvhRPfnG5XXhsl0ClzvAwux5XiuINgg
	WJ4cdUe8jXLEMGdQEhC81mDI4s/GZtyXzUv15qRPOY5DOAaxfiPctG+k+PLiQOnACrDON13Aslw
	7FeBzDKVvQF3HIAtfbTpWHTxSdCSqQgR05FGZrO6+4+vNWGGjftj2tJHomjiG9sQ2MsIUS1EinN
	Cd2/2xyVq3PZwnDhIy5n/uWoEeAM5SIzdJuKtxvgLaryKeybS4aAyRFaSjn9ZQ6IYP5kh86qYmE
	bqJDDum3dxhjx5ZtzYhTm
X-Received: by 2002:a17:902:ef47:b0:2ec:f228:764d with SMTP id d9443c01a7336-2f1972a1ae7mr138965ad.18.1796248284755;
        Wed, 02 Dec 2026 13:51:24 -0800 (PST)
Received: from google.com (25.75.145.34.bc.googleusercontent.com. [34.145.75.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285c228sm22425436b3a.10.2026.12.02.13.51.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:51:23 -0800 (PST)
Date: Wed, 2 Dec 2026 21:51:21 +0000
From: Samiullah Khawaja <skhawaja@google.com>
To: Dongli Zhang <dongli.zhang@oracle.com>
Cc: David Woodhouse <dwmw2@infradead.org>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Lu Baolu <baolu.lu@linux.intel.com>, Will Deacon <will@kernel.org>, Joerg Roedel <joro@8bytes.org>, 
	Ankit Soni <Ankit.Soni@amd.com>, Robin Murphy <robin.murphy@arm.com>, 
	Kevin Tian <kevin.tian@intel.com>, Alex Williamson <alex@shazbot.org>, 
	Shuah Khan <shuah@kernel.org>, iommu@lists.linux.dev, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, Pratyush Yadav <pratyush@kernel.org>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, David Matlack <dmatlack@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Pranjal Shrivastava <praan@google.com>, 
	Vipin Sharma <vipinsh@google.com>, Nicolin Chen <nicolinc@nvidia.com>, 
	John Starks <dev@jstarks.net>
Subject: Re: [PATCH v8 04/18] iommupt: Implement preserve/unpreserve/restore
 callbacks
Message-ID: <axCRQUmx4Y1_g88s@google.com>
References: <20261123044949.3610702-1-skhawaja@google.com>
 <20261123044949.3610702-5-skhawaja@google.com>
 <7bbf2c5f-b938-4ab7-ac9b-2d2e8726488f@oracle.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <7bbf2c5f-b938-4ab7-ac9b-2d2e8726488f@oracle.com>

On Mon, Nov 30, 2026 at 09:06:10AM -0800, Dongli Zhang wrote:
>
>
>On Sun, Nov 22, 2026 8:49:35PM -0800, Samiullah Khawaja wrote:
>> Add iommupt ops for preservation, unpreservation and restoration of iommu
>> page tables for liveupdate. Use the existing page walker to preserve the
>> ioptdesc of the top_table and the lower tables.
>>
>> Preserve top_level, VASZ and FEAT Sign Extended to restore the domain in
>> the next kernel. On restore, the domain has only the preserved features
>> enabled and all the other features are zeroed. This is ok since the
>> restored domain is made immutable and can only be freed. A kunit test is
>
>Can I ask a basic design question?
>
>Would you mind helping me confirm that the plan is not to reuse the preserved
>DMA tables long term after kexec?
>
>So the DMA tables are preserved and used during kexec and until the new DMA
>tables are available?

Yes this is correct.
>
>Based on the LPC 2025 talk, can I assume the plan is not to reuse the old DMA
>tables long term, but to put more effort into replacing them quickly?
>
>https://lpc.events/event/19/contributions/2046/
>
>Taking a VM as an example, that means the below?
>
>1. Preserve the old tables.
>2. Run kexec.
>3. Use the old tables until the new VM is set up.
>4. Build the new tables.
>5. Quickly switch to the new tables.

Yes the steps you mentioned are correct. I sent out an RFC for replacing
these tables in a hitless way:
https://lore.kernel.org/all/20260925011308.3381953-1-skhawaja@google.com/

Thanks,
Sami

