Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797897795;
	b=QR8PbkjaRX2qC2vQElawNvW+CsWS+JUiTqsF2WoHpam6JtbTXdBTqyRjADb1jc+ozVrx
	 vb7/unDS57tbv8I0RFqYGRLaJbirzIAemVwLq7Hyk6zKKrQL0xf40mlEJXSQ6gDFpjmlI
	 d0Z/d7sQKYdqjcm6O0WLaTqqoLOFVIWPrZc8yOHsI8+U6J5e5w5Z3TxyqlGHwSypYsbx0
	 HG98w7cXtBfuzMV/FN8v8W0JJps8RcnAKAIgSaI4YshqxnRKyrcia9Qi+CXumFGwup4Pt
	 phTrpEfllTJBtjdYmsMH48Uohkk4gOvmm66TWiNZ2g/jGpTfBQwzGbCGL7wFX64aW/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=r7JJqKH1Jv04b6j8HPlozQuXJkzMab7hTLKBLti+3TQ=;
	b=4GB27lauLD9n5sZQgnM5XNNJN3pQD8C0R6JMg6li8tI14zW/2uGie38OYchTXiFh1n31
	 ATtyT0T8UQES2il4ZxmA+/iO0JZ5I4+zs6EiJfgPymgfKFvuBpNvjGQ0tb/oeLXHv3rRN
	 DBAMWcMTl3QKajU7/tWB0taHQTcA9kfA0IsHK+QUdGMqGZi/r4rFGn9tEVKknD31sWff4
	 3l+MalmJaXfRbqzkHdTHuhYriaysXgOC5yNl6kFehhJeLnDCX73yUEKKICBPzf7hEtbzd
	 ywQkLDiO5F35GllGxOjXaFqhzqy/uHYeScyFpk9S2IxIh1l88TtynHpXLzwXBlU8lKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=VF6Yhc3E;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0F7F606A31A
	for <iommu@lists.linux.dev>; Tue, 22 Dec 2026 00:03:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0F7F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=VF6Yhc3E
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-9528b562a48so17168685a.1
        for <iommu@lists.linux.dev>; Mon, 21 Dec 2026 16:03:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797897794; x=1798502594; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r7JJqKH1Jv04b6j8HPlozQuXJkzMab7hTLKBLti+3TQ=;
        b=VF6Yhc3EEd8tvx66i2MpX3yxwCi3w/39qjGRCUolzJMlriBz48OC31Y/yvq5o0HOIB
         jLRk2hqS9hHTGdtDXRktB6xJ7wMOW4mFdf7SeXGgGmDKeOCHerYEF0AnLO/9r/cNakzQ
         JKaBvEzqZYWVLTvUfRTCFeL5W8zYRkW+qW/hPUHKyIRfKXyEx+F8X1q2maQZ4x0p8jZw
         bYRBYHxpTsxvuSdRnAEAtr+x376I0xPz/hJ9FT5XLema3o0Y+866A6Sai60fgOlHytUy
         e7WF6uMnBHUEDUoehyHNPt1sznvTq98KG0sBkxVNjjOPfzf9vvFz+N+5fo2eL/lbepGw
         9pPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797897794; x=1798502594;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r7JJqKH1Jv04b6j8HPlozQuXJkzMab7hTLKBLti+3TQ=;
        b=cXMVa6Z1Myd2Vc6smo3pfbTa433+2G7WNKDfYyjYz/Ilpoj3Ea6Cnwmd44CBbwAExZ
         J/LRYM6HhwzW9mGaYUUUHID6zLikP7UjGD9cMR6BVogznL0tD+Di9a5ucT1YYhkX3/c4
         ZIhhKhgugbXbNtO78BG1I1yxSaEmxrq5IOmJqTtBWCC8XzNGoXrzR9CRbZ6+ochuXJ3i
         4nATr0umKUemgIFqvtxiiqmfVRSXHNqLjUNyNcHARvDG1k/CdFCdBFcRM/NJi9oCtWc3
         71t35XjUh+0wJTLn/+uRDtq7IlE59BheurZ1nSn5+Rbx/k0WWcohSdeAizuNLJkLf5ry
         NYeA==
X-Forwarded-Encrypted: i=1; AL+hErElLP/a8gqt1oI30rE1yVH2HXrXUkzyGEgUJrNjXLiXR9AA0SmjZS9I4GVsCtSkKHSPbdjI7Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uHPh5xEslC+7Hc5AUDm1w+Ssvsx/3o80l9aGUh6gASolNZbJNae
	JSEfRpbA5DkNG0os37JYlwdAkLJpzZS8XM+wHKBsr/YikpdYPUeyv29vftvzxSuZUyY=
X-Gm-Gg: AZFdTZf2jcReDCFguQFm72XbX6p47vvrAKRc8z/ueVoARNJSAh3lHGMyL4mKh+b7nJ6
	O21uoLGl7Zcj4WB9MUgYtz/e8ATHEW1T8ERDb9iSGe23vlk7UC7+eUboR1LuHdy5GRZHMfDyXJt
	DubFQPn5CnPOEJZ7AhUf1Wjim4EV/DNQBIr195RA8CWwLJ3EInbuVJQswRmie9sXAChYpOSTzQd
	0QimdiuvhwwIi5i9zzuI3EjPG0g9Sf3qsGjRSNnC7Tsh6uOgk0qzW/ps1AHak7XE8YVYbe9FBBb
	6FjxosUeorzTSme6U8ZcddaFzHhNcEFJVfDPs6sGVWLQd4Ldn61LM1R7Mc8m4wnKWPE36zX/GSX
	hHSSZZCXhzz3F3RNAE35wpzvIv6qR/JgUgsvopbIwmRUmMyQX3lxlWHsHj81P/8ndF1bmbtDWs7
	lFr5+OzWDvq7FymtDNHRRAnUTxoPWMrngte8yDnJ86hPE972uBerqzVzVTM+LDL5OEuZIiqagT2
	pmdOuqNlYpPeV4D2kwcZezKPlMSsUYEco0Pv38y4IvCjSJ6VdsGIjSBRzMnDo9xVMoSj2rfXbcL
	ig81uxWwWKGM8+qJKnprPfkKBwuJNeapaNLDbtxybHNc1k4vpe5hn3D6W2+9XiDK7QacHGBKc07
	8PS29mkWu71xUfsx0HfHVM3j2yCmOgx81OFWOJ9ZBiA9ywY7aTYCySw==
X-Received: by 2002:a05:620a:31a2:b0:949:68b6:db42 with SMTP id af79cd13be357-9562b3666d1mr34304385a.23.1797897793548;
        Mon, 21 Dec 2026 16:03:13 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f6b37sm666795285a.25.2026.12.21.16.03.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 16:03:12 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xfnLT-00000001i2e-3hyK;
	Mon, 21 Dec 2026 20:03:11 -0400
Date: Mon, 21 Dec 2026 20:03:11 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Summers, Stuart" <stuart.summers@intel.com>
Cc: "robin.murphy@arm.com" <robin.murphy@arm.com>,
	"helgaas@kernel.org" <helgaas@kernel.org>,
	"intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
	"iommu@lists.linux.dev" <iommu@lists.linux.dev>,
	"Roper, Matthew D" <matthew.d.roper@intel.com>,
	"Brost, Matthew" <matthew.brost@intel.com>,
	"thomas.hellstrom@linux.intel.com" <thomas.hellstrom@linux.intel.com>,
	"leonro@nvidia.com" <leonro@nvidia.com>,
	"Tauro, Riana" <riana.tauro@intel.com>,
	"Yang, Fei" <fei.yang@intel.com>,
	"linux-mm@kvack.org" <linux-mm@kvack.org>,
	"m.szyprowski@samsung.com" <m.szyprowski@samsung.com>,
	"Vivi, Rodrigo" <rodrigo.vivi@intel.com>,
	"lukas@wunner.de" <lukas@wunner.de>,
	"linux-block@vger.kernel.org" <linux-block@vger.kernel.org>,
	"Teres Alexis, Alan Previn" <alan.previn.teres.alexis@intel.com>,
	"Vijay, Anoop C" <anoop.c.vijay@intel.com>,
	"linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
	"logang@deltatee.com" <logang@deltatee.com>
Subject: Re: [PATCH 3/3] PCI/P2PDMA: Reject bus addresses beyond the client
 DMA mask
Message-ID: <20261222000311.GJ134039@ziepe.ca>
References: <20261217184021.GA2764435@bhelgaas>
 <779b828d-c590-41ec-a78a-54ffede87d05@arm.com>
 <75074c08e81176873d183c39aab3a3b014ecca58.camel@intel.com>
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
In-Reply-To: <75074c08e81176873d183c39aab3a3b014ecca58.camel@intel.com>

On Fri, Dec 18, 2026 at 06:11:48PM +0000, Summers, Stuart wrote:
> On Thu, 2026-12-17 at 20:33 +0000, Robin Murphy wrote:
> > On 2026-12-17 6:40 pm, Bjorn Helgaas wrote:
> > > [+cc other P2PDMA and DMA mapping folks]
> > 
> > Thanks Bjorn.
> > 
> > > On Wed, Dec 16, 2026 at 09:58:40PM +0000, Stuart Summers wrote:
> > > > PCI_P2PDMA_MAP_BUS_ADDR mappings use the provider's bus address
> > > > directly,
> > > > with no IOVA allocation or dma_capable() check. A client with a
> > > > DMA mask
> > > > narrower than the provider's BAR bus address is handed an address
> > > > it cannot
> > > > reach, and silently truncates it.
> > > > 
> > > > Return DMA_MAPPING_ERROR if the client can't support the address
> > > > width
> > > > requested.
> > 
> > The general principle seems sound, however I'm not sure what the
> > current 
> > expectations are WRT whether devices with significant DMA limitations
> > are expected to be supported for P2P at all...
> 
> Yeah I think generally this should be true. Our device is a bit
> unorthodox in that we have half of the device that supports 52-bit PA
> and the other half that supports only 46-bit PA. We have deployments
> planned to take advantage of both of these and we want to make sure
> larger addresses aren't going to the 46-bit capable half.

It is sad that people are still making narrow width PCI devices, but I
also think erroring out in the P2P subsystem makes sense vs passing an
unusable dma_addr_t back.

Also agree that PCI spec compliant switches have to forward the full
address without limitation, and spec compliant devices have to support
a full 64 bit address decode on their BARs. So it is only the
initiator that needs to be checked.

Jason
