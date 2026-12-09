Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830096;
	b=S+zGPINT15CTqaQmhT42xNUm0XnSfkcmhH2ZV5ycz5Jn/oTo/GZA3dj9WJuUYW/g2fO2
	 zO5CrBT+JaeWr2ojgIYDxN48BTPjhZMeqUMRdCAoiNEKLJO78f9fvdRQF3rBhOEmrzU2E
	 81NWVWNFK+6lpnG/bE5WDKgn6aby8SyRrfs8d9a5txPFd5MYWp/6tYRzJH9EyEFuSUFA9
	 oR1H88X9OFB3bfupZFaNC/i8iNlJX9hPTiKuyOipryLOP054vQcLe/67b4ycjzsLBmFKk
	 Ut9Zpdw5eotrFHbYb+EjeGWAqQj6GLbyS5uqN7eeyTiXBTwBi1AG/yhvCM/CNLEn6lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Nh3ElKYbYOXVmqrsBEXMhk4WdfjthkCV8OOQDsv0iRw=;
	b=koHc6zPAwEAk3an6hV3yftXAlepgDjFbhENLEzLI0Y2F9YBylmaBLAmaD6cbkdcKWFl2
	 HAxd0pQwnvkiakvnSps6jFYCJ/VbXmzemxIn31pF3q2AndwYBD4uIRJE116d8K6DM1/dt
	 xzMSIkY4DjE9kJtjdoK984dX3mFoijx8W/FIMOl7+Lw0wMvXmn7IjRW9PNHCYdtjNwf3o
	 yRRJDEKF8JgxDOFlL3wJfYGZNgaXAW7pKXs9O46ZCdBrSWDFKH3gRb6fpInwq4varpRJv
	 tthws8k9/NFx32DmZ2Ql9x31Z3gL9NSYQdc73+31bXKZZBv59K514dbYLgZBMxBIyVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=PhoiqWnb;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 720DB606A68D
	for <iommu@lists.linux.dev>; Wed,  9 Dec 2026 15:28:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 720DB606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=PhoiqWnb
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-949657a20d7so80912885a.1
        for <iommu@lists.linux.dev>; Wed, 09 Dec 2026 07:28:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796830095; x=1797434895; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Nh3ElKYbYOXVmqrsBEXMhk4WdfjthkCV8OOQDsv0iRw=;
        b=PhoiqWnbWVlXNO4XQzLqTFvXegMjhe0lwjnJoIlzjCMH/hw2dHbZ9v0qINfMhcRx0k
         27ABPlWFQJd40fedCQE08XKQLh54PIBVijkBxs4tlKqgNTuG1zTshlJBRI3C3NgRm7GD
         AOTZa/DE2x1yMerWfwTrboaspm+t2IpcjZ6fA1S9C1LH//z8dNxQUnaYTfGtfqmJZryJ
         M0SdCblNJLsFqIDUEeEJAwu4DUEh0CZbqL7s8HcPZmx+2PzQ0ACavKoaSE82eryzX6AY
         ALj9usW9P2pDXN9z6OQGmWLNyH7dI6Zl0lwKwF/2N3X+Yl/VhBzltvhiKULmntUFmwrS
         9SUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796830095; x=1797434895;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nh3ElKYbYOXVmqrsBEXMhk4WdfjthkCV8OOQDsv0iRw=;
        b=a8aZOLxZV/XYm/8qSO94plK8d7U55Ny9xaXOCx1zJafUMUdPEbCqG2n53Iz4RgWkd9
         HF0IkHbmEUEdNkKUo1NUHdxQjXy+0WeRQz9u8CBtfSXy2AxyiK7QwYUSzO8dbhWQFGpm
         IFrlH8PQXfsn4fTmnhJuXktw3yz29G5djQVVoblk18Gmp0/x5fvcgWOM9ropxK1LrQyW
         H+thJLciA4aVf520hRH2rHtyHbTcAYRBnQ15BRNHFBc1pFcQ/yDvCQk/UgjzP9W3wwoT
         YjtahAgxTL2hZ6izkm+OVGwVjn4+NfaTWHoSmBibjqtLMh6ibcyDWUUl7CneWpFzOKKW
         P9dw==
X-Forwarded-Encrypted: i=1; AL+hErHHuGzXuD8hHCOifRgVpBY5J7E/yKddb9mchWjUTHiGxiYxM3z9Kgsm7iLES5GSERKl2IiPcg==@lists.linux.dev
X-Gm-Message-State: APuU4Z8upHba2h9fSdNB5YIJkZ36mUQcwq6UDUH2OFcGD7ma9By4F9hR
	kGeTbXNUNR3xbmYzvWUp/Ok26skXrYYL8OWPE4ZsTZU8F5neV1Po1OKmxzcSkDB8/wk=
X-Gm-Gg: AZFdTZf0oq3CvF9T16MJDTAnEWszPs1NAIIsgDi10I19mehRjOOJ2lGDFQ69wbg5cwB
	JHhBTPlPKkXtBKNo5GIwW+IvPxqK3NJtlXfdBykzSuSi4e+raVijSHu/vVY8Vyz3bXVROeva1Do
	0pnG+cb1E9tQsERChTwzfLPcW5saB0k/EH0FY9mzAm0CntQ50iP/vE9ERBQPVSHiY9CTb4buV9o
	5GU+8Cq2HhxF8FnC/dxwSNA+fD7aLYyekQUS3xfMoZ9RiM6zq7XRB7u+W6R7ipbZ/wGJig+olAD
	G64BcIRNxNuwToJuC+W+FGvNr8WVTB/M0UjY8cOftmjdNHdF4ABPsDk0yMVc9ULmkO9wlAoK/YT
	EWbDTCVEpybdjCHY4IV2txDNOWTX+7mLjl2v1lzhXznb8fbXx/oc7A7uA4/4IdBVm6Zg0PDBXI7
	ZN9Qs4y0fcFwWJ/TrI6CQcFdHJyiy/CorOS7T/vt5on3U3yh4ZZFqAuYfT6igwwO2PS5RYVbFO8
	zfygh+b+ljlYSzBH+kMLRtsUu17e2HK2t0WyEYkumn2dfima8wlaY5SNoLXZM2+RnCxTm36eEuQ
	bBQfMVLgwrwNmuiPZtP5Nz9GlmS5UDfu9ny4/A9ZmLkTUBPXiyCiEWnZudQRt+2yAAXdd1o9BFg
	NVuU5YlUM
X-Received: by 2002:a05:620a:488f:b0:949:3f0b:4cd5 with SMTP id af79cd13be357-94ac2ea58dbmr572409485a.71.1796830095242;
        Wed, 09 Dec 2026 07:28:15 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac43f9b34sm202370485a.12.2026.12.09.07.28.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:28:14 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xbJaY-00000007BMD-0Z85;
	Wed, 09 Dec 2026 11:28:14 -0400
Date: Wed, 9 Dec 2026 11:28:14 -0400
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
	"patches@lists.linux.dev" <patches@lists.linux.dev>
Subject: Re: [PATCH v10 14/18] iommufd/viommu: Identify physical IOMMU
 backing with a tag
Message-ID: <20261209152814.GG1074888@ziepe.ca>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-15-aneesh.kumar@kernel.org>
 <CO1PR11MB4835458425AAF082CFFBAFF68C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
 <yq5azeul1pfl.fsf@kernel.org>
 <CO1PR11MB4835E28E0DD69128E26D11BC8C572@CO1PR11MB4835.namprd11.prod.outlook.com>
 <yq5ay0a1bnqd.fsf@kernel.org>
 <CO1PR11MB4835213FB8A3A4FE1944ADE38C572@CO1PR11MB4835.namprd11.prod.outlook.com>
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
In-Reply-To: <CO1PR11MB4835213FB8A3A4FE1944ADE38C572@CO1PR11MB4835.namprd11.prod.outlook.com>

On Mon, Dec 07, 2026 at 08:05:13AM +0000, Tian, Kevin wrote:

> IMHO the iommu_dev association is fixed in hardware, no matter which
> software component manages the vIOMMU. It's simple to follow the
> current uAPI definition to keep the 1:1 restriction in the core. Then the tsm
> driver may add more restrictions on their own.

I think we can start here because it keeps things simple

But I forsee an expansion where some TSMs will be able to support a
single vIOMMU per-TVM and that single VIOMMU can handle devices from
all the pIOMMUs.

Intel might implement this because they don't have iommu command queue
offload and it will give them huge performance gains for certain
system configurations vs a 1:1 approach.

But it is easy enough to add on top an all:1 mode later.

Jason
