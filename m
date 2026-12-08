Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796759054;
	b=erzehOmOnDfn4XuOaseHaZ+F843Vd3QWLSn7oVJRo974xB4VpYhvQafj2BCiW0nVm0mE
	 AujuohAIlm53gRr7J8HciMxJMJcsQ9aARDfstFbooon0biO6zzLzeo9+YNb5T9Y83kVPt
	 g4tkH6lK5kue7qDFdBHLWcDJDpiiFiKb44IsStce1ge660oapI15ZR42TPPL18N7zjzHG
	 cr21SbK8oi/ht8u8eydVnT9jKriiDjrrXqFJCzd8cHbFqztC1DLwrP7N6kHsoLno6N83G
	 hkdAwVNOZTvPWINpH62ww0QrAfvYl8cbAaxvR7RjYnSspXqlZmBC0fLZ3VHzm+jWBWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=PlzYn/L9iwT+7NQVsxoHlXlKTex9yRkFOZyuXswg4kQ=;
	b=UhEQq86fOf/IpQ70pL1alyPHcmEe0X1vK9CMqYws6O86JJTWJNVfS4PLqs8uDvWUkjsH
	 bl+rBmGq3lI26r0+88oqRDynmWRf6Ocp7gVehdbJ150KpBrl3WCaNtCDNUBJlLSgG4JLG
	 /RfY3uNU63w+DuRHPmRml7+CKkZ5bwlWoC+c2/ggm4qyOUi+BX6j61u87A1InVTcSaFlU
	 1InERhptNbXHmF3ifptOXd36SlHAJ4oJmjA25fBgiLQZpdvwjLFg8b8aQjqdJMKB+82QJ
	 7zw95JP2DGJtQ/gi0mkIDzF2FQlJuPINBmL2T/ENRDUORyUjfoDTEI7zPr8lfkKe63Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=nSLfsf1g;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3A07606A32F
	for <iommu@lists.linux.dev>; Tue,  8 Dec 2026 19:44:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3A07606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=nSLfsf1g
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-91e7fc8265aso2238186d6.0
        for <iommu@lists.linux.dev>; Tue, 08 Dec 2026 11:44:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796759052; x=1797363852; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PlzYn/L9iwT+7NQVsxoHlXlKTex9yRkFOZyuXswg4kQ=;
        b=nSLfsf1g1EDuqQzU38wlSvPj79FVV54cIwKYAYJgiPLxcbPibo09mrDwoYIkYyUH/L
         lfTYQcRQavyxJ5Tu3EQUEYpmYu68eeA2WRITNPxOXO/GySs9c6+A9T0gGRXzLlWFcB9c
         DNsqSB96CCaghKwPSxP83KjBZCIBU4Il8Xh0Hxc1Qm0ATqOXrd+u3+3uIgt0asusdO/4
         gitaj/crqrISMYV2qwkH4/gH0BsdYaOgnV1PmLtjWY5CvVGBWDvyMrDaeCMrqMKJRVDJ
         Jq5wczMhH3GEOUxn+2qr9D4J4wN/5WPF5Gj6I6MQPEx1thB2J1z925t0yfjYq1LtoE7B
         HiYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796759052; x=1797363852;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PlzYn/L9iwT+7NQVsxoHlXlKTex9yRkFOZyuXswg4kQ=;
        b=TEjy1LbgG4Uipf5KYtYG2d/lY38kH819u4SKciNO5JaLglXOtPLVe4E1haHIyEaT/w
         MILBA0VxFMBntLDntut1X5k9qeUyubnOumLSXxJ2KVC/o9xM7lLZ1+2Czl5wvMoPph1e
         tnPIjfZqSvlTSkerQ2GQfbn76NVs5S9am3IfQFFw4D6HRybPWqivaxv2OpjW2QY/CgMb
         OPWAbAnD810M6qbPa14AczfIc29wi2Z+rUPWKvLcVO4O0jBRl0fGPFNUZTJxEAa7y2hS
         aqJO6R93HRZy68kfJB9pZyreoAKMSIoV6OAHUCM+S+oieIY021SHdQ9tzaAmCv3pZ+sL
         od3g==
X-Forwarded-Encrypted: i=1; AL+hErGBLNuLhOkWOQCD9t0Ah7rX88zENsbijXlKoVRL8rHIcgKJzF4UlEczvCCs+pAvmZQfSfJArg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHLDseZYAlYH2XBgqoI0qYMErrrQJt6bkyiYBh+34P53G+/rvLs
	Z+PbnRF4D8Up4/O1YfkFXlLUfI2bulZhFDgXsw1nA94bYFiRMH0LjNXXMJgAgPiOXmE=
X-Gm-Gg: AZFdTZeIXcu+5CwUOEUfplo+RH+cFLRduTzS+XAISRI3Lkxy1423ZVkbT/lPXDwcDsm
	mIttslkjHV1EASFmzF9Yqc49ownB5HAAqnC7shFh11iIaLrzB3sVlFLKUPxYIOFvtSl3Z2/OpX0
	tE8u7mYi4iYdZfK27z/R1hiw4GIcsY1D5o0Pl37vKply9qWZ8uNeIvnKoTvSNpeqqaB4k7d5OPO
	SdftC6ZCyRZ6UtPBuhUolroIvPrC2vvF7AOF4CiNK0/Ls+G9msfAhXktRB9tytGgIpoVsNW43PR
	AqrwoNvOAed9or7Bwg16hKzNdcqKIxh1j4adlVaHG/Oju5KnmarPw1DcweGiP5FWxjzomMV63Rn
	6W3gfPLSVElrJNiE9/YrQh+Ss6nAD0FfeV0RQOJ7utFd4lVpalcQKBTM1rfKU2vmU7VwhxbQuiy
	ccd5NkztTCKZgRcINcVBZOnk9S+MOHPCRf5DrlsOb/A2/u7mNshbGpaQuFGjsIE/lKhrkvy3pPq
	IMEv95+2D363zK4T6kFPEIDJplHe2aKSbG9SIZ/k5WGnEjGyDaKNkcgMJHq31V2JXSqfgqX6Yde
	ux58OcUVmv8xKheaomSuorEk3ickyDqUVYZL048gs6EVKu9+CQ9+/cczm9S5wO/WHqk62dJ0rOQ
	aGNXYBsE3
X-Received: by 2002:a05:6214:3186:b0:921:d4c4:9e6b with SMTP id 6a1803df08f44-923c36e16d5mr2594936d6.58.1796759052561;
        Tue, 08 Dec 2026 11:44:12 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c318bc62sm2269136d6.40.2026.12.08.11.44.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:44:12 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xb16h-00000004fJ2-1Kag;
	Tue, 08 Dec 2026 15:44:11 -0400
Date: Tue, 8 Dec 2026 15:44:11 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Robin Murphy <robin.murphy@arm.com>, Fred Griffoul <griffoul@gmail.com>
Cc: Guanghui Feng <guanghuifeng@linux.alibaba.com>,
	adrian.larumbe@collabora.com, airlied@gmail.com, alex@shazbot.org,
	alikernel-developer@linux.alibaba.com, baolu.lu@linux.intel.com,
	boris.brezillon@collabora.com, dri-devel@lists.freedesktop.org,
	dwmw2@infradead.org, iommu@lists.linux.dev, joro@8bytes.org,
	kevin.tian@intel.com, kvm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	liviu.dudau@arm.com, maarten.lankhorst@linux.intel.com,
	mripard@kernel.org, oliver.yang@linux.alibaba.com, robh@kernel.org,
	shiyu.zsq@linux.alibaba.com, steven.price@arm.com,
	suravee.suthikulpanit@amd.com, tzimmermann@suse.de,
	wei.guo.simon@linux.alibaba.com, will@kernel.org,
	xlpang@linux.alibaba.com, Mostafa Saleh <smostafa@google.com>
Subject: Re: [PATCH v4 00/33] iommu: Add iova_to_phys_length() for efficient
 contiguous range queries
Message-ID: <20261208194411.GZ1074888@ziepe.ca>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
 <c0a7fd51-14e2-44ff-a2b1-64d500a0acc1@arm.com>
 <20261208000127.GQ1074888@ziepe.ca>
 <cf60d065-df45-423a-84aa-f765e10c0a4f@arm.com>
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
In-Reply-To: <cf60d065-df45-423a-84aa-f765e10c0a4f@arm.com>

On Tue, Dec 08, 2026 at 06:54:07PM +0000, Robin Murphy wrote:

> There's a further idea I had in mind but didn't mention, but chatting with
> Mostafa earlier apparently he's been thinking about too, is that for
> iommu_dma_unmap() and probably various other "do the thing for every PA we
> want to unmap" cases we'd rather not have an extra walk at all, if only we
> could give this same "walk" callback to iommu_unmap() itself, to call for
> each PTE as it's removed. Plus that starts to look quite attractive for all
> those partial-unmap-failure handling cases to be able to inherently know
> that they have definitely done the thing for whatever was unmapped, and not
> done it for what wasn't...

So Fred was working on this:

https://patch.msgid.link/20261111185931.94882-1-griffoul@gmail.com    

Should we try and focus on that instead?

Guanghui, I forget your motivation, does Fred's approach help you too?

I think the API design here is a useful one to offer from the core

+extern phys_addr_t iommu_iova_to_phys_length(struct iommu_domain *domain,
+					     dma_addr_t iova,
+					     dma_addr_t last_iova,
+					     size_t *mapped_length);

But with Fred's version you wouldn't need this.

The upside here compared to Fred's series is that it is much easier to
retrofit iommu_iova_to_phys_length() into older drivers and to provide a
helper that uses existing drivers.

Jason
