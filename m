Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796049135;
	b=teTIFSwrx9NldTHsIsKSB9lp7Ym17dBaywMzD0YoY4+xcjFir3iS/tgUR+vcBqtqL50d
	 0o7LaW3AyoPaaZNh/svkvByAJGKUs1GF5InutN5/5rUCd5fOQxt88gI3gnv1ofI9cpKKC
	 b7eR8ZWepkYBq2dcbWLk04SuB8DFc0HODwkytCnp/6LGbj7x+mTwASyHhv8i8oYurmWB1
	 S1nx7bBV+8p8Xt0BTggPWECnxIr41ZPWUUxhuj9u486VohovmDT/angQK3hem1RllBEpB
	 UYlxqiB/zPqCrB6Cvop81sS0Su6UUqVEfc4YqaY9iStb2veQeFrXluISCh4RgIUDQXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=0RY120uqtNh8tgrFyUZ3RlZdwqk54jaLcqlya5UQp4w=;
	b=DQoZx+qbnblM/KZ+oJwDLS/ilIXCK9Ab49NvdD7LXYXpUn+wfabYcN9+VQ3p/hXciY2w
	 EgxyQmSXtq29Vy5pkRXHSCB+p8KrnR22o/aynuDLDeYemMU4gEUnoxAGA4p92dQuOQM0v
	 ACoN73TmZjpgDRA5oAC835N0HuIL2bAWrcyIh/gX7kd39gWNddYTNA8OlLBPLcxvf0D5H
	 QJOsUYkiS7uI/Pp/nq2lITWYbzyuJKN68a0M+Mhpa8LKS43Q2I6WFQXL2P2adyjtxudy3
	 YKtHkhkx9znkPUGUu1Rj8X76RcYHldDYg2v3I9HS7O7UeZwqBlDQVRdQmCi1BSw1xeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LK09tfFw;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71D8F606A320
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 14:32:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71D8F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LK09tfFw
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1ae7fc5681dso46142c88.1
        for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 06:32:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796049134; x=1796653934; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0RY120uqtNh8tgrFyUZ3RlZdwqk54jaLcqlya5UQp4w=;
        b=LK09tfFwrI3ZOKl3Jtm4r4SHcRlUnids8Ibx5hA44ywtpX1HIdwjslOBJqDdaMTgOQ
         sOiNh4BBIlFskwt65ifoJzrAc7c2ss+3lEukwwjVkAsWD9576lNRlWy9SAbU60hjXU0b
         qMeoUSQ02g5pWKnHMgNtKlhnPWWeI2khBHNPzS81awz2r2aPuP2XmWYXpbcbkJDw0Mc+
         TrUAzskHp7Ln5j+WpiRweg91O9cFBSBtHScNh7pyn5NluUGwcroEzjS8tfQiFMGEam0y
         UkueUot8WOVOeo7cMiz4noEIgR1xyErRpAPdnh5Nz0wY2nlwhPSnI3habzrLP14AzQGA
         cyZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796049134; x=1796653934;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0RY120uqtNh8tgrFyUZ3RlZdwqk54jaLcqlya5UQp4w=;
        b=mg3qz/AN/vF/CoNAWjICWZSMQN7rwn4RvQ+9QaNyfSMfdiX5UXMQOR0owfEw6rKzQG
         xuuBzaqlZI0G4n1fSqV9tHDEJL9mMA0vmp2YytrGdo6n5bGKEx/ErHww03se9XYz9ir6
         Z0wPOgECytVgnpudxmKy6Ex8h/tfB942+WX+8fgZXdQxgYO6+IBN3y0gKQG0bnUmVYmz
         sjCYn3hVj8U7MXaj0IlcogJGN7lR2gbXi6ZBkXOJ44DwnP3JgcSLyul17l4ZYCYpTavZ
         Ktj103O4YnufhTtmM6C+UuEkc64WKRnMrEwnHdQzlIviaEQPs6HtT/wZT1MjFP7a8Dhw
         iDAg==
X-Forwarded-Encrypted: i=1; AL+hErHlxdJOJDeCBkztt96QpZOlJLweiDqc+LR2C3Jz/Gf84eSyuWEpNcv/K0kTbuBJbAxWsqbf0Q==@lists.linux.dev
X-Gm-Message-State: APuU4Z9r2V2Tf1aLxcOvXHeHDNNGSVlwaq5A4taYH4gtUj+rPMWxjnSK
	uvgh2MklwHGBsoVtONxwrWUGSQ9o7rYud6+uJqjM6A+vqYGlp+aME7MVY1Y0LqWc9A==
X-Gm-Gg: AZFdTZclcnNnPMIm2miuV5gStKZBJufd/FrVyxyZXdB9cA4uNjDmGLyCR8PxrSU19VO
	25NUzzOdkuKVCih9e40APEM7l+ZmwFSADL4bjiYo0VOr3c/GdUxrtlx68vbJCY0kK8j3O/kJ0V9
	SmQgKmfnX9NFwcUhjAvUp5P/O0Q1RMZ1G8bgpbcgbHmYHexrAgP/nlpFazvNfR3kxZLFYYvJyTy
	konEg/vIJLkAoMUrDrwEfO0+UNuuNPcfdAsckIPkQYfYhBOmIca8zBlO4GxfTfk0OoEeG1tOoQ4
	TKlptK+GDAOdSpfoMcRohKxsmUvbQSGRzckNeCrAQSnrvwM3pMCyGRzPGQl2jkMqCNPOKVrZd8F
	RuIZnrwhE/hLV0BlXtd+j2UmOw8J8MZWr4EBRpfTNfGNGmG4VVmTiEdGQhsjxRIv5z8MU19jMl6
	igayadWftZSNyHb96az3KjwiMCed8YuRDyt+nJZjDLfAVztdxRjr1HD+xRkh9itusNoCvtyC7ay
	whcar+K5EfogvxU89+on9OPJHjRWFkr/nH2nH/O+A/76WUfBMp2e+xMkS8dBwhmB3nY7CnGi0MM
	US4J4B4YgD9w/z003Cw8Qd4TlsQSafGrRrE0o9raegBc53pfgNrCrJVffyBaS2QMiqcT
X-Received: by 2002:a05:7022:7e8c:b0:137:e62c:421c with SMTP id a92af1059eb24-1b563de20e4mr6371205c88.4.1796049133538;
        Mon, 30 Nov 2026 06:32:13 -0800 (PST)
Received: from google.com (105.211.142.34.bc.googleusercontent.com. [34.142.211.105])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm171079515eec.3.2026.11.30.06.32.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:32:13 -0800 (PST)
Date: Mon, 30 Nov 2026 14:32:05 +0000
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
	linux-kernel@vger.kernel.org, skhawaja@google.com,
	dmatlack@google.com
Subject: Re: [PATCH v3 0/2] PCI/ATS: Disable ATS when ACS TB is set upstream
Message-ID: <aw2I5deMbjmUbs2G@google.com>
References: <20261120002311.394649-1-digonzal@google.com>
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
In-Reply-To: <20261120002311.394649-1-digonzal@google.com>

On Fri, Nov 20, 2026 at 12:23:09AM +0000, Danny Gonzalez wrote:

Hi Danny,

> This series disables ATS on endpoints when an upstream bridge has ACS
> Translation Blocking (PCI_ACS_TB) enabled, preventing ACS Violations on
> translated DMA requests.
> 

+David, Sami

I'd like to discuss a tangential problem here.

AFAIU, today nothing checks the upstream ports' TB before enabling ATS,
so once TB is set, every Translation Request and Translated TLP from the
endpoint is blocked as an ACS Violation. TB can legitimately be set by
firmware or by "pci=config_acs=" in the current kernel, hence ATS
enablement has to respect it regardless, and I agree with checking it.

However, a case where we kexec (not Live Update) into a new kernel looks
like a separate problem though: the previous kernel set TB (e.g. it 
booted with pci=noats, which makes pci_std_enable_acs() set it), 
and since pci_enable_acs() keeps existing bits, the next kernel inherits
it and can't tell it apart from a firmware setting. I don't think a 
plain (non Live Update) kexec should hand its ACS policy to the next 
kernel. 

I'm wondering it the outgoing kernel should restore the ACS control it
found at boot when shutting down for kexec? That might need
pci_enable_acs() to remember the value it found, but then the next
kernel would start from the firmware's settings, as on a cold boot.

Thanks,
Praan
