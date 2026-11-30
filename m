Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796064473;
	b=pYMuoOsunfaUGWe7Q94rOhFiivz8lLuQLgLf1zyin85R5wT/lhsPfonwOYI1MT2pkWnm
	 msW1T6NiEiFYNQDgGIYAMpfS2axfJy9INHo8HI5GxGl3ysOvmR9CJibNYGq+CAB0zqTFh
	 jkKq12nkpyTHmhoGdZDlbUuKzAKNftCnem3uwdbar2i+/w0qyIsFFKieFaiE71GWgkVf/
	 4xmhav64aMHDiX96bat9TFlEfMU+WnJ69Tt0Grnl8Jeg0wwDcCKD8CFrKCt6uuKDOZH72
	 fYqUfRdgzr3Zz/kZWB7ekJptkNkNiG+Mncr/v0SQ/dWCkpHXVMTlvCEa+5IuWtHfCcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796064473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=e8bpa+8l/fAPmAt8/ZWLKZvVa0bnWlwdQGAMdQINVbs=;
	b=gi1BMJFe6q22YVCeX07k+Iyq6Z9oxwy9oumRj4dZaVcnAUO4w5bSf13CtdeXCCRKLHQm
	 GMs3XznZP0NwtVk2uOMuHjobribyVpCevOlG3TiexKaV/hc6kUIkS+n5wnx4xiOobhsWC
	 q27UrH3oPlW4CuuvWJfqSdVaPMsi9xTSf33Gaw8PY3wOBM1TbXQ3X0IWJEw2i82fJVKxF
	 FnjfiuwuHw9ubhIl+OP5BrIiFv9sUUVe3TF3ygp1+Gv0pIkxHdFYq2yziNGGeCsjUimS/
	 YwKehrlW0HFs+qm3XZHJlYDc/MMXnazqRbHlZyAI4EA8JHrCNx8xfFQBh3Q+s6WHCqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FmyS5orM;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D01F2606A31C
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 18:47:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D01F2606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FmyS5orM
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f146d5607aso67685ad.0
        for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 10:47:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796064472; x=1796669272; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e8bpa+8l/fAPmAt8/ZWLKZvVa0bnWlwdQGAMdQINVbs=;
        b=FmyS5orMZOogsOzwe90Io6FuZ5bjYPCNvLheJB+Qen05MXAmPYrCP/azLsJw/1gjmE
         iZbmhrPVHT2xGDw5Q8rWLei1eV/3zrIxQ3jHTMCYydM+UdMW3JQbYTL70rnFpnBf3KIE
         BZWWa42NblagG50x9mJrTbYJzxsQJGP0xdZpheqB5m+5gWhmwLXqVcXceVk3kut8+7b5
         RqIOXAalLcFrHji5NEw0yK1HvYGEn5D1vewV7OGAQ2ZXCAxnhL6LIBNBByKFWvlSIR5d
         oXPrZEHbNZB7I9bMFtapGCcNshQ6NvC1RSsfSMk2+3HilS2WeduBrJwnfyfIK0NYNJhm
         k2Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796064472; x=1796669272;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e8bpa+8l/fAPmAt8/ZWLKZvVa0bnWlwdQGAMdQINVbs=;
        b=dPdeZEOTkRiQE/qI/W8EVe6UeJFaTrpEHSccmzOb7OXKP4H7wOVDFgaZ53w3Px0aow
         E4ClZUgfCpdWEzNTtssS+WrqRn4mE5sLEsTYqjK2HRm03EcMjV1Puu8H70AC1AiuDnPo
         o69Bgp6mfx+/AiFJzzOzZteP+WsETeteRye/jgfzq3Njdyjt0dNaceb+tDuscEDnsbzp
         Bi5iyV6dq3l4FE+txn+e1U2Gt1Z5Fv9pzusUMbUnYJZh/mV0+gm3EaYR8YjQYd6xJbC6
         OA53wJDg9GjJ4z3fCGnfBMO7rj5jZAsdhKct7lMmlOYGTGm17rs0jC0wenyt3eh58mua
         Wyqg==
X-Forwarded-Encrypted: i=1; AL+hErGK/mP1DEXuNhVRAW2PajIBwsBF8u8PH5nlcnZUh+8ByEeM6jULU9187qxSuliyR9fsvRwY4w==@lists.linux.dev
X-Gm-Message-State: APuU4Z+LROZ22oSM4g2/PAse82ql4R1c13qYOVTzrAeUBXCs1ieI03jM
	XE+FzG4bI4WBJpXJ0iqHNWLY6Z93pt1qKKYc2xCPkKYk7sg3PBe47eOrzeL8fuLAPw==
X-Gm-Gg: AZFdTZckMXP+VTKumHSf5gnjSoQ66sSzV79E+LLi3z+6d35o+kIpAIIBAE5M+7HBP12
	T3GKq89AVUSYdXpwrnuLi0wMVWgoVrQ8G98RpPjKs74lafaYTQYfxd4Pjid2iSC5Tp8jDoBQTdV
	LR923rVGsEl/43Vt/IjsDhiFJqi4gHj38cpOaCXCuxWoMBvUZCsk6xcPEO6HHn5MqBOTZ8bwFmN
	1RgZbmY5rOIfFZoB5ivxov3tV8fZYLdiQvfsWxE3+YxHrdd6q2KkRftMPD8wKu57oCzUUQH/2eW
	Jpq35RTi/rg+VzAkV/kDpq0z6T8ZiQHS5C70OXXrXafV7VRSgz/AJaoCe26lQvzjWeBMpP3w2nV
	U7kj9DStnuhvZHwGUZmJPE0TDpIJrAM8CUvBUTEEI6+1CYhcMm4dCHqayNGBG2nwHAio3mOLuVI
	C+mVPtoX382399Gjtqd61GQFUH3LVdKnEeww1PEg3GEqoH9TfbfcUk7/EHs3lGqIVAxZGJOuXT8
	nG7BAaR7Bfy/LuJfVxsiuoeTxq/hnQZhahkA1MAC+8i+fiTzHu7h6kBO94fqO/miCBEBI7Yxr4e
	hCeYqkjGOjVgzm2Fetw+A3HLBz4ds3qEnBXlAqf9Q2za4CO/2DQiP4iSnbodse/36+Y=
X-Received: by 2002:a17:903:350b:b0:2ec:f228:764d with SMTP id d9443c01a7336-2f06670a01emr32661185ad.18.1796064471674;
        Mon, 30 Nov 2026 10:47:51 -0800 (PST)
Received: from google.com (105.211.142.34.bc.googleusercontent.com. [34.142.211.105])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077babfsm18554386b3a.5.2026.11.30.10.47.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:47:50 -0800 (PST)
Date: Mon, 30 Nov 2026 18:47:43 +0000
From: Pranjal Shrivastava <praan@google.com>
To: Samiullah Khawaja <skhawaja@google.com>
Cc: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>,
	Lu Baolu <baolu.lu@linux.intel.com>, Jason Gunthorpe <jgg@ziepe.ca>,
	David Woodhouse <dwmw2@infradead.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Kevin Tian <kevin.tian@intel.com>,
	Alex Williamson <alex@shazbot.org>, Shuah Khan <shuah@kernel.org>,
	iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org, Pratyush Yadav <pratyush@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	David Matlack <dmatlack@google.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Vipin Sharma <vipinsh@google.com>, Ankit Soni <Ankit.Soni@amd.com>,
	Nicolin Chen <nicolinc@nvidia.com>, John Starks <dev@jstarks.net>
Subject: Re: [PATCH v8 02/18] iommu: Implement IOMMU Live update FLB callbacks
Message-ID: <aw3Ezx2TwsQO-Ges@google.com>
References: <20261123044949.3610702-1-skhawaja@google.com>
 <20261123044949.3610702-3-skhawaja@google.com>
 <aw3DAewDOvnhTHmB@google.com>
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
In-Reply-To: <aw3DAewDOvnhTHmB@google.com>

On Mon, Nov 30, 2026 at 06:40:01PM +0000, Pranjal Shrivastava wrote:
> On Mon, Nov 23, 2026 at 04:49:33AM +0000, Samiullah Khawaja wrote:
> > Add liveupdate FLB for IOMMU state preservation. Use KHO preserve memory
> > alloc/free helper functions to allocate memory for the IOMMU Live update
> > FLB object and the serialization structs for device, domain and iommu.
> > 
> > During retrieve, walk through the preserved obj array headers and
> > restore each folio. Also recreate the FLB obj.
> > 
> > +/*
> > + * Restore a set of serialized objects from the previous kernel. The objects
> > + * are read using the size recorded by the previous kernel in their header.
> > + *
> > + * Failure to restore preserved IOMMU state is considered fatal. This is
> > + * because the IOMMU translations for preserved IOMMUs were kept enabled in the
> > + * previous kernel and the preserved devices have their IOMMU domains still
> > + * present. Not being able to restore means that the memory mapped into
> > + * preserved domains might be already corrupted by the preserved devices.
> > + */
> > +static void iommu_ser_set_restore(struct iommu_ser_set *set, u64 head_pa)
> > +{
> > +	size_t entry_size = sizeof(struct iommu_hdr_ser);
> > +
> > +	if (head_pa) {
> > +		struct kho_block_header_ser *block = phys_to_virt(head_pa);
> > +		struct iommu_hdr_ser *hdr = (void *)(block + 1);
> > +
> > +		entry_size = hdr->size;
> > +	}
> > +
> > +	if (entry_size < sizeof(struct iommu_hdr_ser) ||
> > +	    entry_size > KHO_BLOCK_SIZE - sizeof(struct kho_block_header_ser))
> > +		goto err_fatal;
> > +
> 
> With the callers passing sizeof(struct iommu_domain_ser) etc. Or, if
> every layout change is supposed to bump IOMMU_LUO_FLB_VERSION (see the
> comment on the ABI doc below), simply require that entry_size matches
> sizeof() of the struct.
> 

Oops, I lost a part of the comment while trimming, what I meant was:
The lower bound here only guarantees that the common header is
readable, but the users of these sets dereference each entry as the
full iommu_{domain,device,hw}_ser. If the previous kernel recorded a
smaller size, we'd read past the end of each object into the next
entry. Should the lower bound be the size of the struct the set holds,
e.g.:
 
  static void iommu_ser_set_restore(struct iommu_ser_set *set, u64 head_pa,
                    size_t min_size)
  [...]
      if (entry_size < min_size ||
          entry_size > KHO_BLOCK_SIZE - sizeof(struct kho_block_header_ser))
         goto err_fatal;

With the callers passing sizeof(struct iommu_domain_ser) etc.? Or, if
every layout change is supposed to bump IOMMU_LUO_FLB_VERSION, simply
require that entry_size matches sizeof() of the struct.

Thanks,
Praan
