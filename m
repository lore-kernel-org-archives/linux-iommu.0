Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796313266;
	b=4WRoGVZvkK5fvutAyLNzCS5T9yT0V1AomKbz+ncNBt/tia1FYi3YSGum5ObxwwhgtLmt
	 YvDX9f5e6Yh7iGW9PtrNxALkaATUVq2tQ7Ivajf32fZdcehKfyj7/cIMMCF7hyPPRz+5t
	 bBq2Ia0Npa9Sa+og42QB1LKNz00z3fXY+IGhUWPjwO/WpjXfFmpRZ5CNVRR6c/Pxd+i1j
	 Yktv8sj8a4QQ7ZhwmoPcrIdKMbztggEGG4pyeYCmgCA1c382SqvBgSa+KqmENdoatY1WU
	 DrWkwV+VIRwWyu/9vACrhycj1EgFnH0aI+T6cqvy+F0qKM6HDJaZAAknPynKV/y41cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=sz+pQscpCDbXO8ZpHWmdGt+UMRpv6qg2VFIcgi7eIwU=;
	b=BU4cLP4bF2Ux+n+AdIVb33PRS5nvCsTPDkU8BERgIdAfvSQRBtksLgqdiPkWZgL+MlUg
	 PEkMTOZW/FqeOhc30jSe1UFVfOxU349jHHYdnNdvNkwPaqqHgB/lUWkAJ1oG61ihQsj9a
	 wAHj+rnIU61JjakldSi1BPPSx08opAf6mIlRJzNC1O82obxpGldLDm8pd5XXgq2bjaj6p
	 dazPR/LkkZO+Kb8aMvayPvRuxbkBDGEfbWjWI0x2FtLI7VvhTGOhuV0sn+6sCKBh7/DQN
	 p7/B7Vejxn/24GBF33ihXeiGR5UiPLzT+dKjaRNZLQJFBbOeZGm8ZjnnTsqpYtxDVYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=Vmu66CtZ;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A88B2606A32C
	for <iommu@lists.linux.dev>; Thu,  3 Dec 2026 15:54:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A88B2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=Vmu66CtZ
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-6df5e315bd1so11944329eaf.2
        for <iommu@lists.linux.dev>; Thu, 03 Dec 2026 07:54:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796313265; x=1796918065; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sz+pQscpCDbXO8ZpHWmdGt+UMRpv6qg2VFIcgi7eIwU=;
        b=Vmu66CtZAgprwmsYlPq2/VuYuXL6844wFVAUHTRWljqBJZ+bwdFmrttMiaQMWJcYbH
         fH3T6HnHix/oK9mMsgaFWAJklQxS3Y5hNCnm8jMQBaZQKBFQnfsg9t7/uzFLhyyhbsny
         YunEMWe9D/80vSTPfo0pZowbwNv4YiUE6QL5lfZj4mto5b6zBTs16afEVsd8jYBpMuzc
         348AMugvBw0v0qgw2sEVnSFz79wbmGLQ71m7owNFLqrPK83O6Xy2vR9m1/IkVkP/SQyJ
         8tSndRrtsTA1U+ZLvT1UIsJ1P9JV5xDk+BOg1C2OLjURSF6+JatxzmgcqdD1HRo6jsYd
         QsRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796313265; x=1796918065;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sz+pQscpCDbXO8ZpHWmdGt+UMRpv6qg2VFIcgi7eIwU=;
        b=XJPSqrhbOVC6+DBIgaUO9QNkfomNiSb+7fGT0dy765d7ggB9cco4wlAXHX2SlYBj3O
         JHVi6oCn56ZKOZiJmfknIopmoTfJ7EnoxxEuH28wggdJV3LdOMK2Owhx/C9avzSlyt98
         cW9F3Fu4qOuTPx93ETCK65Qj0TflTuxzarhqX0z+AmrGs7+xf6pbGvDhkopw5MTp2B+I
         iJnNhbz4hni9UQn9uqupzESy8RNhpZpa5uHsOwPCgOl7xnT0gU65inuXQGxp7HVpsojl
         W0+CWE1bw6nF2lSv2aSt/4gCoslq9IAjd85FS0mAVg7a8WHaKUD1joPLRz/2zH2IPv4w
         LsAg==
X-Forwarded-Encrypted: i=1; AL+hErF1ug3iWl1WWYOLn0MjOR3Nkrt6PUae94fMwlXuJIolTSzCE6fo2M++7AVbb9YbdYKOS+0OUw==@lists.linux.dev
X-Gm-Message-State: APuU4Z9Y3/l/dVVVS+PXUYvHeMHQQxmEazpNvBAHupgWtuqTX7IJ4KpO
	Z8UOo8tpXlriwa0dostTiOY7BM6WoXrOd3MwR4m2kMAC9AXnvJHRc8S4IEBhcPkyyRI=
X-Gm-Gg: AZFdTZcIidupDSIZU9jtuBDJLawlOS1R3vq1Q7sn4EkENUIpkdoiIBuwg/HJ8ELqtFH
	/uYzzaEH1LQmxUzU+JtGiE73U8kbOBQ4RxOH2IyGU+U3PdNvmfc74VhCY27h3MoNo6poWzBicJ+
	9RXe8H4BYyF3pXgoMqs0kVXc2+9U/CmatxpSG8SCqlk/AppKnfs35SKaxABCUPfWiS00xfvUqOy
	aVwSF3qBZj40qowNgIQHL9JB0vXjkfOA8cWdK2jL3VQ/sQrZviOT/cEmeG4raNgUosozdzolehH
	9PD6czxkBhqxZtG/k3fpvzsV0uwFqE9+/eMXZo5yWzeCm0w0ZN+rtAvUKxcVKcbeePSWo6qbhN9
	t2rqq1UmY8lNDxAdWL5MPiea5w8spWGyNEKSaTw1o8WYMkJF7dNk3BUTPOFF+NS5t6U9PW6SKCJ
	TApyDSMN3uO0fhP6zvZukIQlZQYbMLMk7vYnqjarKo/gs2Mhi7SA13D8DZzCFU+1Cgdd0Tpco3M
	+XoVFX0SX0ZW+Xxmp+Vp3KSs5Rh0pLlb2wKVFCHoBi/bVDMIt0eydts5PcWowD03Nw3/ph8WDvR
	aZ0=
X-Received: by 2002:a05:6820:f02b:b0:71b:8238:4e2a with SMTP id 006d021491bc7-71b82385497mr25678773eaf.6.1796313264674;
        Thu, 03 Dec 2026 07:54:24 -0800 (PST)
Received: from ziepe.ca ([140.209.225.78])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71b3806fc45sm30723607eaf.8.2026.12.03.07.54.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:54:23 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xZ98Y-00000006nM8-2ptm;
	Thu, 03 Dec 2026 11:54:22 -0400
Date: Thu, 3 Dec 2026 11:54:22 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Tian, Kevin" <kevin.tian@intel.com>
Cc: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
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
	"patches@lists.linux.dev" <patches@lists.linux.dev>
Subject: Re: [PATCH v10 14/18] iommufd/viommu: Identify physical IOMMU
 backing with a tag
Message-ID: <20261203155422.GE1074888@ziepe.ca>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-15-aneesh.kumar@kernel.org>
 <CO1PR11MB4835458425AAF082CFFBAFF68C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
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
In-Reply-To: <CO1PR11MB4835458425AAF082CFFBAFF68C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>

On Thu, Dec 03, 2026 at 06:42:51AM +0000, Tian, Kevin wrote:

> this patch and next intend to put that constraint only on the legacy usage,
> probably based on the observation that there is only one tsm in a platform
> so one tsm viommu can support all kinds of devices behind different physical
> IOMMUs.

That won't be true for ARM or AMD. Any viommu that has a direct
bypass command queue to the guest must have viommu 1:1 with piommu.

For these tsm cases the viommu driver should be selecting if it is
compatible

And maybe that is the proper generalization, make all the drivers work
that way and the physical drivers simple always require 1:1

> We have two options here. One is to inherit the current uapi definition
> for tsm then abandon this patch. otherwise to not break the existing uapi
> we'd better introduce a new viommu_alloc flag to explicitly mark the
> viommu as CC type which then can be defined with a different semantics
> from legacy.

Not sure I see the uAPI issue? The VMM basically needs to know the
rules for the viommu it selected when it selects it. If it is a 1:1
with physical or not is baked into the selection, I Think, or should
be returned by one of the driver's GET_INFOs ?

Jason
