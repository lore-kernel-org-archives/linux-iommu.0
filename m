Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588327;
	b=afWdPHQxIh3HX0rTlPeIamN02xfPyDp1fYJzosqXY46D0z9ZHV4Odoy3BAgo1D61fDdJ
	 r7jJGNmoIv1CTl2aPy+50K098TJjqSQF+fUKay86jVvX3jSQsetyqNQ5O/z53Vbj7d/BR
	 RN5+bI3SnhAtSUMvikLV83RUPNNwaJH03k6Hk8hfM8MjMV2TjwoEJoftG5sqHsQkhUyxW
	 Xf+KUuEOoC0c9RBfQM9Vy5ZuuNQRnDURA8kXECI1UDEXZcrghngDXVcu6Ek0bB/DkhSYy
	 QKHz8nszd4AlU8RknkuEyYyfSBFe0FR+R8d2/4uZhavXVaNNu43vLUnEyfUvIsw+new==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588327;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=r6qL8zlBpuN4QnRWK99oRNmBMbxlMTUVBF3CeF73qjg=;
	b=uEm2IQCrd16oO0FcEfauGBFQf2c8bIqMiaDwYLbpntzAxzWJU88EvtvWFyVT3vnci4DQ
	 Uvx0eHBr6o2pNbFKuvnpPU9WvYcnuULrCizul1trBXotuBJab9I5ZYKiraZm81VghpmOE
	 FjWS+/ZuixEyrnVx5nlr0Ygidr2Oj4dK7dUY4EKG0GLVK5rgEDoqPKbcM4R9XMPlKXQDy
	 WIQ7lY7ZTeLmTYqIt5zdWcz7aPjMqHCrFri0M3488VgQkKIHykxu9uUegmc141kGygwDr
	 xjaO9fVJGNSvAH+jEAvCAgKTN9Wrjyw78/fLoi7CzChBUIGVh3Mhgz0jxqBu+JaTk8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U47Z7PIg;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A537D606A32D
	for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 10:05:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A537D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U47Z7PIg
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd7ee932ffso47375e9.0
        for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 02:05:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797588325; x=1798193125; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r6qL8zlBpuN4QnRWK99oRNmBMbxlMTUVBF3CeF73qjg=;
        b=U47Z7PIgUymPfk76cFeumPi07CgYrbSfw74AUsCPjdvR2J9uXYjyX9PdCOldPEuiuS
         GWWuycp3XJtlogekNBg1I5pTmLIqfE3Mz+vQmUjZlEl4Q3puInhT2jkaD5jj5okVAiGV
         jhJvrFkNA3GBv1zZpMbEGplWXhishOoN3Bx/QLpYy802z2bZKay6m4HQGQbvlqLeuD9b
         VbDg3tOQmf7mQ5ZUCSFVqSVwJqyMioO5Rfu+vMhMXtQsST6e8oVlBA+25SFbjlgWFFDw
         OhoarhRwpVhFF9mRpuaaxkWJBwQYFkVZVEzD+fhKZ2pMkiIQ8dPmmz9iMAen3nufI1Gd
         Y5VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588325; x=1798193125;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r6qL8zlBpuN4QnRWK99oRNmBMbxlMTUVBF3CeF73qjg=;
        b=gBCYJmfboxpLAYe6gmMsWeDlHobBGQDkTZ3iCFGB/QWfx+3X+nD5spt+78OKcEZyAi
         LOFnROkvXxltLg0T7NppKYaNVJbVuyGg0J7Cy0BPmmIIW4wfgaQItTcgDWXlJHxo7rmL
         SbiFbsIZjTIHg/J7TpGSs3zRtQFIYzHP5oPNodZwbpRVxT5Ydl7mPqtfn3z5R9In0W74
         NPyZW78qjSZipBhT/NG9IRP3tanJpoAx5Px5gYENtujPmwA4eB5UyZ7R4DbLmiT5QBCK
         V+DKj1tSbQIHECPu85zJwOpEU3gNKQ4AE4F9koqt1fRnoQz4sDYzDan9dVP0g1PrNaST
         /xjw==
X-Forwarded-Encrypted: i=1; AL+hErEpXBm/sOnyVq83VmcWi4xgzzvVa2YYiYfbyML6pg7yiJtXngMmwVhsqFy9/+YGrXLU8WaKdg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHRpSpRB/x60w/u8OY0qjRuNLaV7imoK69zvaYlEJOymfvLD0Ep
	9fONzrgNlwjTI4g/jrcmMceZFAJQqq0nq+YinA97e4JqkhYD0j+qaguCImsI4J+hrRIll5CwY7Z
	IUAdo4A==
X-Gm-Gg: AZFdTZfHPAfECBmadX20+AsuOWFWujV5ayzeJYcs9lKL3KDTMc0ibHnfacVRUr7AbY7
	q4eU8xVfR1aS8CGuE8kiDiuT/PgHrNdlevlhzjkDbz6WE2kjnv6PkXV+iUs6zAFxs7fyBLFnkWt
	iLqLmK9IZ8VbRW4kycJi1fF55cPBh3zf6xuFm5QXBUNV2GnWQu00bNEVUq/Ba8NuqwSRhwT2g4m
	KbKz5fqY3gR2IVvzI5cDGjZBV6Wv9OdrOn6Eco9ud/NaxqyMi/AI1SmtA/OmnR87Dvy4aPnifqV
	zURfGKFGdRMEahZBZPVneaYUaNypTsyDIetnk6FU57bAWSm0N+9/wYbeg32XxU1c2DSoqlzdX9f
	DuyyoX7Gzqp/WP+bIAj7tO0JMt8/V2CYO1oL0TkD4uL3CjGuKoximrs6f30gN2OiNfp6ujvks8P
	Bj3Z5ls7bFW/ibMOrieFbOjdNtQrV8Psev6MUnEr2zNNMF4gy4oFaI/OM2zp+fR7kMqXiLENEJg
	6frpWjD6zeLfanYRN+7XgnBkpds+qEIbIrSocvYEla2n1jsXy4If1ysUiKpZfugMNhRKYBDlgPV
	KEUKmdq0IeDNjSHa6s7f4G0gBfHdQnfB3mGgZbUlJPOUGYf2lGPZ0QJsc/aNA8O+efRxTsDiTfP
	a6+7goK4vgYUzqwJc
X-Received: by 2002:a7b:c3d1:0:b0:4bd:9314:c9ce with SMTP id 5b1f17b1804b1-4bda4736efcmr207625e9.21.1797588324266;
        Fri, 18 Dec 2026 02:05:24 -0800 (PST)
Received: from google.com (160.193.189.35.bc.googleusercontent.com. [35.189.193.160])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcaf37sm277918495e9.11.2026.12.18.02.05.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:05:23 -0800 (PST)
Date: Fri, 18 Dec 2026 10:05:19 +0000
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
Message-ID: <ayUFX1F4groYVl2k@google.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <b918d8ba81427a49c83e7176fed99ff222f764da.1796069375.git.nicolinc@nvidia.com>
 <ayLIW_pfXCMyldTX@google.com>
 <ayLb0nMus7Nw6dHx@nvidia.com>
 <ayLpwmTtdOXym2V_@google.com>
 <ayMLTHgvf+ujUe3h@nvidia.com>
 <ayPIwqfWpLVZYClX@google.com>
 <ayQbBpmBdgxUoymV@nvidia.com>
 <ayQyZGV5zezIJVAy@google.com>
 <ayRACzgxSzcBSYUi@nvidia.com>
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
In-Reply-To: <ayRACzgxSzcBSYUi@nvidia.com>

On Thu, Dec 17, 2026 at 12:03:23PM -0800, Nicolin Chen wrote:
> On Thu, Dec 17, 2026 at 07:05:08PM +0000, Mostafa Saleh wrote:
> > On Thu, Dec 17, 2026 at 09:25:26AM -0800, Nicolin Chen wrote:
> > > But one can argue that FW (e.g. DTB) is supposed to describe the
> > > HW accurately, as it's not a "config" to turn on and off certain
> > > features. And the realm SMMU on NVIDIA chip does support CMDQV.
> > > So, such a FW describing CMDQV is accurate.
> > 
> > No, this is not about config vs HW, this is virtualization. The
> > hypervisor provides a virtual platform (with device passthrough in
> > some cases) and the HW description presented must match it, that
> > includes IPA, virtual SID, GSIs and interrupt controller, supported
> > features, CPU topology, etc... and many of those have nothing to do
> > with the real HW.
> 
> Again. The "HW description" is written by VMM. Neither kernel nor
> RMM could control. Letting it probe in the guest kernel does not
> sound safe per CC standard. So, kernel must do something about it.

We both agree that the VMM is not trusted, my argument is that this is
not the kernel's problem and the CoCo environment should ensure the
guest gets a correct view of the virtual topology, for example in pKVM
the guest bootloader (pvmfw) does that, it santizes the device tree
before booting the guest, and any kind of attestation is also done
there and not in Linux drivers.

Linux is not written in a way (and it can't be) to defend against a
malicious device tree/ACPI table, who knows what kind of bizarre
configuration the VMM can create or lead to probing of other features
or devices opening up a massive attack surface in the guest.

Also the /chosen node is in the device tree, which controls a lot of
the kernel policy.

> 
> > For example, KVM hides many CPU features from the VM, or vfio-pci
> > will trap and emulate the config space (vfio_pci_config.c) for the
> > guest and it hides many capabilities (/* not yet */) as PASID, instead
> > of the guest figuring out it is being virtualized and ignoring it
> > from the PCI driver code.
> 
> Both of the examples hide a feature in the device's own registers,
> not in a firmware table. On the other hand, CMDQV isn't detectable
> via any VSMMU register.
> 

This is not about the mechanism, there are not many upstream examples
for the device tree due to the weak support for VFIO-platform. But the
same argument holds: The guest sees the virtual topology and not the
physical one.

Checks as is_realm_world() and arm_smccc_hypervisor_has_uuid() shouldn't
be abused by the guest drivers but this up to Will and Robin decide.

Thanks,
Mostafa

> > > "arm,instdata-override" would end up in the STE in the IPA space
> > > where RMM has the full access so RMM can validate it.
> > 
> > But how would the RMM deal with that, would it ignore the guest or
> > throw an error?
> 
> RMM can and should abort the STE in such case.
> 
> > Anyway, this was just an example, there is still
> > dma-coherent or in the future other bindings can be added that alter
> > driver HW config, and in that case the RMM might not be aware of it.
> 
> And we should be careful with those. Otherwise, how can we ensure
> the CC VM is safe?
> 
> > > CMDQV's MMIO range would not be attested by the RMM since we are
> > > missing the corresponding RSI. And it would be wrong that kernel
> > > carries on with it staying in the shared space. And RMM wouldn't
> > > validate either after that.
> > > 
> > > > We have to assume the firmware description is trusted, otherwise,
> > > 
> > > Robin's remarks on rejecting RMR in realm suggests differently.
> > > 
> > 
> > Robin says that the RMR is a firmware bug and should be rejected
> > loudly which is different from assuming what features the RMM have
> > based on is_realm_world().
> 
> It's not an assumption. But I think you made a good point: maybe
> we should put a rejection instead of a silent skip.
> 
> Thanks
> Nicolin
