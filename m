Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938983;
	b=XB7QmPy2AUdpeu0EFuTNi5udtYED5HeELwkLN/FCNUx/vCI74BpwTXbZkTbSxPu5gTA+
	 rC/nUoUzs0n8OrcT3mMb9vuiFbJejlthaaF4MBhOFbjOY3+0p+VM3TGz8gnKvrZHSkUIr
	 4dad/Zxq6bVKm4LyOykpF8Y+c7lQmdwp434h8LzEkPTZJ2isZQK1I1wJF3Z2RZuVUb5a2
	 h0PpGznqlRbUNL5SBVAYI8ITuzo4ss90tRB14nxUz2SRqo20BJZeK8TwSZDoaCSy7WYKe
	 S/OVeNgHwxmXL+HlAgA/hXk2joTLAA4S/DiTxKe67Dw4F6EKIii9rdczmIEAZAW127g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=RsvSysB1k3GFG1pw7HD0ed7WSMRhcgvqvuLkeRB1tcs=;
	b=ljjbmFTLa3CBfMJO36PGSwdFotd4nG/h3t2Hu3Yhi90Yt/NNeKBuUsqvQ0GD+gEwth8o
	 UO+QMb1W9TeVCA4HnQYatpV61j7+G4hzTrfEJUg3fRFcM47JPQNpwQv6f5/reUEiIAybh
	 nyHfRcoSDoV97Ovu747a/hsyE0vASF9Pt0+8gtkCfoEiAv/4YCytF1V/0tMpogi7jSM2D
	 NCwjczrKsfyOyPF60sWYkNZgf0o6YAKwPZMb3eRXqaP+WFhQu/0rN6w5sI1mRBwkRB0LW
	 cHukZOfYI63T24VtRdYl4x3rrve7b5ekIVe+a311MZ2c3d1ksJV/DQJDdUUpNnaId5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ADCMTJim;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC78C606A325
	for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 21:43:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC78C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ADCMTJim
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b8b7bc139fso105696a91.0
        for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 13:43:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796938982; x=1797543782; darn=lists.linux.dev;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RsvSysB1k3GFG1pw7HD0ed7WSMRhcgvqvuLkeRB1tcs=;
        b=ADCMTJimdmgGsbG0wD4B8l9hEu8FaIS5Fg0LXEKaL2GhS7IDU3taNjf3Marw4vpxhS
         GowWJkBDWw3rMIVgnDjdblGgf9igAGyDmqVYy337uWz3it1Bzsvmui+kYotjDM8E05ih
         D2Erkjpxqgtm+9mwGky6T4t+FtBQDvttmIb4MgrzboMaKKSN55jWb0khEsSPbmRreIV3
         vueVNRMN2KcF8HF/FXRkjNc6k09ETNtBzjtJIl04G2jAUaflvHyfsaW4jmJv4sJ8Z52g
         7Ud6yg5ja5XcaqXzQvUaEacEcJqeie5ws9Inv0nLrjjcrN83WXmR9LEMQNiHu4SvmAH3
         N7ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938982; x=1797543782;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RsvSysB1k3GFG1pw7HD0ed7WSMRhcgvqvuLkeRB1tcs=;
        b=1tjqeD5JFFD6PM1YLhL0wlB/8T3v5aUxn1oLe0JzL3HdLg2i+uOeY1UnwcrPXCk6fD
         gsLTahAszWYGGxTaPRwiWMik5GWgkE1wQKBIlPEiJfY5L7u248osbHoDNdog1P/Nd6RJ
         FT0cP4u7YBufPfoPskmHqWa/Aq18o/hmntnCxtfGYJ5CBgOEwM1cKJFIbLsZ3m/GZu7L
         DMP5xGLM/8j4Qia7o2icDmKcEmlb3MMfPFLf6zvB5x1LqLeL/qKxgaJy3h4o/0K8oCzX
         w4a/EDX8vwYo8mFO4guhqx3XdVbUFV18HbUt9+1QTqru/FsXDzFaTG+Avx+GOVhzZtzZ
         wM+Q==
X-Forwarded-Encrypted: i=1; AL+hErEZMJOvkndXPa1QTATH91Wc3vRzGOPkAPfwK6JuLqWM+b+QEzfqih4J41CJ+HZfP68StZW26A==@lists.linux.dev
X-Gm-Message-State: AB4q+uEa6KnW45EQy/DeNtMKqcxPja0tNeGX5Wla6v1TiCcJEN4wAAl6
	LLith0hFWfsejQjKQrJi9CPYZy+DJd1GjxoTrT5z3xZ+9P1XO4JMip778Al8lgKt1w==
X-Gm-Gg: AZFdTZd8HNyfJVV3V2bNpj5Tvoqj5BJTjEP4cVgh/+8j7niQMMx3lUGzS2/Lv2Cou/i
	sX4SLhvj4Sgyy4aDr2luVYhX5vaumDQnG75YCjiax15pkfuLHLMnyVIS/H4tdpVsQTk59FQKnlm
	qOxjhbMkSxy8jdBkxj1gJLE7cSg48RmIQpe0KY7p7W3WQyntiUbcM2R3icp8LH0fcTh/rJ6WAAc
	T23t0vpxL5PlpREp/jVV0XopVJdgh08Fvf+1+R3pQhW7RLm/l3b7xXn/sJB/u/nhcfsNRMGXGct
	KfO47tDcxfLm5DaRrI7WfeFcmmqsdAr0uhaj2TaxLDwaBsPkMzN/BH8WCBAhZgowTNgLi+GpShb
	J6DWXHaYPL6oV5dfsfZWG6pJ+I8OLDmpmfQTkjtYTpRsL72JdG7yxXKlAyskGbXFFCI8gksBdZZ
	Ib1a9t6Xu5/vkj4BpIFOz/W6r2RxJzwEdQpv2KS7PV+iucvP3s64C+l03FdhUUFNEzl7MjkJlGB
	CWphEOSGQOmwgK7cSDbORxWv7L5YV8zmgYWYDQFLzDHKMcMfaxqkdFFsrdzao6rz5PaqDzUKmRe
	FbUshmRryqOWj6GqB+TSj51lFZ2dxQ4ixIMcUdgT+tc67KUWFIE1HU0quOiRGibGl+q6ZFxzPY+
	AEdEXZS29Yg==
X-Received: by 2002:a17:90b:2f47:b0:3b8:5f5b:4cf6 with SMTP id 98e67ed59e1d1-3b8ba7f058fmr315365a91.19.1796938981590;
        Thu, 10 Dec 2026 13:43:01 -0800 (PST)
Received: from localhost (33.79.127.34.bc.googleusercontent.com. [34.127.79.33])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3cabc9sm180987a91.2.2026.12.10.13.43.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 13:43:00 -0800 (PST)
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 13:42:59 -0800
Message-Id: <DNHDPF0LE3U4.LPD4QTS68T0T@google.com>
Cc: "Pranjal Shrivastava" <praan@google.com>, "Danny Gonzalez"
 <digonzal@google.com>, "Bjorn Helgaas" <bhelgaas@google.com>, "Joerg
 Roedel" <joro@8bytes.org>, "Will Deacon" <will@kernel.org>, "Robin Murphy"
 <robin.murphy@arm.com>, "Rafael J . Wysocki" <rafael@kernel.org>, "Len
 Brown" <lenb@kernel.org>, "Nicolin Chen" <nicolinc@nvidia.com>, "Lu Baolu"
 <baolu.lu@linux.intel.com>, "decot@google.com" <decot@google.com>,
 "sheenamo@google.com" <sheenamo@google.com>, "linux-pci@vger.kernel.org"
 <linux-pci@vger.kernel.org>, "iommu@lists.linux.dev"
 <iommu@lists.linux.dev>, "linux-acpi@vger.kernel.org"
 <linux-acpi@vger.kernel.org>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>, "skhawaja@google.com" <skhawaja@google.com>
Subject: Re: [PATCH v3 0/2] PCI/ATS: Disable ATS when ACS TB is set upstream
From: "David Matlack" <dmatlack@google.com>
To: "Tian, Kevin" <kevin.tian@intel.com>, "David Matlack"
 <dmatlack@google.com>, "Jason Gunthorpe" <jgg@nvidia.com>
X-Mailer: aerc 0.21.0
References: <20261120002311.394649-1-digonzal@google.com>
 <aw2I5deMbjmUbs2G@google.com> <20261130200022.GX114472@nvidia.com>
 <CALzav=fu3gb+rZvFR3vUxL2+OTS=U-AKMPytwUg9i9qh9WD5Hw@mail.gmail.com>
 <CO1PR11MB483573877552E8BA44DAF9AE8C552@CO1PR11MB4835.namprd11.prod.outlook.com>
In-Reply-To: <CO1PR11MB483573877552E8BA44DAF9AE8C552@CO1PR11MB4835.namprd11.prod.outlook.com>

On Tue Dec 8, 2026 at 11:07 PM PST, Kevin Tian wrote:
>> From: David Matlack <dmatlack@google.com>
>> Sent: Wednesday, December 2, 2026 8:06 AM
>>=20
>> On Mon, Nov 30, 2026 at 12:00=E2=80=AFPM Jason Gunthorpe <jgg@nvidia.com=
>
>> wrote:
>> >
>> > On Mon, Nov 30, 2026 at 02:32:05PM +0000, Pranjal Shrivastava wrote:
>> > > On Fri, Nov 20, 2026 at 12:23:09AM +0000, Danny Gonzalez wrote:
>> > >
>> > > Hi Danny,
>> > >
>> > > > This series disables ATS on endpoints when an upstream bridge has =
ACS
>> > > > Translation Blocking (PCI_ACS_TB) enabled, preventing ACS Violatio=
ns
>> on
>> > > > translated DMA requests.
>> > > >
>> > >
>> > > +David, Sami
>> > >
>> > > I'd like to discuss a tangential problem here.
>> > >
>> > > AFAIU, today nothing checks the upstream ports' TB before enabling A=
TS,
>> > > so once TB is set, every Translation Request and Translated TLP from=
 the
>> > > endpoint is blocked as an ACS Violation. TB can legitimately be set =
by
>> > > firmware or by "pci=3Dconfig_acs=3D" in the current kernel, hence AT=
S
>> > > enablement has to respect it regardless, and I agree with checking i=
t.
>> > >
>> > > However, a case where we kexec (not Live Update) into a new kernel
>> looks
>> > > like a separate problem though: the previous kernel set TB (e.g. it
>> > > booted with pci=3Dnoats, which makes pci_std_enable_acs() set it),
>> > > and since pci_enable_acs() keeps existing bits, the next kernel inhe=
rits
>> > > it and can't tell it apart from a firmware setting. I don't think a
>> > > plain (non Live Update) kexec should hand its ACS policy to the next
>> > > kernel.
>> > >
>> > > I'm wondering it the outgoing kernel should restore the ACS control =
it
>> > > found at boot when shutting down for kexec? That might need
>> > > pci_enable_acs() to remember the value it found, but then the next
>> > > kernel would start from the firmware's settings, as on a cold boot.
>> >
>> > I think kexec without live update is fine to consider the predecessor
>> > kernel "firwmare" and inherent the ACS settings.. This seems so niche
>> > I wouldn't invest any code in trying to do anything about it at least.
>>=20
>> I agree with Jason. I think it's ok inherit settings across a kexec
>> when there isn't a specific override like pci=3Dnoats.
>
> curious - how is ACS configured with live update?

Hi Kevin,

Devices that are preserved across a Live Update adopt the ACS controls
that the previous kernel programmed, instead of the new kernel
configuring ACS from scratch. This applies to preserved endpoints and to
every bridge between them and the root port.

Specifically: pci_enable_acs() returns early for preserved devices, so
the new kernel does not apply its default ACS policy, device-specific
ACS quirks, or command line overrides. A device keeps its adopted ACS
controls for the lifetime of its struct pci_dev, i.e. even after it
finishes participating in the Live Update.

To make that hold across device resets, the series also saves the ACS
Control register in pci_save_state() and writes it back in
pci_restore_state(), rather than recomputing ACS with pci_enable_acs()
after a reset. That change applies to all devices, not just preserved
ones.

Devices that rely on device-specific quirks to enable ACS cannot be
preserved across Live Update.

Devices that are not preserved are handled the same as on a regular
kexec.

The series is here:

  https://lore.kernel.org/linux-pci/20261118223704.3286085-1-dmatlack@googl=
e.com/

The patches that implement this are "PCI: Save and restore the ACS
Control register and Egress Control Vector" and "PCI: liveupdate: Adopt
ACS controls in incoming preserved devices".
