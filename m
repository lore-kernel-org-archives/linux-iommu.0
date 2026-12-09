Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828314;
	b=c83UuO70TPp3YAlAwUGo6GBksXez9YLgFrOlLaD7zFndNqdMgB+PH7EjcfZInV+fWjJO
	 ZM+2/mkcymkkXuuMQlpGsZ/RnkKPwXji9zflSVLDh3RzYoYV38LHp7quAVvNmSdSFPND5
	 4aaayogBM5gA8NMH15BLEb7KWHuTUxbWGHDJik0Aoh1NKgWHWSbibC9qI32+HrhAAL3za
	 yrTCd5vUYKjkJIhdOy2lF+RE2qnLwr65SfiRwyYtusnguOhllS4HBuwPFxZfgjrYfvNEQ
	 MTQvXDdQ5r2tAVYXJtbU4Vzpx121vY4DyakDRSGDei4JxA/YKHlcC0RVSHRWXgyL7xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=HyqPFwc4IyArcClY6B0RvuBT8BqueGxSomdofZOzs88=;
	b=UVPD5FwKGjZTBQW/ePK/xkFoDUH7pDo2TBdwrby3LeivN4hZB/DHeQg5QHsGh9DkDzLo
	 Rxe67u9jStUtokhjszWKl6jsyzwUh1VdtHhz5XfNa+E37aYDu9iXrw8u09RO/smFOhLpG
	 hfg9PRr9ueJBk4Ya0Q3XscBX47i4P22kprT2XeJQ87ctqrGcDuwDZNa+4+9Le0jZ84Ovv
	 aZ2vJts/fxjXpRu9q/1+xYW91s6tQflkih7HzYK7d+BEEZICUVnX9vCHEXkSYyp/PJJNo
	 VK/1cEKsC6COPIpQinwsTQHdUhQCg4it088Ojz52WHcHXQTe48SxlhfABRI5SoeaQuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=cDcQs+d4;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AC74606A335
	for <iommu@lists.linux.dev>; Wed,  9 Dec 2026 14:58:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AC74606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=cDcQs+d4
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-9495c633eb5so68148385a.1
        for <iommu@lists.linux.dev>; Wed, 09 Dec 2026 06:58:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796828313; x=1797433113; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HyqPFwc4IyArcClY6B0RvuBT8BqueGxSomdofZOzs88=;
        b=cDcQs+d4qFFVVqf0N/hhNaQWxN1+BnodlUtrmenD6C7wgLuyFYgI7DUvRsgTZIQNjk
         ubpQdl/jUJsTAOjI/0CFBu24sCcMVPtRALuZrC12Wif5Ea8/JY+RhJmfjA9n4YqRlhJW
         tF3Gx2WG/3W27OQEqCHa+MVBMqmbJSLXBXkHg7Kmzo5RUmyc/f4uJTTnYd+6VLsltWI0
         VQCLFUuo0+DjZVDqMSI8ughqSFzGD6RNxX+xCquYhQ6oQoUYzx4DSdClR5Q1pvp9lxsW
         hRlBcRvHYnJ7HeaPpBNQocnH8O6wnYEkhKmJmMWXuizxrXhwuZtEM2xLdg2WZSeWUDPb
         MeoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828313; x=1797433113;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HyqPFwc4IyArcClY6B0RvuBT8BqueGxSomdofZOzs88=;
        b=nXGtzmq7nTKu7lCWHnh1nNXeyCKa445SyoWS6+MUFe/ISyLa4H5/3if0y9gFTmXbtX
         rGdGH6FzjQKgMfPCe9IUp0/kJEVBqM5TKyGa0+800xfdami4wSeT1Bfg8cXjhrsRTCiO
         /OkQwLoj95dBpzn18jIjbaUKGJrBQvpufNWFUQwvdf6DnNP8LtL4YqKRMibeEKLjWojn
         oiuwCw6F7YQCShjhtfZEbeTVKjIrTum8VE6cPmJG9QcXz8LU8xWa9zxWnX2gqteCDSb2
         F43ESYL0Z5s5RCjq5BChi5BtXZ/biEOmqIPTO+WA50ED7BbLF4K0t+bg72KkSld7/iEU
         eYIg==
X-Forwarded-Encrypted: i=1; AL+hErHTtNcaNDwLiqIns7e+XIBs7Q5j1Lqg8zfNVAOWIDksVLf4PcwtnHx/EueLlgVZqZir3i8ckg==@lists.linux.dev
X-Gm-Message-State: APuU4Z/jwubfVdFC2cMaKeatHIiXAs+emG284iRdMQUvCScBgIyFAsph
	bCHvh5XeJv2m0MzhA4vV6No/enmGnVz4awCm7Fu3TrEMxqsBp3kPqhXI/CwDkSaaZNw=
X-Gm-Gg: AZFdTZeyojoLUbBB4fy1OX8HNuPfFeK/4SXHJdoh9EuTRbydpSpn8LAhG85GrT2I66E
	ZYet502zL1MPS0hJzipMg1vE9ITIBNpold+nmlY8bJmYgEoB4KXAVBRolXzyPxHBBzN8MJ2AZse
	29gWLSxcjTmR/s3w7ZravbKAl8fRuCXQ5WVdjHF/tacrFz3xdTpjSv6+xGcflY/OaBtfiAV+dlz
	wwqcsZK8ZTueYsduAtrkyt8h17gGKsu2Qm/BqqeG2lN/vVBAy2KnwHhddF8++sW7sCpZ4lwJ/RO
	xdqVOk1aMbvnXuJNiCA54iOQ01cKmyobx34MppP8mSqXyupkhQstrHj2YZw2OccpAwLltZohTpj
	Zm7gg/yL86b/KfeMAbx5fUBQQxrf4dYw8ro/BdX7h6AjeHI9T4CVllhYoGiVlDszBPuoXPlJyra
	vP6la4NtmCyRzmknWwzg/mn42ks+6bV9jbNCaer9qqmvFvsMYrc9MMHyraHqLu3uVdKEOE4RYRA
	Yb4CIJ3mn+LgQZ9ShoCtDqyrobkgNkf1mZ37UQ6C19J5rjpAQu70xiBl/7Yliig4p/u3TEE9o9A
	60fJa5/w96yZB0A6hC2rwNRL1PtAjIq+tSvSaGQ4lejJaMxrdvNmiO30y+bb9waaPI1TKOxklZ5
	5vC7vFrpMgkNN/ZtAysMzLC/shFnirw==
X-Received: by 2002:a05:620a:2950:b0:939:2d77:d6a8 with SMTP id af79cd13be357-94ac2f0dbc2mr491639185a.34.1796828312805;
        Wed, 09 Dec 2026 06:58:32 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac4472c79sm196551385a.35.2026.12.09.06.58.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:58:32 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xbJ7n-000000077Vf-278w;
	Wed, 09 Dec 2026 10:58:31 -0400
Date: Wed, 9 Dec 2026 10:58:31 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Tian, Kevin" <kevin.tian@intel.com>
Cc: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
	Alex Williamson <alex@shazbot.org>,
	Alexey Kardashevskiy <aik@amd.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Jacob Pan <jacob.pan@linux.microsoft.com>,
	Joerg Roedel <joro@8bytes.org>, Jonathan Cameron <jic23@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Krishna Reddy <vdumpa@nvidia.com>, Lukas Wunner <lukas@wunner.de>,
	Nicolin Chen <nicolinc@nvidia.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Samuel Ortiz <sameo@rivosinc.com>,
	Shameer Kolothum <shameerali.kolothum.thodi@huawei.com>,
	Steven Price <steven.price@arm.com>,
	Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Vasant Hegde <vasant.hegde@amd.com>, Will Deacon <will@kernel.org>,
	Xu Yilun <yilun.xu@linux.intel.com>,
	Ashish Kalra <ashish.kalra@amd.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Jonathan Cameron <jonathan.cameron@huawei.com>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"iommu@lists.linux.dev" <iommu@lists.linux.dev>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
	"linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
	"linux-tegra@vger.kernel.org" <linux-tegra@vger.kernel.org>,
	"patches@lists.linux.dev" <patches@lists.linux.dev>,
	Lu Baolu <baolu.lu@linux.intel.com>
Subject: Re: [PATCH v10 08/18] iommufd: Add a vDEVICE operation ioctl
 framework
Message-ID: <20261209145831.GE1074888@ziepe.ca>
References: <20261125081121.379481-9-aneesh.kumar@kernel.org>
 <SA2PR11MB4844600B28BE9E496F1AE3038C4B2@SA2PR11MB4844.namprd11.prod.outlook.com>
 <yq5a1p7y4w3k.fsf@kernel.org>
 <CO1PR11MB48352BF9E5D80789C08B345F8C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261203160113.GF1074888@ziepe.ca>
 <CO1PR11MB483538DA67A1F219CE2024508C4A2@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261204180444.GK1074888@ziepe.ca>
 <CO1PR11MB4835DF264E9146331CC14A738C572@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261208010423.GS1074888@ziepe.ca>
 <CO1PR11MB483522F605052D97829C26E98C552@CO1PR11MB4835.namprd11.prod.outlook.com>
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
In-Reply-To: <CO1PR11MB483522F605052D97829C26E98C552@CO1PR11MB4835.namprd11.prod.outlook.com>

On Wed, Dec 09, 2026 at 05:21:12AM +0000, Tian, Kevin wrote:

> oh this is about the host side. I wonder whether host pci core etc. should
> be aware of the LOCKED state to prevent inadvertent (not buggy) changes
> to any locked state as such attempt will move the device to ERROR. there
> are so many locked PCI config fields which may be touched in various
> places. I'm not sure it's reliable to rely on the admin to remember not
> doing any operation involving those paths. Having the core to reject
> such attempts would be more failsafe.

Yeah, maybe it would be a nice to have.

I'm not entirely sure how the host will track the locked/run/error
state yet either so we have to see

Jason
