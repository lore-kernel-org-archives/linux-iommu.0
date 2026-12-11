Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975795;
	b=YxwFbMJqzhbhzoLJoy/z8gzHwjh1T9m5Knc3ct+KLGAUGuaiQRZcFny73T/i60452igx
	 xqOZB6YOg8YS7Up3jgKISeEGVh8qqrWSNdGMytAVrDF0kDy8FswyzyvH7QE4nkBamLD/f
	 Jh37xcGBeVWQJjOLQKgv1IyImCtl4f4fI3Pbc+xQ/2VyRdBbC62vWwWYsIRy4PfQob0Fe
	 k+4H3ejzMl73KLbIrT76dMPODgAKu+Cult+xrNHx38eiF18m1PVX0vIQbw/9foVTz8QoR
	 vVJrLGbvXjtqoWhOfMEFNSJ24zIBQrajduHFiOj/nQcd9MyFOEQ17MauLvgH7wFlRmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=qF2CkRKEMxrgEY8n4/c9u3p67Rp7+ZV+hXqeHUjQ2uo=;
	b=fYreURVw54j3i8MzcSgVM8dtY5uyEM66Z5tUL9sAZJ36h5MpaSdLS9/MEbdQ4ugJvAP1
	 2J+cHP9WhrH2W8XxFgER0qdkjj2fEC1uGyOn3s82L0R+S29BuDCTtgtdYZvOmIidx4XPo
	 vxUdVduAz8JV+MkUK9TK0a19FQB8QTcShMQkGNRCyrnEKg9Wg/1RJbGfuYrRUSyPWFtY/
	 Ew7tUJSEMYGOkW4HYmSxeX5o185x20UJ8zOTEETT1cxj98Hst162WDhik4TJrD8yDhsII
	 8C88XKm44FKW9SUZwz7l1DMwnaN9voyMNfzLpS//BH7FlJx+42HZTshbc3Q0/qSJQuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f0c2UU4K;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DDF0606A32E
	for <iommu@lists.linux.dev>; Fri, 11 Dec 2026 07:56:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DDF0606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f0c2UU4K
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f146d5607aso49175ad.0
        for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 23:56:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796975795; x=1797580595; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qF2CkRKEMxrgEY8n4/c9u3p67Rp7+ZV+hXqeHUjQ2uo=;
        b=f0c2UU4KGuNa/qeEsmclnO2kvSvrnR3D5uRp9eyMyq9D7oIMiwBuI2XSB4XHRgBl7q
         iueqMYTrMbedCARJZkinM7+QHbbtJC8RZpl4wEtcFOEcEmeg/ytjAIMocQTHnX7aQgLQ
         4xN5oauz9hVPsag9XU1h+zBCiQPK/oPLqGQNUF4NxyzVOpXSBM97nVXhpuO9ROBpg1YS
         46f6Wzc0HoVdP8bfZ1hqR89Lx1oZR1tVsnOEwE30VM71DeRfMoxupcAIWK7crNHzaj55
         eLTAkSrY6Ip/PSwKO4/l2SnrBtRCJ7Q1l4if540tR7ZF59yRWfxClQ9QmOMwh6S+KQNA
         xBlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796975795; x=1797580595;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qF2CkRKEMxrgEY8n4/c9u3p67Rp7+ZV+hXqeHUjQ2uo=;
        b=01IA9v4H0jQQLeVJukT6FMd2Qg1eV9cFRdKRjcE+/asMsKBFcMUqTiAr7ESLtqXU5S
         iriJcWQ6TdCaR5/CXhoZDZvzcYorPc365YzwhC0mWOL+IzjqHOU/RJm3+zVwdeCfc8ju
         GfKbGjwKfXoXBgQ0AZmjTqqkFqss5ipceTU1VA2HU0Pz4ltJc4sTGxuiMmIB+x78b3ol
         STL1qPLPvtY6W6J1Bm9j4gJDDvBk9r06RMRC6QeCype1OFOT28x2j9uOFHdvlkma1G36
         sknf7hSacbVm/1Pf2Kmb7trWD8IC8mGh+4yZ4R+2++P2M1KvcDDaG+D1euJ00qMxxI8S
         I0/w==
X-Forwarded-Encrypted: i=1; AL+hErHv9hKVu0Tw4AQdX7DMol7jCPNQek/FJiS+fk8Y3jpUwSBgB92ZlbqxwR2VU0ekRYcx2wGrHg==@lists.linux.dev
X-Gm-Message-State: AB4q+uEuQQrQuro1rAiKIdL4NhVLC5dWHOjfGl7h86OazvXg4D27oIck
	eAbvDfzQhuxRh/IxqnDc9g1dcCenqHOc744XQMIFlTCxSwqrtcolekpMUfobRcxAtw==
X-Gm-Gg: AZFdTZeXwoqUWbdDoeppWVk9nK0QcNMyo/vIlyOSK2Vjvd9WGu7C65N0/YD2imSqiEs
	eF2LjL7gzAaMYbC5oojqrAGYWXLP+vzS9dwfN+6H/j+no1njx/Ns11Cg0CCENxZyvt8BEkaRX+9
	vvB3tTP3V4VHg1yRr3/dFvfQJiIoFZLbSUM5tGIHb7YUZP0bcAQqt9Z6QB3kxfKgUnTLiPsFlMs
	CEX6kbbIdnOO4Fv94GwrFuB3XY5eK79C60epLIHqEC0xitGTseNm713hPqAvK4lNlk5fwdrLc3/
	1l3VCwATgh3H2jZ+jCsNFJklhAVTyshJGwi09l4aWa1jJKF1u3KyKO6ouGBvdcZ5vGPxaTN16x8
	f3kb9STttPAx8UFvm97IeZJKJeFD1zG8WhtzaT3PxmmZiWWZgwndjhUFkU7jB0lW89unrWD9YwV
	snmhdMyYjGIpQDtXgsUVZbFjRxIiU17qmokw0R+/l6+1IuDzi/so7vbuF/bfvTSqrC0/YB5bMAM
	w2TjL/0qMBmbBGeITax6RVW3oFbyURzPsGyXrudJbdEwpVViQpQgsBuT2ZFTZPQmFueUT8GFxhI
	cJcLvvPUsQmo0W1ifQP+1T07CynlE898SNhd1pkDqOSTXnGzu/s2VSVQGRxjJxDKbTnWjGrEnGz
	UX0206666sftj
X-Received: by 2002:a17:902:eb8a:b0:2ec:f228:764d with SMTP id d9443c01a7336-2f48754ba1dmr425945ad.18.1796975794288;
        Thu, 10 Dec 2026 23:56:34 -0800 (PST)
Received: from google.com (105.211.142.34.bc.googleusercontent.com. [34.142.211.105])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b90b9cb2sm1652693a91.0.2026.12.10.23.56.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:56:33 -0800 (PST)
Date: Fri, 11 Dec 2026 07:56:26 +0000
From: Pranjal Shrivastava <praan@google.com>
To: Danny Gonzalez <digonzal@google.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>, Jason Gunthorpe <jgg@nvidia.com>,
	Nicolin Chen <nicolinc@nvidia.com>,
	Lu Baolu <baolu.lu@linux.intel.com>,
	Kevin Tian <kevin.tian@intel.com>, decot@google.com,
	sheenamo@google.com, linux-pci@vger.kernel.org,
	iommu@lists.linux.dev, linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] PCI/ATS: Disable ATS when ACS TB is set upstream
Message-ID: <axusqtwAIAqVE2gq@google.com>
References: <20261120002311.394649-1-digonzal@google.com>
 <20261120002311.394649-3-digonzal@google.com>
 <aw2Gvmpwj90pM5Rm@google.com>
 <CAH1CuA86jWbK+ZOX3TJHBc0jVew+Je4Pws2ZDtLofP9qQ9_=DA@mail.gmail.com>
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
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAH1CuA86jWbK+ZOX3TJHBc0jVew+Je4Pws2ZDtLofP9qQ9_=DA@mail.gmail.com>

On Thu, Dec 03, 2026 at 01:14:37PM -0800, Danny Gonzalez wrote:
> On Mon, Nov 30, 2026 at 6:23 AM Pranjal Shrivastava <praan@google.com> wrote:
> >
> > On Fri, Nov 20, 2026 at 12:23:11AM +0000, Danny Gonzalez wrote:
[...]
> >
> > IIRC, Leon's patch [3] has a similar walk for P2P routes in p2pdma.c
> > (see pci_p2pdma_path_blocks_translation()) which also handles the Intel
> > SPT/UPT root ports' nonstandard ACS Control that a plain
> > acs_cap + PCI_ACS_CTRL read misses. I think we could lift out the common
> > logic and use it at both places?
> >
> 
> Makes sense, I can work on adding a shared helper that also handles
> the Intel SPT/UPT PCH root ports. I don't think the patch mentioned
> has been merged into mainline yet so I don't think it is possible yet
> for me to update the logic in pci_p2pdma_path_blocks_translation()
> though.
> 
 
It's already queued in pci/next [3], thus we could base v+1 on that and
switch pci_p2pdma_path_blocks_translation() over to the shared helper
in the same series (just call out the dependency in the cover letter).

That said, I don't feel strongly about it. Keeping this patch
self-contained also makes it easier to backport, so adding the helper
here and converting p2pdma in a follow-up once both land works for me
too. Whatever you prefer.

Thanks,
Praan

[1] https://lore.kernel.org/all/20261110003353.1824793-1-dmatlack@google.com/
[2] https://lore.kernel.org/all/20261001233338.918408-2-praan@google.com/
[3] https://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git/commit/?h=next&id=9469bccaa3526dc3896cd59d4f25093fa1ae9a65
