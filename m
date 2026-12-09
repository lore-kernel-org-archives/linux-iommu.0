Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829899;
	b=kRXTx2UWceFPp2Ov0TAp8fEBDMako7KOy0l++CdwQJrvlUpSV4jZ6YHlDNU4k69vTKpQ
	 HPXOwnJwGkZw47KmyNaofF+/CGs6lalL+jTeX8//TlZstveGOPk8XixewIdhjrCDODCoH
	 5EriFXUCHgG0nZ7W/yIoJsTJuEajGAusov7R8CwAm1Pvxha7jnCVpR1uN24fbH7NQl7IT
	 lm8TDVnKT6JhFVrR9wSZzqIwnHzd6l+0Ys384WK9CsiGQqqA+kMRR4Qp6+eHyPXzwvgiK
	 wWYhVhK0/aVEIk6XGdMP5uqKXjyBYp2bv/AJUmyVV9QJIA0exTvrCOeXz2jYuUIOrQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=yAF/7HfoK3FRIdQro44RFk6Kt52szgU5hmXkHazntXA=;
	b=RIk8E4xBcNFHtLHRQR8XsQ0e1SBlbQ0S/fpgE8ruPm4UBq6SJGCAc2rv3bTcWSnS2FCA
	 6pVyPy7QGusWThw+1s8q80ZX4BqWT5iL9+X5vOc76F3thaMguD7Arvvm51AKwshfA/DqF
	 nOVAeJSW8+pSFs1shwS158WV8tXnHlU6eANEAqtC3sm2xE1OHkWD1O2rQnRHgv28K+eMZ
	 wH07VVVhdXC02gchosv8T8QTpOLYvifwXFfT8lyFsBM1HkB8jrXhpo8PgEJxzZsZUKO8L
	 HJfSm6v1CQUPmDqHUBdAGt9wdL1aysMn4sp1OfP3gWjs4DjqdujM3TVzYfSTOuhedhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=pLkBSuBL;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 279D2606A6BD
	for <iommu@lists.linux.dev>; Wed,  9 Dec 2026 15:24:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 279D2606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=pLkBSuBL
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-93f20c3aaa5so99883685a.2
        for <iommu@lists.linux.dev>; Wed, 09 Dec 2026 07:24:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796829898; x=1797434698; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yAF/7HfoK3FRIdQro44RFk6Kt52szgU5hmXkHazntXA=;
        b=pLkBSuBLyNclzeyhQ37ydUn4UR0rPYuVsxr3ejSSilhA8NEMlwbRUZmelEMeHiNaFQ
         hrINd5iPbVQXsplvuIcQxCoLg/EFF0hDttc+v6xyzj6vPVv9c27DSsZDXGryT3RlxVkD
         zBWx00pgMMeq7zReeF9Ak4n4iZDkj9QiYuP7i76vCK8N2K5l+S62Oekzx9qe+hK0PMHJ
         tZTI/PWmtJ04zrRfg47yLKMDprNn2jVATCr7pzLzibA9Dlol7mbSMaTuXwWCvHEqEYqv
         v8eLOMTahtNHkdmaXKOcgETVVIZJBTFZj1exysUPjDdJqkhrQwJGmsZlR41HIar9P6zL
         3nFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829898; x=1797434698;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yAF/7HfoK3FRIdQro44RFk6Kt52szgU5hmXkHazntXA=;
        b=21BkyFhnWbRZZOIhaIMZSdDy+rfZ8bNHVmZYrjTyn0SxnNKqeGhEmFKsj7e3ftdItJ
         341DvP98V2FUMh6fi5lhYkOw4Bg81yc7VSbagXG1PkvPiNCATyTTZHDuB8DytYH+qizO
         8Xz6DXoeSIto3nj26i4McboRumKU1gz2wWlBgwmd6f7zzDRdxozZn5cpE7KDQ0cz95IM
         EXABmAj+GymcQ4W7MW+BZy7e+AgatyEhF/JSINQRdWxl2l/670Jh8QPwMn1mKCODUb87
         RsH6z5RXZogTixJvHyCtCqwY1IkN8+X2yYO83JQCNfxVPacwOvR+CnG5CztcU5nc+x/l
         zebg==
X-Forwarded-Encrypted: i=1; AL+hErEPetd2JlzsxUZdgOYHjEVOGogzPL9dKaYks48zSMDzFqnXjk6NyEGQrXOp2uapRS0Zx1lP0g==@lists.linux.dev
X-Gm-Message-State: APuU4Z9MlSE2VAMnuNtYKEkV/tzT6n4oLTvvZOgpMWYdm1+427acsyp3
	6XKgFmeeeg8IbTRBrjFf06J/fWz1Jn4zzduvk+JXWcWHM0eHdedoHE0+OKoQRCxHdIA=
X-Gm-Gg: AZFdTZdyhSehLWJFBGwN9cHfnSANsiUz9eHG1iMwMogmkgcNf+pI+ghKtiZv3BEXrc+
	8QwYULbe1S3eUcZLUkkuQs5ZELc02TLMnEm2CBBQm8RBH5o0uDknFbaesBoeUTHQCEjRjVygSrd
	62SlaKfwvYhoYa9+8NpdITD3Vr7hYorTHy9lWRf10Qkfr2gEGNYEBHhPx5Ltv+ZEZ22PfxrjtvJ
	1X9hxJQTE5MgUXwIcMinMC3LvMGSCh/dhuYmiWkfsn05/jO1uEew9c2Z4xKk1vCGFJSrxFAX9Ey
	kpncP3UINeb9Zu9f0K99wF7mTBitBsA2c4DCoeCkP9M9QbOYtqbpQMtg680Xye5BX3Z3+6CGIHa
	nYT7lo1b2PJ7USjCBs73qll15Dn4a/g4z8V1eDgKtJdXR0sheFp8Knt3gjE6UeNLtYbVwODyT9z
	PJTnilrblBQFPJ69kdWh8pucjkaR3b4VvYTjxU/NU0aEZOOmvs0nNLRHebM4N/pV/2RBfpLsBzU
	cYyKSIDhb0dRTTSLJFBSSglaGOityrCnXLuOv+daukTo/jH2eNNTKTHbiE2TIFptcvnGEbi68Nz
	qhRAugGCufeQ1cOmh7gnO8f6/UXF6IdBPXRNXSt083350b/8bKjrrUwDkTQEbIKX82vA3SOOGDk
	UC6HC9owL
X-Received: by 2002:a05:620a:29cf:b0:94a:889:5a33 with SMTP id af79cd13be357-94ac2d3e5a0mr563016385a.30.1796829898111;
        Wed, 09 Dec 2026 07:24:58 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac44773a5sm200873285a.40.2026.12.09.07.24.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:24:57 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xbJXN-00000007B3C-02dA;
	Wed, 09 Dec 2026 11:24:57 -0400
Date: Wed, 9 Dec 2026 11:24:56 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Tian, Kevin" <kevin.tian@intel.com>
Cc: Jacob Pan <jacob.pan@linux.microsoft.com>,
	"Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
	Alex Williamson <alex@shazbot.org>,
	Alexey Kardashevskiy <aik@amd.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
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
	"patches@lists.linux.dev" <patches@lists.linux.dev>
Subject: Re: [PATCH v10 14/18] iommufd/viommu: Identify physical IOMMU
 backing with a tag
Message-ID: <20261209152456.GF1074888@ziepe.ca>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-15-aneesh.kumar@kernel.org>
 <CO1PR11MB4835458425AAF082CFFBAFF68C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261203155422.GE1074888@ziepe.ca>
 <CO1PR11MB4835B828576D75D3BB1E62CA8C4A2@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261204162855.00002cfc@linux.microsoft.com>
 <CO1PR11MB4835C3DEAC79712FD58A09958C572@CO1PR11MB4835.namprd11.prod.outlook.com>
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
In-Reply-To: <CO1PR11MB4835C3DEAC79712FD58A09958C572@CO1PR11MB4835.namprd11.prod.outlook.com>

On Mon, Dec 07, 2026 at 05:49:14AM +0000, Tian, Kevin wrote:
> > I think mshv/pkvm use case of viommu may present a subtle exception
> > here.
> > 
> > In case of attaching device to a VM with hypervisor owned S2, it is mshv
> > or pkvm that owns the pIOMMU, so host IOMMUFD has no visibility into the
> > mapping of 1:1 mapping. As we discussed earlier [1], we could fish the
> > viommu ops from partition vm file. viommu is per VM[2]. So in this case,
> > the iommu_dev is synthetic, does not represent a physical slice of the
> > hw iommu.
> > 
> > I think this restriction "device->iommu_dev == viommu->iommu_dev" still
> > works for mshv but just wanted to see if there are things I missed.
> 
> yeah mshv could still fake a per-vm iommu_dev to ease it. I guess having
> a valid iommu_dev pointer may be helpful in other cases, but no concrete
> example now...

There is HW where mshv cannot hide the per-iommu differences. Unless
you fully give up on guest command queue.

So you need *some* way to create viommu objects linked to specific HW
resources that encompass specific sets of struct devices.

And userspace has to discover this so it can create the right
groupings.

You are probably right that a fake iommu driver per grouping is the
right way forward for a future mshv.

TSM has the same general issue, but it should be able to use the
physical iommu as guidance for the grouping, and userspace already has
visibility into this.

Jason
