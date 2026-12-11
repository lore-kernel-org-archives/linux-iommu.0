Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.63.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010344;
	b=NP+38sT7320WJJ8C4BKi8GsRcq/KcbL8txb6lXDyWMFnhCP4A8SSh3kTc3dgU9TuACN8
	 CjhUglRIpaN6ZJNwyoIpube7dEGjfGmpi4RTmaM4RjZuh6eKmmEE9vqjWIbCJAkxciHjV
	 vMXaaNg2/6EEw1s6l+IA9G035t9VFYIUoE0dI+MCVPpJv/X5Tn2fRoKpVpkv7WctqWYn3
	 eKHQGzEgL61lLob6Evpk4T5/y1Gh7RCJNsNFRzzLd+GREMV/Vj5IGPgeCDiP3zBZZ0lVK
	 SEtWLmWRvb0473NOeIrpXcuBu5nz8NMBFvD0fls24KKKozQSxQEaveDvvd2Qd8sNazQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010344;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-NC-CID;
	bh=gxLcTyKb+GW14LfsGXeROT6vTu654ELftr9Mn8ymMNg=;
	b=WcWGEjza835O11pzv0rxwOPqANWpQebrMpXoyIpg2su9T0+XL+vkCCowz5jl+8bokmFA
	 oExX7DKTkzGDjQuomBi7YV+LrJJ3guqNv1oxtgSNGwxkMIWDFYSzAqezdmiN77iK4gAMI
	 +LSUDYT62vkMHykTLPw/tXK5/7vgGHEAzm2aKAl3Aeh438hqIgyA34qhEjDRDdCaBm3LO
	 Ww77fNzajgQKo82iRQ3s66zaBExAUyo3whlpnfl9hVhWdEkInhPHNxUTFU70jhdZWaVE3
	 cg71pA65yMh9EI9YG0LNANFMNb4jBT+TRkKeCP/OBzZ16PM8dHH2GfNRPOXGxsM+Zbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=lnPsO45J;
	arc=none smtp.remote-ip=188.68.63.102
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.63.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 040EA606A33F;
	Fri, 11 Dec 2026 17:32:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 040EA606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=lnPsO45J
Received: from mors-relay-2502.netcup.net (localhost [127.0.0.1])
	by mors-relay-2502.netcup.net (Postfix) with ESMTPS id 4jmGq90HR2z6MQW;
	Fri, 11 Dec 2026 18:32:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1797010341;
	bh=xDYBAzkGHy0WBM0fCt1StznaQ3soXVQ/sYpQG/imY6k=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=lnPsO45JRN6yty6utp3Wk607+Kdh0PtrzVcBLQbVoqNQo5lHLTbGE+mG+Dpj5uiwC
	 nlGCsyiDBYOWyAW85vg+yvcC1uvBlWZ+FJD3yTRe+RulfCtfg4/0TlU7QvvwemXO/u
	 kQjL5ZhkNAHpQROMnlYv0YyvrYCbhrGaqY54doeFk0rdl06EQMvztbn3cw6M5KlIg2
	 KvDIY4eNzOqsMHblPxPUx4HyADpwy8kooWXJt/URbDkUx3FLkxV88cEtk8oYyn+kKr
	 EiSNPoIBaH1zpSFFtGcq9lyv+JDucQ75rEA+CqU5KQrWGrFaOgEiVlqY5uGjoKdkjj
	 6eUgC/yFPntgw==
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-2502.netcup.net (Postfix) with ESMTPS id 4jmGq86cw6z4wdp;
	Fri, 11 Dec 2026 18:32:20 +0100 (CET)
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jmGq70kDmz8sZd;
	Fri, 11 Dec 2026 18:32:19 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id 2B74D5F790;
	Fri, 11 Dec 2026 18:32:11 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <08c27b53-a8bf-4868-aa12-6648bed1df17@leemhuis.info>
Date: Fri, 11 Dec 2026 18:32:10 +0100
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [REGRESSION] iommu/vt-d: Haswell SATA DMA faults with 2MiB
 superpages, ext4 corruption
To: =?UTF-8?Q?=C5=81ukasz_Sobala?= <lsobala1@gmail.com>
Cc: David Woodhouse <dwmw2@infradead.org>, iommu@lists.linux.dev,
 regressions@lists.linux.dev, Tobias Laas <tobias.laas@posteo.de>,
 Lu Baolu <baolu.lu@linux.intel.com>, Laurence Oberman <loberman@redhat.com>,
 =?UTF-8?B?xaBpbW9uIFBvc3DDrWNoYWw=?= <70sp@protonmail.com>
References: 
 <CAMmVqTEjaOnCvWHG2PWKeJcFa8Qn9rVhYpSUcw_kv3KmEXP+Ww@mail.gmail.com>
 <CAMmVqTEg=iT5-MqKZpr3iKepk3RZH2qAUQJjB6ihbuFLbxAJBQ@mail.gmail.com>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: 
 <CAMmVqTEg=iT5-MqKZpr3iKepk3RZH2qAUQJjB6ihbuFLbxAJBQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-PPP-Message-ID: <179701033154.549328.9675366601446254578@mxe9fb.netcup.net>
X-NC-CID: 4hpv4t2IrQfLNUG1TvuLyn5eZOm2VdWxBwBTkpVdtpKfyNUdME8=

On 12/11/26 18:20, Łukasz Sobala wrote:
> 
> On every kernel above 6.14 (but I tried running 7.0 most), my Lenovo
> G50-80 (Core i3-4030U,
> Haswell-ULT, Intel 8 Series AHCI 8086:9c03, Crucial MX500 SSD) gets
> disk errors during large writes.

That sounds a lot like the problem that this recent patch tries to fix:

iommu/vt-d: Disable superpages on Haswell when integrated graphics is
enabled
https://lore.kernel.org/all/52E424E0-407D-40B8-BEB7-B1EBBF504C55@posteo.de/

CCed a few people that were involved there. Please take a closer look
and test the patch if it looks like it might solve your problem.

Ciao, Thorsten

> ext4 then remounts read-only or needs
> fsck. Every ATA error comes with an IOMMU fault (Ubuntu 7.0.0-15):
> 
>   DMAR: [DMA Read NO_PASID] Request device [00:1f.2] fault addr
> 0xf7000000 [fault reason 0x0c] non-zero reserved fields in PTE
>   ata1.00: irq_stat 0x28000000, host bus error, interface fatal error
>   ata1.00: failed command: WRITE FPDMA QUEUED
>   ata1: hard resetting link
>   I/O error, dev sda, sector 32819200 op 0x1:(WRITE)
>   EXT4-fs (sda2): failed to convert unwritten extents to written
> extents -- potential data loss!
> 
> All fault addresses are 2MiB aligned, and every failed command is a
> 4MiB write. There were 5 such errors in 2 seconds, and they continued
> after the link dropped to 3.0 Gbps. SMART is clean. About 60 boots of
> 6.14 show no errors.
> 
> Booting with intel_iommu=sp_off fixes it. I tested that on Ubuntu
> 7.0.0-38 and on mainline 7.3-rc3. A quirk that turns off superpages
> on Haswell fixes it on 7.4-rc6 without sp_off; I have a tested draft
> patch if that helps.
> 
> VT-d units on this machine:
> 
>   dmar0 (graphics):        cap=c0000020660462 ecap=f0101a  (SLLPS=0)
>   dmar1 (SATA and others): cap=d2008c20660462 ecap=f010da  (SLLPS=3)
> 
> My guess, not proven:
> 
> - Haswell VT-d reports 2MiB and 1GiB superpages but faults on them.
>   The same fault reason and SLLPS value were reported on an i7-4790K
>   in 2020, with no reply:
>   https://www.spinics.net/lists/iommu/msg47337.html
> 
> - Up to 6.12, domain_update_iommu_superpage() used the minimum over
>   all units, so the graphics unit kept everything at 4KiB. Since
>   5bdd86ec5d19 ("iommu/vt-d: Remove domain_update_iommu_superpage()")
>   the SATA domain may use 2MiB. Larger I/O in newer kernels (ext4
>   large folios, 4MiB max I/O size) makes such mappings common.
> 
> - Two Haswell MacBooks show the same symptoms:
>   https://bugs.launchpad.net/ubuntu/+source/linux/+bug/2165433
>   https://github.com/omacom/omarchy/issues/14160
> 
> Is such a quirk acceptable? I am not a kernel developer, but I
> can test patches on this laptop.
> 
> I used an AI coding assistant (Claude Code, Claude Opus 5.5) to help
> me interpret
> the logs and the kernel source and to write the draft patch. The
> guesses above come
> from that analysis. The errors, the register values and the boot tests
> are from my machine.
> 
> #regzbot introduced: v6.14..v7.0
> 
> Thank you,
> Łukasz Sobala

