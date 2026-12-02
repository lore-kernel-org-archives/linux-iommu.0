Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796238493;
	b=MGNAXJWAUBzhpzYCLjVphAVxBN8DAUj+/mp6CZc4mYfOlRmlm+IIspP2r5l1rReulbgk
	 ZEYJU2q4nlQNOjru/feKwnUbonVh0Yoj1BzaWGTY2gS/sZC7kiRID5BwzrKK6j+aBCkaP
	 6oRXn9cd97E/SsAYxYKKb4Zt/gebHIEsAbtlobf/4f5OwivJZc6eOCS32FKur8wUIKh1j
	 Rv4ETQKBtdHtXq0P2YpK1Ewa15YmLlRBQdfLN9YRUsgnTIqzyD992wYPKBKIO7OC67yJA
	 9sjVE7RF/aMF8WBqEkICb++IWvhRw0XVyvPlijoWyv1eEEslDbqxh74vsBRzE95xnvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=0hmDxe+a4HWCEGn27L7lCI6H5Wuc7edq8Cp6KM/fwi0=;
	b=kA2vlJ2vkgNogOk+IYa8lnN2ppS7CNXabtXL75F5NCDtnF0dDdLFk1ac7alm0RGs7veI
	 ae1DP5B8z8iw6Z9TYq9ihBoauZG5vB1mD4qnxuXfKiwhwWs/rur3s1Isd92eqnRgyr2Rg
	 QSzbQf7soGiSyTG9mes9Px08nv4PFe2GKr5o/JPDNxlbIO1jFSIcMhkGe570dvQSJ48gS
	 yZ5p63qBDmgwrMZ6hHSuCkdHdPKuOHniErdQQfYIwMXwsO6EIogS2drB4XAvsjKuSnF3w
	 4ndf3yd7WKwBHrmhosskAsyJY082pefBNKGPm5KBFVqEO10tVQcpR2vdCFwpY7rx6bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=A0MevPUm;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 961F4606A32C
	for <iommu@lists.linux.dev>; Wed,  2 Dec 2026 19:08:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 961F4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=A0MevPUm
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-194d0c31715so948c88.0
        for <iommu@lists.linux.dev>; Wed, 02 Dec 2026 11:08:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796238492; x=1796843292; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0hmDxe+a4HWCEGn27L7lCI6H5Wuc7edq8Cp6KM/fwi0=;
        b=A0MevPUmQdzfalwd5DQ3ENQFr0ZGCQp6pMxG+RWT12c1C8pt51IgfsFU/E00qZPICb
         cwjaYCeRN/IpoAw/EvU9krrl3MJZBWZQ/OeLC/XTRwroUBVJ70EXP14ytMJZ6IJyspiA
         h+VSJ+gqWe2Zpw4EG5xPANDYLgxoBMJ3lMu5hh5iKBSLfHBGl28Xt2mId55XlQAY3Xm5
         IwvZEFzX3wKJSlYTWPDUprj/pr/RSB73UMH0kNhFp4t5MOsZZ19AW8dtEWLz39jFDXyX
         VQdlNlqg+mgGOXd2ubp8qsQVLcY/F1FO7BnPb/Zo5Xe6QECNVhgNucKBkZ8qI1DzFMfo
         3qow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796238492; x=1796843292;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0hmDxe+a4HWCEGn27L7lCI6H5Wuc7edq8Cp6KM/fwi0=;
        b=Xs/inEw60bbtuD8djIaxgtVntvWCTIu6CgvE+TqUsA1rS4Je8ZciRheoyDoWWADbGV
         wjrJ8a/FIW1dlm5+tmON0joOBApjKk20mpYpL2LVPdFcTmzI/5iNsU3zRQjwhqyS0SYY
         1ZXiggrfi2388xbw3YPmX/vJ0Vjp1MqKhgXM52HoOpgLuDCrKUb3ZsCF0gEGehxL8+4v
         89GM5Zv/HkSoHSCxwR6oHXQh3ITFEOSR0CmK1FHBLzE/7niG3DWX1gq73u+/HrOIndgA
         L2xG2wv1tuvtoljx3twTD0PzF79h78vfYsZKYpfeHmcnzFO7Gaf1WTvTdl/OD7bMO/Is
         Nlrw==
X-Forwarded-Encrypted: i=1; AL+hErEOqmIw2fB5ak9LA1fx6r782cU9pRcvx8sw6HrxMbHtp7Hx4ok+zeyPwoZiLQryNYVRSC6b/w==@lists.linux.dev
X-Gm-Message-State: APuU4Z9TPp2hCmzUeFB/ln+VxTIvCGG4TGXVtw7eFWOCXPBoJ6X4PMKv
	1yesDg9PfNqmSz+ZilvKMdZIvyjMavyN5ywH0kRZWJlLDd+y3g1+03XRjV+vDBNhDA==
X-Gm-Gg: AZFdTZcWh9Up3XSK3fGpYCaWgMcc0PXRMc2ZGoYFjt1AWXbnuwjIUp76H8D5hxlMmnp
	Xjrt5ilkRJY0xNo97Oa/1X4t3K9S+EWJ612PnZ+DpJiO9oqzN7ii6Tui+EgQ5/iZq/RSCwd11k0
	HS1pmlf6a3g+xHpmGi/RM07qjx2/ucN1iJ7UxuTWMEVJjPhvcX62haiPQZnp1yb4QwmRfVS1rYl
	TtXyjPcJRyxVv+YHeA5OBr/2dUGgg2+eS+tjNhrixhQqjZuLQO/j90OWTcqzAcUrASa+DpnUCQY
	nxTsBSjztyXTAb5NsxhF2ZttpZUHVK6jCx/3sc8FNTF7IW+a8Ut/UPduC6h+ZCvfDxjI568vfka
	2s2qQcIrskkrm9IiFhaJeY2clL/WD63caoh8T3ZSuK9yCCuD4JEOwUtnzFf7+7fl5z/oj0CFysu
	mdcKfQ1FY+itv/JJDyv0GF1VM1a11RF9H/mTFJExm2rte2qRDahLFia1VZuZySlzLjB1/qdVu3n
	dqbFC4d8A3UMqpNFxIqEuBVyOI7Hmg3ujdfSA4Tpd/LZuWZSyptwWjhqkPaHJsu2LYAQNlH9vM8
	GBWCWQvma6g4SzdN+iQGKPeDsN6secEYaxO/c7GYMQsgR+uWPadFhQQl6mWKFGD+YVM=
X-Received: by 2002:a05:701b:221c:b0:15e:608d:75f8 with SMTP id a92af1059eb24-1b5ce3e1e21mr29234c88.3.1796238490763;
        Wed, 02 Dec 2026 11:08:10 -0800 (PST)
Received: from google.com (105.211.142.34.bc.googleusercontent.com. [34.142.211.105])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm207906509eec.3.2026.12.02.11.08.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 11:08:10 -0800 (PST)
Date: Wed, 2 Dec 2026 19:08:02 +0000
From: Pranjal Shrivastava <praan@google.com>
To: Samiullah Khawaja <skhawaja@google.com>
Cc: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>,
	Lu Baolu <baolu.lu@linux.intel.com>, Jason Gunthorpe <jgg@ziepe.ca>,
	David Woodhouse <dwmw2@infradead.org>,
	Ankit Soni <Ankit.Soni@amd.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Kevin Tian <kevin.tian@intel.com>,
	Alex Williamson <alex@shazbot.org>, Shuah Khan <shuah@kernel.org>,
	iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org, Pratyush Yadav <pratyush@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	David Matlack <dmatlack@google.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Vipin Sharma <vipinsh@google.com>,
	Nicolin Chen <nicolinc@nvidia.com>, John Starks <dev@jstarks.net>
Subject: Re: [PATCH v8 04/18] iommupt: Implement preserve/unpreserve/restore
 callbacks
Message-ID: <axBsknxoYx0KMLuG@google.com>
References: <20261123044949.3610702-1-skhawaja@google.com>
 <20261123044949.3610702-5-skhawaja@google.com>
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
In-Reply-To: <20261123044949.3610702-5-skhawaja@google.com>

On Mon, Nov 23, 2026 at 04:49:35AM +0000, Samiullah Khawaja wrote:
> Add iommupt ops for preservation, unpreservation and restoration of iommu
> page tables for liveupdate. Use the existing page walker to preserve the
> ioptdesc of the top_table and the lower tables.
> 
> Preserve top_level, VASZ and FEAT Sign Extended to restore the domain in
> the next kernel. On restore, the domain has only the preserved features
> enabled and all the other features are zeroed. This is ok since the
> restored domain is made immutable and can only be freed. A kunit test is
> added to verify that the IOMMU domain free can be done with trimmed
> features.
> 
> Signed-off-by: Samiullah Khawaja <skhawaja@google.com>
> Reviewed-by: Lu Baolu <baolu.lu@linux.intel.com>
> Reviewed-by: Ankit Soni <Ankit.Soni@amd.com>

Reviewed-by: Pranjal Shrivastava <praan@google.com>

Thanks,
Praan
