Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796974537;
	b=xybB87+4qPcN8cMBWX+4J+Fl/wneirhoub8W3sJlrDb3tVesWTbTRz7Getc06l2pM6cW
	 GUhsf+3IFQQED9YgG1PqIgxqxJY6wt2w9InZvWpCB0XH6GzAiQLUvjOwzpKIjgHGo2K9m
	 20Gp6WxRJD+rcyS9SDnAWl8PJ9AGWVm66rOSaV0X2KTbz0J1ztifP82nDU9BoLr6t1NCg
	 aoiothyw5BBUSl7yTEnc70BBV2aoU9m/dM8msyTEcdMe3CV4Py6RDxKd+mtZfp/wvRZdg
	 jcOe1yrh3xzLHavdSxDofAzGLj/Tn63Fuj3eIlHuRt+wko9ea13sSMdNceIR77OuuxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974537;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=v0eLoHY+lAY81aIkOxiMGUiOjA+89pmLnSMCmJAGBWM=;
	b=j3LzTJCBfHqlzVIv7B0X0bBChgOt/zpGM0E9TwehgpkYvpkjknlSUzYfN6Tra+yygwUt
	 e7HnY/cxxEVSCsf9WGP6yCB3dDcjzlEXKwl+WScejgztEwsXx0z1xbSIAaSNjiIqt8Vo9
	 Mhn413QuRdQNqvLB9kNCSAR18OrYcAz58+cF4F5YP5Vfdfu7Rsm7imHhij4eShL8hXJMi
	 Zwm8xAVk/ky7wqxqiJ3Tis20EMk88sCWixFM3s+ZFELmTxECT+XDLkgf54GVv9erc/iPQ
	 IX7n9zmXdrs1y8HuKmkgU/d322GU5jlqySvvcKIsgZ6CvXGqubEYGm7wjzQ8A6n4ifQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=fn8Qmcm2;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=VhtsQyE4;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEF35606A325;
	Fri, 11 Dec 2026 07:35:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEF35606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=fn8Qmcm2;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=VhtsQyE4
Date: Fri, 11 Dec 2026 08:35:32 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796974534;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=v0eLoHY+lAY81aIkOxiMGUiOjA+89pmLnSMCmJAGBWM=;
	b=fn8Qmcm2qVsArY9Q0eDHjpZfun6kE1/GkyiuTbdRhO3GzOmyoEW20iwfL6SjbZopj6Z4/e
	d8Svyz7Merpd+FkleCHg8fj2vX8DxNkydUS+NvKdZagl4uSEUB2HGF6SHl0Cp3/CJtgklP
	pX+QxPzHrlqRG7v6RC6uDqgrg4jJRSSgDu86SOa+PKgCYGkjMWLgr/E/QIJXoy3VwzPpze
	5mOqe415shQ/E+mfnlVHqgviqin91miu5q5fDuSRY59KT7v/jcyRMmoOF2qZc502FaKZpG
	m2Frd3QNIA4hc0n/2xnYNGD21jdmyP2XA6tqOdO9ZNwI8FIgxIuuLeYTw1bK0A==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796974534;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=v0eLoHY+lAY81aIkOxiMGUiOjA+89pmLnSMCmJAGBWM=;
	b=VhtsQyE4BWE+ZJOf8Q3yhkgq3SJRqYbYcq6yL2R4BM4xAY23XbDfcNwQHB7x1qGS/SrHuY
	c5yDM/hOjY41hRAQ==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Kris Pan <kris.pan@intel.com>
Cc: florian.bezdeka@siemens.com, baolu.lu@linux.intel.com,
	bhelgaas@google.com, bp@alien8.de, clrkwllms@kernel.org,
	corbet@lwn.net, dave.hansen@linux.intel.com, davem@davemloft.net,
	decui@microsoft.com, dwmw2@infradead.org, edumazet@kernel.org,
	frederic@kernel.org, haiyangz@microsoft.com, hpa@zytor.com,
	iommu@lists.linux.dev, jan.kiszka@siemens.com,
	john.ogness@linutronix.de, joro@8bytes.org, juri.lelli@redhat.com,
	kuba@kernel.org, linux-doc@vger.kernel.org,
	linux-hyperv@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-pci@vger.kernel.org, linux-rt-devel@lists.linux.dev,
	longman@redhat.com, lpieralisi@kernel.org, maz@kernel.org,
	mingo@redhat.com, netdev@vger.kernel.org, pabeni@redhat.com,
	peterz@infradead.org, radu@rendec.net, robin.murphy@arm.com,
	steve.wahl@hpe.com, suravee.suthikulpanit@amd.com, tglx@kernel.org,
	tj@kernel.org, vasant.hegde@amd.com, vincent.guittot@linaro.org,
	wei.liu@kernel.org, will@kernel.org, x86@kernel.org
Subject: Re: [RFC PATCH 00/10] genirq/cpuset: Evict unmanaged IRQs from
 runtime-isolated CPUs
Message-ID: <20261211073532.KVnfCLxJ@linutronix.de>
References: <20261130033709.2704805-1-kris.pan@intel.com>
 <6335f0ae6c267abd28a5446f6a3b2d482206b496.camel@siemens.com>
 <20261211022149.3041103-1-kris.pan@intel.com>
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
In-Reply-To: <20261211022149.3041103-1-kris.pan@intel.com>

On 2026-12-11 10:21:49 [+0800], Kris Pan wrote:
> Hi Florian,
Hi Kris,

> Thanks for the LPC / RTL summary and the stmmac pointer!
> 
> Just a quick heads-up: this [00/10] thread was an accidental WIP
> posting that I retracted.  The cleaner Phase-1 RFC was posted earlier
> this week [1] (sorry for missing you, John, and Sebastian on Cc), and
> Thomas just outlined a 9-step plan to rework the genirq / vector
> foundation from scratch [2], which should address initial placement and
> driver affinity hints centrally in the core.

Thanks for the update.

> I am reworking the series along [2] now and will make sure the three of
> you are Cc'd on the next posting -- and please feel free to Cc me on
> your /proc/irq timing RFC as well.

Oki.

> [1] https://lore.kernel.org/r/20261208064413.1613273-1-kris.pan@intel.com
> [2] https://lore.kernel.org/r/87mrqei5u8.ffs@fw13
> 
> Thanks,
> Kris

Sebastian
