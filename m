Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798669847;
	b=ZcCKusaYnAcW5/V6yUZKYDXca4MweQtj/+TCBsW91aXGqxh8S/bkr+lCbDUDdiyNGT1+
	 QyUCmr7PmT5vtJukET3HI4ADfQ6TlVYF7mUxkORzCJGhKJzdb6u3KDuSybQhPT6cBHu7L
	 nbcmMCHvzuxIuHwaC3GwY7mw8DLwCnN3cCybCN+gDmlTWLBBomyNaNlZLDq51V1iDC2Iq
	 YKPMCgKqmiqAFLxeGWf7CEheNuGW4WTeBl7h6eEESc5UKy46AF0d9BskrR+KbJDVbNrDM
	 sr6dSuSO3pLMxWDtSUpCyr6e8gcQWwgdJHVmLXFpf73n00Y7EFzcUpkF+ti5vlDU8tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798669847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=C9AWPrZ5v9yvOMO1b3N8vrQTNbdkW+SKqIOjxaMpld8=;
	b=hWiJo/F5w9TGzl+FMSYZtBJsWFyjHYlEXm12BH/vvETDhiVX503oouHJmf4mFaaTUkD6
	 Pc878aADu3D2Hfcv9A5vO61fnoaYgLD/249DDxUXAHmkBxOg/sTvKLV1Z3VuAK0E9/EKL
	 LQtx7B9/mEixxUcm/U3FmAs8tnLobcs+SBEazm0snsxj5dFaOd+e5eNQB6+UvgbgX02sS
	 5aVLyzzu6EdqlFJhvpEqyHtQmHreYvNb6To8h1L/RI1qtmjzYYCfcIlSSLH71VPXX1OwT
	 Sv+LvXOxJaLvvdly5N1VSjK3VvSQavahW5PZU1rw6MJiS2A+xos9jWnb+f/OkjqkD5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=crusoe.ai;
	spf=pass smtp.mailfrom=crusoe.ai;
	dkim=pass header.d=crusoe.ai header.i=@crusoe.ai header.a=rsa-sha256 header.s=google header.b=MCZ6dRi3;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1348606A683
	for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 22:30:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1348606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=crusoe.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=crusoe.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=crusoe.ai header.i=@crusoe.ai header.a=rsa-sha256 header.s=google header.b=MCZ6dRi3
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-56036ab118dso101139141cf.0
        for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 14:30:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=crusoe.ai; s=google; t=1798669845; x=1799274645; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C9AWPrZ5v9yvOMO1b3N8vrQTNbdkW+SKqIOjxaMpld8=;
        b=MCZ6dRi3hOQOqFFL3vH7XUQjALE9mB+xqkwnVpN6r526y07ewniUHbp1c/7jnlg8L0
         GKzkcwcPywDOnfO+rJWPxe2Evizf14SXwi2A8xkdPao14wJWTSL9g9AkQDBC3dVsx72o
         O1qFby1fAAByAueYEk6NkdTsgRjmKvInaaD/hoHoMW27aMHUGu6FuU//pELGuXcUCBBt
         n8kURLHhOSI0f9l6DqR+dsKsYODPfxALJMoyCCkLIuyH4yuhXVNUQRCLs+2wBlQrykGZ
         xe4zqG3OjqDU0ACFnv7ub+1bDMDPq+PfwG4eFwr7682i61SLk2Lkpvi5YtAlGxRoTRAo
         qWEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669845; x=1799274645;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C9AWPrZ5v9yvOMO1b3N8vrQTNbdkW+SKqIOjxaMpld8=;
        b=LxmUgnsJDrXPdnqDVW1UHWORlkiP+zhxEPqTFHcrTtU+HIkzrtFSgYz7y+NDc68XgX
         fRkpBg5sSqqpVmeY86pGyvwGVOJPGkoJy2ZB9tN4rgYrZv8jQpHRyDfuV8BCsRvD0qhm
         YmIHMMFVzaQ+2w06ZAcna9v11ptnMbxp0rj85EcekqLWtxD2+Lo6Qz/w/pV0lZHrD/Vh
         25XCC0H1roB5m6+0adMs8ADZjcjjI6r2DyakM90CFN9JzlSBmjOyZvKGUFPsHv1H8MfY
         trb532mpJscDR+nlpSOXLxr25D54jcy6J9pLqMBK4TohAnCL3s9PHgV+aoUnRiTEr4AV
         jS8A==
X-Forwarded-Encrypted: i=1; AL+hErGvci0xtLYfB84FINfHpdFWR+AYwUUAsgVcGyleJzKNYlaNbIt3QWSCYpmX7AwFRG4DwHnXOA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEdTjLQu8LKcOwRHUSkzHIvjrg5WSlt1YXutLxiqups2oNMC6wc
	q4ho9BrvC3ziwC+5Fz34fbL7gLl8KKOLtHO4bvVpHu9GB1QARdi/0TRv8r+OJdDZ3ZI=
X-Gm-Gg: AZFdTZdJs5O4R9K+sajrPvTKiYfloz4xo5sOh0uXfNZJ8+ZGEKdWow4qsjHPfrseABo
	aCuc3wTMF0eAEz/qohwg0OxhLhmvMW7Ie65Dm1vasCAaeowhLkKfp8cBEm+ITdFo6od995jhFV0
	dv3qHWb0J0CMsIslrjkpRcPGhma/3laXGPKd7wSKL2gft5W+4kyyxH2mr7bL6wSYM7FC09kf+Qt
	OCTlvpLz3RMV5jq1EZe4JBfwElhIPvEBoH6XcJsfUSki8gxCPV4ACQ2J4NifMK6uqzsmy4f9hVU
	b3M36ZG7YWxGUESK4npBaOLzGRdcWLFExv+AD8Cm53qm67GbFF48WoSEf8D+442JM0CX3I/+gZa
	83fXq0sLhSP8kYazMRdyHI5fbM9flfuJX/65NnboIJF/zUCaVR7P2oST1GxFhm3TBlpxflcioT2
	eC/EaJdacYxDTD7cHpGOyVdaZcPUIX7OYy/GhTK5awnyuEdXXUZisSvvagpo9vnN7dfwvZHBGTm
	9B9a4Ij19SIWPn4Ay2MF6HAPH/dqq6hzhnIlJGGp3xHbl7dJV+Vfl43y4NuDDi/cqyFQz9C1j9c
	Fp/Jyv8umjsh5JWthjibdFP8TMBi2hu8N4LYO05XSK1ztVi0Yi/WRgC4q4jPL9cjXG6t7dcyFLW
	VigWAsug/EbulyIKU3PyqT2B258wsZp1T2gvsgvV4W6zfv7dmcDYkDPZsYS0mWL5XqIGhQwQAyw
	==
X-Received: by 2002:ac8:5fd4:0:b0:55d:31ac:d86f with SMTP id d75a77b69052e-5608c943a13mr412978121cf.13.1798669844770;
        Wed, 30 Dec 2026 14:30:44 -0800 (PST)
Received: from MBP-Krishna-Iyer.civet-hops.ts.net (bras-vprn-ssvlon3939w-lp130-32-67-71-96-89.dsl.bell.ca. [67.71.96.89])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a6824a1sm274904391cf.23.2026.12.30.14.30.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 14:30:44 -0800 (PST)
From: Krishna Iyer <kiyer@crusoe.ai>
To: jgg@ziepe.ca
Cc: Krishna Iyer <kiyer@crusoe.ai>,
	Robin Murphy <robin.murphy@arm.com>,
	Fred Griffoul <griffoul@gmail.com>,
	Guanghui Feng <guanghuifeng@linux.alibaba.com>,
	adrian.larumbe@collabora.com,
	airlied@gmail.com,
	alex@shazbot.org,
	alikernel-developer@linux.alibaba.com,
	baolu.lu@linux.intel.com,
	boris.brezillon@collabora.com,
	dri-devel@lists.freedesktop.org,
	dwmw2@infradead.org,
	iommu@lists.linux.dev,
	joro@8bytes.org,
	kevin.tian@intel.com,
	kvm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	liviu.dudau@arm.com,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	oliver.yang@linux.alibaba.com,
	robh@kernel.org,
	shiyu.zsq@linux.alibaba.com,
	steven.price@arm.com,
	suravee.suthikulpanit@amd.com,
	tzimmermann@suse.de,
	wei.guo.simon@linux.alibaba.com,
	will@kernel.org,
	xlpang@linux.alibaba.com,
	Mostafa Saleh <smostafa@google.com>,
	sjpark@crusoe.ai,
	yshi@crusoe.ai,
	schakrawar@crusoe.ai
Subject: Re: [PATCH v4 00/33] iommu: Add iova_to_phys_length() for efficient contiguous range queries
Date: Wed, 30 Dec 2026 14:30:40 -0800
Message-ID: <20261230223040.13932-1-kiyer@crusoe.ai>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208194411.GZ1074888@ziepe.ca>
References: <20261207115651.989223-1-guanghuifeng@linux.alibaba.com> <20261208194411.GZ1074888@ziepe.ca>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

On Tue, Dec 08, 2026 at 03:44:11PM -0400, Jason Gunthorpe wrote:
> Guanghui, I forget your motivation, does Fred's approach help you too?

Not Guanghui, but we hit this in production, so here is our data.

We run GPU VMs (8x H200) under cloud-hypervisor with a legacy VFIO
type1 container. Guest RAM is ~1.9 TiB of 1G hugetlb, and each GPU's
256 GiB BAR2 is DMA mapped too. On VM teardown vfio_unmap_unpin()
walks all of it in PAGE_SIZE steps with iommu_iova_to_phys(), i.e.
262144 translations per 1G IOPTE.

I backported patches 01 and 24 to our 6.17-based kernel and timed each
vfio_unmap_unpin() call with function_graph, 4 teardown tests on each
kernel, same host and VM, Intel VT-d:

  mapping                    size        before    after
  guest RAM, node 0          977 GiB     35.4s     18.7s
  guest RAM, node 1          980 GiB     35.3s     18.7s
  GPU BAR2 (x8, each)        256 GiB     4.74s     0.34s
  total, all 95 calls                    108.9s    40.2s

With patches 01 and 24 applied, the time spent in vfio_unmap_unpin()
drops by 63% (108.9s -> 40.2s) per VM teardown.

The BARs have nothing to unpin, so they show the translation cost on
its own. What's left on the RAM side is 6.17 still unpinning one page
at a time in vfio_unpin_pages_remote(); Li Zhe's v6.18 series fixes
that part.

6.17 doesn't have generic_pt for VT-d, so for testing I added an
iova_to_phys_length op to intel-iommu that returns the size of the PTE
it finds. Patch 05 is not tested here.

On Fred's series: as posted it only covers iommufd, and we (like other
VMMs on the legacy container) go through type1. Whichever API you pick,
type1's vfio_unmap_unpin() needs converting too, and I'm happy to write
and test that.

For patches 01 and 24, backported to 6.17 and tested on VT-d:

Tested-by: Krishna Iyer <kiyer@crusoe.ai>

Thanks,
Krishna
