Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534315;
	b=S+NSze9ioE9uvoC6xPpCzitCAuy0dAvVGQA5tkX+m0rO8dpjbV6BlT9+9Y+qEiM8shwU
	 /Ni2RWnCedRHZslfzvfuQwzUU94kb/uNNOyVBUUDWBQ+DqF+NKQUwOVKr/SjBFb3NNxTv
	 pHag9MwAWLsFsm67ggzey4vneHmDe7GobTLZQtHkip4Y0pec9uw8TNRM5SibzIoaopE87
	 AHFaKPC64RW8b6+FPeX2tESk3wMhedst+AMypQ9GyXiYYO6Ya9zFtYksVPrwsFVtNzB0c
	 1g5NMoFM/79QZJgYhjAWFniGiNdXrJheuconusxFzy1nk6Setz3w+NOiMmLAyOoD0ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534315;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=A8EzpFKvVbZb4ZIYA8ilCSx628hhDJ1iFe9x4YMt2BE=;
	b=Idwmy7jBjFdOU8nPKarRWr6Lj6WGNAGdU5fCVGbov8zhKpYxJzGf5Vx3/AYGjDFiLYEN
	 8XYqLOUxjlzPrHrQDIbeB3mmyVt10YEdQ86CxRjM8bNedLAFtZpv7htzUulSqg+8gSjkt
	 ARLjdoW7wtmdvUedR7Ek41T9Zr7HdX44psMsgPkz3lZIlWXq2KzXjJ5sofbTPsK29bBeG
	 m49sIovcQMUttumCmzkVE0K4d6jVyR0ix//75zhcQokVbk9S7EUrMqaKvip0BCZ3YvVjd
	 ucWIyoAYwIR7RAyKVo60qJ92vpIqmG42aXYFHls0GGI6hBUw7FhZXqnb84gMTocmtOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TYnVGQjE;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6081D606A323
	for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 19:05:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6081D606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TYnVGQjE
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a018493d57so15565e9.0
        for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 11:05:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797534314; x=1798139114; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=A8EzpFKvVbZb4ZIYA8ilCSx628hhDJ1iFe9x4YMt2BE=;
        b=TYnVGQjEs9ZhOTEDg1QbHml+5UUULm3qrbZw4HLs0tN6lUTCz9KGSTcinLncklQl/Q
         vIEFb0JnrAiq22opDdSEepEOm5yottlZd7il0L5TGIAyU4+1agw2Y0zOWNWtV47gTOiv
         kaSDJxxlYlaK8mnZiUPbj434N/pJteLpBwfTfm3cyvJoZZw1XoQyFTXtc1QgdJuSse/Y
         5Ky9vt2XqpNR1xsZJPelf6cwKa4evzaPFSiDxgU13+Aq+wQiiezJMFPlmZHOf3G03f5v
         d/K/AhbOl6iUtTzNNlorzP7oSd0wi48PHJDcNunGU1zUIBJKsbQLrtwZvJ0cUqoeErCM
         0cuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534314; x=1798139114;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A8EzpFKvVbZb4ZIYA8ilCSx628hhDJ1iFe9x4YMt2BE=;
        b=f2rOHztj9AKiMku0bmVVGZJPHrvzUhh6GyU63ziOpoPXybnhpQzYhR876I2ODxaCMj
         RExKU0KKWJXDJX+NbMmb1v68re0PedNPo/N5bo+JVpvPk4+NkmctcMDUTHlggl+OnEOe
         jqnqI0xAgB0YlRSq12TOoaVr563X39iqkQ9gTVwnJCQiGkbK+W4HVYQCiD5tjvP7OibY
         1YbnO/g3nfXkyDci3AG9gTINBNIv/jut16RWicQuLS3vXRav+v8sqqE8txzA652/bH7P
         i/jWK48IeFXL5BwqSEORdfo1tyQYm26/3cwLKadpTgF3+Ej33EKwzwkQK5rvU35zW2wc
         amDA==
X-Forwarded-Encrypted: i=1; AL+hErGXSxDkiAhBV8LvtzBjWABLQo+94dX1cMnh/iSwuz193WUj2viAVUSgeBD+eUb6++UD/vP/qg==@lists.linux.dev
X-Gm-Message-State: AB4q+uEnMN+IYNXIDoUhYx8/BzLEn1O40z/p/sk2HQRd6JnwC3eb+r35
	gjNUriL/jtQxTiU7wfx6UfMjh1SyWnBiwU8wDz75sQRlI2l6RaVxZzTuKcd6qmKKSg==
X-Gm-Gg: AZFdTZfi2PHrk50OANMQ/itHrKqe6gcOenH5G258ikmriqvZAWmzi1lasuriVpSUtab
	K1DC/DXWPol2f0vnmUSBLhnIPwBetrqbTczyGR/tg6+47eanCqIaB3Lvz7wY4fxUcXmqWRdMGOL
	Xblr+421A7fRbPQCTr+5D8Zm4rJHaRgFqFp9u4MHybc+qwzepTS3iGZqMM4h/68MM6coTT7482m
	5t3Wc4rxZiDl/o8oYs5RGFJVtGBZEfO9oCoaztVFBzqXC27Bi0xSnwbJOkSZYObzRL09ifo0Qhc
	Vgs39a4zTBcaukIDJc9hxxyRGt3bt0n6GZTswgUiJGhOB0AxXEqqvRU/p8CCfHE4YSyW+GfxbsA
	xMTujdZ3fTpNVf2dufU/5Oiw6v9j8QhcRHNDn18Wa3DMqe1/uBJueRmw/aPGey5Ch2RPlBM4A2t
	A/RiAbOfzK8LofwKEpbs2KanHAa/a8QQ+1xQ44HBEicp7HnGsGZQ0LUAx5FwFJ6ei+DyoEsvtrF
	al8zFkv3xxWIXevX/3R9H4LZCDx+EucK0nerI/UOXYjpuRgokIkrLztTfu5Y8QHjyKRhi/sjlBX
	GJDI77oz8LUkcrzNBbBNxI/L6HdEm0Y3N/qH5fksUkOoD9b+W9f7/c6tGDeOOC9C8XrgUoGfEHf
	7gesnKlRjOCD1BRoB
X-Received: by 2002:a05:600c:c088:b0:4bb:eb00:e0ea with SMTP id 5b1f17b1804b1-4bda485b11amr12995e9.22.1797534313247;
        Thu, 17 Dec 2026 11:05:13 -0800 (PST)
Received: from google.com (160.193.189.35.bc.googleusercontent.com. [35.189.193.160])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm222199055e9.0.2026.12.17.11.05.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:05:12 -0800 (PST)
Date: Thu, 17 Dec 2026 19:05:08 +0000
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
Message-ID: <ayQyZGV5zezIJVAy@google.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <b918d8ba81427a49c83e7176fed99ff222f764da.1796069375.git.nicolinc@nvidia.com>
 <ayLIW_pfXCMyldTX@google.com>
 <ayLb0nMus7Nw6dHx@nvidia.com>
 <ayLpwmTtdOXym2V_@google.com>
 <ayMLTHgvf+ujUe3h@nvidia.com>
 <ayPIwqfWpLVZYClX@google.com>
 <ayQbBpmBdgxUoymV@nvidia.com>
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
In-Reply-To: <ayQbBpmBdgxUoymV@nvidia.com>

On Thu, Dec 17, 2026 at 09:25:26AM -0800, Nicolin Chen wrote:
> On Thu, Dec 17, 2026 at 11:34:26AM +0000, Mostafa Saleh wrote:
> > I agree the VMM is not trusted, but the FW must be trusted by the
> > guest kernel along with the tables it provides.
> > 
> > In normal KVM, that's not a problem as the VMM can corrupt the guest
> > in many ways as it can access its memory. For CoCo, the model is
> > different as the VMM is not trusted, the hypervisor/guest bootloader
> > have to be involved.
> 
> I agree on the your point at VMM.
> 
> But one can argue that FW (e.g. DTB) is supposed to describe the
> HW accurately, as it's not a "config" to turn on and off certain
> features. And the realm SMMU on NVIDIA chip does support CMDQV.
> So, such a FW describing CMDQV is accurate.

No, this is not about config vs HW, this is virtualization. The
hypervisor provides a virtual platform (with device passthrough in
some cases) and the HW description presented must match it, that
includes IPA, virtual SID, GSIs and interrupt controller, supported
features, CPU topology, etc... and many of those have nothing to do
with the real HW.

For example, KVM hides many CPU features from the VM, or vfio-pci
will trap and emulate the config space (vfio_pci_config.c) for the
guest and it hides many capabilities (/* not yet */) as PASID, instead
of the guest figuring out it is being virtualized and ignoring it
from the PCI driver code.

> 
> Instead, it's kernel's job to attest the HW. Since kernel hasn't
> got a way to attest it via RSI, disabling it in the runtime is a
> reasonable way.
> 
> > But the DSDT is still generated by FW or the VMM in that case, no?
> > 
> > And again this is beyond the cmdqv, will RSI provide a validation
> > for each firmware property the driver consumes (as
> > "arm,instdata-override")?
> 
> It's not really "beyond" because they are very different:
> 
> "arm,instdata-override" would end up in the STE in the IPA space
> where RMM has the full access so RMM can validate it.

But how would the RMM deal with that, would it ignore the guest or
throw an error? Anyway, this was just an example, there is still
dma-coherent or in the future other bindings can be added that alter
driver HW config, and in that case the RMM might not be aware of it.

> 
> CMDQV's MMIO range would not be attested by the RMM since we are
> missing the corresponding RSI. And it would be wrong that kernel
> carries on with it staying in the shared space. And RMM wouldn't
> validate either after that.
> 
> > We have to assume the firmware description is trusted, otherwise,
> 
> Robin's remarks on rejecting RMR in realm suggests differently.
> 

Robin says that the RMR is a firmware bug and should be rejected
loudly which is different from assuming what features the RMM have
based on is_realm_world().

Thanks,
Mostafa

> > we will need to add such defensive checks everywhere which breaks
> > the point of virtualization.
> 
> I think that check is needed where FW could open a path that the
> RMM can't see.
> 
> Thanks
> Nicolin
