Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507280;
	b=nkazSvgVPyoaDyFxsZPcT2Dc+J7k/lkbe81kz6l1lo3SkAi/Hmcmf3SjqMrg61L1mvee
	 1vPUmDHdepznhNl3hh1/ZA6skj9fgGhNEjgsUhzrbi+LESCkyzllqCuKUHkRDxIrf4cd2
	 WnHm3Krjp1gqmlsYPM3z+2L9k/aZ4HcXJEouxlwHq10UC5mtHt5WuTxnYl40VJCwJ9Sm+
	 UND/MKAautP9cp4OMd9acX+fN9aub6TwhGzmwoCSaeH3/cbSPcayOTmZGx007dqxeJQZT
	 4sFnfEBc9cUeEWh56oxQndZIYJ1Hw5fh6JUKiF8oLqc9DExhcvXSn0UfRsnyADz+Isg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=YYSbYOq/knn8D3KpcizNaNrEnMRaWMXcxVcGDfVl3No=;
	b=kNqDSTp0BlHe7g5LzBHNBxVYPGP4A6oqB3m/j8P7qnWnWc+WW6uF/JuuHrgEaPGxA4aS
	 q8eQI5WScOfHmr/Cqq89vFj/9e335+gkg6qtdBCrja+21WbM0jGh8sWAmCmWDS4pi70dG
	 NyI8xdKhBOve+RDMDQ/0U6+txrrGc5ax029P8KeWQaktxRw2iquHLuRwP6fWfrnfUPPm0
	 zFAmuf+pCXVNjf9DSrljh2hgr8Env5EsPoPMCH1cSWuv2fmT2Qrzz9/qttj95lBZDZrA3
	 wA5wr3w0S9R+YoZKM37u1ehfrl5QoHrlFGQiaYz2i0ZFFeFOQ34FfXrCNuDc4VJaaOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=H5JPyHMM;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC128606A32F
	for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 11:34:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC128606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=H5JPyHMM
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a018493d57so52145e9.0
        for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 03:34:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797507277; x=1798112077; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YYSbYOq/knn8D3KpcizNaNrEnMRaWMXcxVcGDfVl3No=;
        b=H5JPyHMM8XjuOfXDgHPl3mzdEwYheIE7PHgcaZQsz+QzpOA9Csft2u19LOtgm9CEAN
         0jdGY3AHTar830+/eX/Zxqbm3uvY1LkcJUBBwguT8MTnGS4aNWj4NojR8mkqNQHHdklu
         KXZkzXBHWj3pOC+xWeFKgG8S8w8yIO6m4AmSB+srUVnwXXAP8j5WDAVJ+yvfFGGGvP1U
         4hcoibsFIWPdwyOF+k7oWD12g51uC8dJvHPlgGm/W790I/1slxHWRPQS12g/5BlLL76c
         +OYyVQ02G2B5rCzqfAoaWPTC8/6E7GwOTW+pZVxdacFPQh8BrL1fWC1E5waCz/jk8TGv
         56yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797507277; x=1798112077;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YYSbYOq/knn8D3KpcizNaNrEnMRaWMXcxVcGDfVl3No=;
        b=tEbMShnKItQuT4SbYGpKwZTPxHow07TMvj3v5kxws1T0Rmtz78tcqTBsphuA2mYLtk
         x8J2BIgr2EynQ9pdgKdb8SX6A8ykj2QD0wT4RtvdsS97DQvefptBzwZPwNMSeWWncQkW
         w2p61m8YnaC/OX/lV3ZujTYGcgNbjYLMdez15EOXeBctBtmvuDW6xY4OT60uhWrNuVJg
         pM59ZFuDxHwMl2oFfe47w/t6Fp9roe3bPh+TDX2lbHIwBRuB7BkVPsj6j+YNnAfmL6SS
         lg10cCUUV/Tdi71GHpdkCEkfV//FP85OGc/Gjro8ON12Io2HmFxtYOuixb6J1GfGLsMO
         0mBg==
X-Forwarded-Encrypted: i=1; AL+hErG3ooSlAS1MATWct2azI39xQAMHSgQ6Ge7YWInuf/I9A+BNqeGAtMWZ3XWGh1q8xgHGvtXobQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHLRC/ybUyGs3lUtAKwSSTNn8uI7aNwfJvoJ5BbEnOq+4yAjlq/
	T50gTsO6fRPFlUXlFmT5YkEQ1X6KiIx0LOE7sMrgXejpDyvfNmytvozgQRGwZRnySQ==
X-Gm-Gg: AZFdTZdNdacDA+VOwvP1VS1253gLGQ9WH6wKNE4j9hggFMKVWLzaVcm0dL1jrPAW8j7
	WsQF9s3n1ot/Hpr8C9Jr3TEVc3ZboToLxXpln23e8zZywAADKivOW3b3bmuxUgEG9tf0YUfrWIv
	Kv5N8sr0hLxEbgkxb2cFUm7wBco4maRzzzW5bVJZlj3FHoZZ7/n8vN1Vx7cPJhyu8PkJNIy5b2T
	dggAvGtHaJLWxsuo6Gd4/rukoYXS0gJNxenSEpODDQKrUnxYmorA/XT86EJ8mi1s8dLuObhKdmb
	GxiE1lKskUnBkUkPuK5zBilvH76mlSXXgCSGE8FwsAbne4pyrgC//dNlSVZ31t/RN/i+dw/r2j4
	buQDjdM8A1MqFoUchTCBUnW8lqkqPlIKedHioSDPvtXQxPzbPwv5X2OzH/LKpOEHnSsi3y7EHWg
	8LXcnHkZWBPrJoZ1esUMMjbwcGI5fBpz6IW23dHsIJv/OSoDPUAqdnrC0qShU7tbVomGg0cepW2
	ECPlquJhmg1NHNbrYQwei+FFPX5WlohV87iP7w/DnhcBoaHhll0qlzdSBaK6oKkAKbThtUcinBe
	cSgOW7KbmypqXt1t67nI3HknnTBlgWkMKDYhJL7LgYtcu40rXA8dd7+KWdVWvfvERuLxBSF/NP1
	f1ethu5qWjD24Vsvs
X-Received: by 2002:a05:600c:620b:b0:4bd:8010:3945 with SMTP id 5b1f17b1804b1-4bd9eae1594mr190325e9.29.1797507276894;
        Thu, 17 Dec 2026 03:34:36 -0800 (PST)
Received: from google.com (250.192.189.35.bc.googleusercontent.com. [35.189.192.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec1eaea34bsm3780054f8f.21.2026.12.17.03.34.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:34:36 -0800 (PST)
Date: Thu, 17 Dec 2026 11:34:26 +0000
From: Mostafa Saleh <smostafa@google.com>
To: Nicolin Chen <nicolinc@nvidia.com>
Cc: Jason Gunthorpe <jgg@nvidia.com>, joro@8bytes.org,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, rafael@kernel.org,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	aneesh.kumar@kernel.org, Mark Rutland <mark.rutland@arm.com>,
	Pranjal Shrivastava <praan@google.com>,
	linux-kernel@vger.kernel.org, iommu@lists.linux.dev,
	driver-core@lists.linux.dev, Sonang Patel <sonangp@nvidia.com>,
	Ankit Agrawal <ankita@nvidia.com>,
	shameerali.kolothum.thodi@huawei.com
Subject: Re: [PATCH v4 6/6] iommu/arm-smmu-v3: Probe a guest-level Realm
 VSMMU via RSI commands
Message-ID: <ayPIwqfWpLVZYClX@google.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <b918d8ba81427a49c83e7176fed99ff222f764da.1796069375.git.nicolinc@nvidia.com>
 <ayLIW_pfXCMyldTX@google.com>
 <ayLb0nMus7Nw6dHx@nvidia.com>
 <ayLpwmTtdOXym2V_@google.com>
 <ayMLTHgvf+ujUe3h@nvidia.com>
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
In-Reply-To: <ayMLTHgvf+ujUe3h@nvidia.com>

On Wed, Dec 16, 2026 at 02:06:04PM -0800, Nicolin Chen wrote:
> On Wed, Dec 16, 2026 at 07:42:58PM +0000, Mostafa Saleh wrote:
> > On Wed, Dec 16, 2026 at 10:43:30AM -0800, Nicolin Chen wrote:
> > > On Wed, Dec 16, 2026 at 05:20:27PM +0000, Mostafa Saleh wrote:
> > > > On Mon, Nov 30, 2026 at 11:33:58PM -0800, Nicolin Chen wrote:
> > > > > @@ -5545,6 +5547,15 @@ static void tegra_cmdqv_dt_probe(struct device_node *smmu_node,
> > > > >  	struct platform_device *pdev;
> > > > >  	struct device_node *np;
> > > > >  
> > > > > +	/*
> > > > > +	 * A realm can have a CMDQV. But neither the RMM spec nor the firmware
> > > > > +	 * supports the CMDQV yet. So, a realm guest has no way to verify it via
> > > > > +	 * the RMM yet. Thus, its MMIO space cannot be used. Realms only get the
> > > > > +	 * standard SMMU for now.
> > > > > +	 */
> > > > > +	if (is_realm_world())
> > > > > +		return;
> > > > > +
> > > > 
> > > > This seems like the wrong place to have such checks. Shouldn't the RMM
> > > > or the guest bootloader enforce that and not the driver code (i.e
> > > > there is no handle for it and this function will return anyway in the
> > > > next line?)
> > > > 
> > > > For example in pKVM, pvmfw will check the DTB to reject any silly
> > > > configs from the untrusted host.
> > > 
> > > But CMDQV is not a "silly" config. The SMMU HW supports CMDQV in
> > > both T=0 and T=1 world. Rejecting in the firmware would be wrong.
> > > 
> > 
> > By silly I mean inconsistent, if the guest can see a cmdqv, it should
> > be able to use it, otherwise it shouldn't be in the firmware tables.
> > The device tree describes the virtual topology of the guest not the
> > physical one, and then make the guest rely on some heuristics.
> 
> Kernel cannot control VMM, thus shouldn't assume VMM won't do that.

I agree the VMM is not trusted, but the FW must be trusted by the
guest kernel along with the tables it provides.

In normal KVM, that's not a problem as the VMM can corrupt the guest
in many ways as it can access its memory. For CoCo, the model is
different as the VMM is not trusted, the hypervisor/guest bootloader
have to be involved.

> 
> > > > I'd expect that CCA to have something similar or it can attest
> > > > it from RSI?
> > > 
> > > That's the missing piece. RMM spec needs to define the RSI first.
> > > We'll have our CCA team working on this. So, until the kernel can
> > > attest via RSI, it has to avoid enabling the feature like this.
> > 
> > But that's more than just the cmdqv, if the device tree is not trusted,
> > what happens if the VMM adds "arm,instdata-override", or add/remove
> > "dma-coherent"... at some point it becomes hard to reason about the
> > guest correctness.
> > 
> > I am also curious, is there any sort of validation done on the DT/ACPI
> > (for virtual devices, GIC ...) in CCA?
> 
> RMM validates a given IPA window for a vSMMU. So, anything related
> to the vSMMU, so long as it's within that window (e.g. IDR values),
> can be validated by RMM. But CMDQV lives outside the window.
> 
> And note that, in ACPI world, SMMU is described by IORT that has no
> trace of CMDQV at all. Instead, CMDQV is described by DSDT. And the
> kernel probes CMDQV unconditionally (in acpi_smmu_iort_probe_model)
> as there is no way to tell from the SMMU properties in IORT whether
> CMDQV is supported or not.
> 
> Once RMM spec supports CMDQV, kernel can add RSI validation in the
> CMDQV driver and drop that gate accordingly.

But the DSDT is still generated by FW or the VMM in that case, no?

And again this is beyond the cmdqv, will RSI provide a validation
for each firmware property the driver consumes (as
"arm,instdata-override")?
We have to assume the firmware description is trusted, otherwise,
we will need to add such defensive checks everywhere which breaks
the point of virtualization.

Thanks,
Mostafa

> 
> Thanks
> Nicolin
