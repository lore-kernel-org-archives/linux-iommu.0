Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796169994;
	b=w/YPc79HXaSdl2GGsN2xaNVxmHVRE3+B7fZqdLPNdiXe5Wats9lLyO25yvZM4BpL2Mtx
	 BJXOuMquYviCPuTpg4izEQz00urB12ZjqOrvb07JarpyeLw/lrpANqghaiCjkgLgi762R
	 4ZTS/O6OIGe65A/vsywHtTlLNQczYq5OLrpVXLItNOzXGjsUNQF70EnzSKuDPuxYrCRcR
	 w/I+e2jWZKN4qiZaa7SeEXqFkgnx7kYPw7OPIzXxsuYYZaUJz0eW/nvrsYE1KnhCxn4w4
	 tv+7Kxt5y1sWh75jG2HQp2MQ270kxlcYQeA3FD9805UfvIvS6/I3Q8FOlxwz14hILDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796169994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lh1jlEVoFk954ZvbgZt4JkHDaChH8q9wjEVPspmmFpI=;
	b=NgsPcsBBUHQumz+dDmfhJbfngVJlf6VoLVN+ql2bnUyyUT7VOjlLJ2AwtBUwx15m0SLj
	 pfggTUGY4WUKWQgXxV6bR9pg6zYlWTny7CBTNzTBu2SgESPqwxIJoa2ramK4OzLj/MR71
	 GDSkSi5Ipb6Y7ovfa1DqmoArkRu75xgdj84i05pK/ciS+wYaZDrWUlNamBzGRwScVjAx3
	 qjajzYKNdvjgXMMWvmHKt74OgxmGGsKBFJw5RDAcVQhebtXTO7VrTdrrQQ8/wcIpBTtnW
	 xc96H/maJ9eMAApu+rrEaMvU4V8Rp28m5b+oheUr0yIHC+8jbhfHSRNXPQ79t4/15Hg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GFiI9N1t;
	arc=fail smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A3C2606A322
	for <iommu@lists.linux.dev>; Wed,  2 Dec 2026 00:06:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A3C2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GFiI9N1t
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5126505cb3so1678570366b.0
        for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 16:06:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796169992; cv=none;
        d=google.com; s=arc-20260327;
        b=p15KaI+8JrvYwqCMLAJ6dSKmJNxJvGmRdTs0S51GCXR/vzIuKJa79lF50sNNiNLSjD
         85ylnl6NXzGFqT58UxI00JNxi4TXkZGzsdBtZ6YCzW0opKiQEJb5VZNhQ858+SHU4tCo
         Iw8cnFiYQpdHmzy03ghDTEThXao168eG3ETnRLtLUjvWTlnAkxB4zd5v8ewBNmWH97hI
         VaGr/DXsaIpLY9ixC1w+8Aujw6hIjSnEF9U1LIlxzi7adspe3LslU/79S6nr/XYK/VVK
         M7Uc+XH3nED5Fe3dGcCzOROG8tmD7VE6NasSyiQt9+X9kYIT6FqIUakDQkMNyWl/CgWM
         1Prw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lh1jlEVoFk954ZvbgZt4JkHDaChH8q9wjEVPspmmFpI=;
        fh=d66mzbJ/0C1hl96QN+NPKhPRnQrR5A+mz/2pIYyCqnU=;
        b=rK3OxCTxEYfEyRwLDB3ZFKyUp0JWiHqIk9PbRBiZ9GXvzqmgxSjuUWomzBm40872R/
         3ixFOnCpJZEtLkCYcR3UpRNgj04tW+EVesDipikdLJ87R1C/tqYGTW/Eu4c4yowtNYHk
         gqDdS+e+2RR7V42LweBTwdrb/EyrNYPxDjP9Ej0qt97135JSVAesqDx+MJi30orjt4XD
         rQS/19dG2YwIaacUVUExp446lSFwS4B7zVkc7dXeDKAySKYxi3mYAccIB4Htkezp2WAk
         ZVYq8VDrGAupRHzZ6GHZVvH6o+DGbgm74Cu2BmcsdWl6Ur8y8yCEvovFSqlf/aEpsUG5
         akeg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796169992; x=1796774792; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lh1jlEVoFk954ZvbgZt4JkHDaChH8q9wjEVPspmmFpI=;
        b=GFiI9N1tVKNsr1qFO3as1DY304orCYg4RmxtVOyxbxvQsd7ple7XLchq6IWIlA63rU
         XkRHaYE2GjDflLhqfFOSyOZH2JdA+F9uZRJZypJSQh48mEcUxB+sKBaRs9QzLNxRv8Cb
         PhbqGfMcj6oVkAaGwuKQMg+eudOObSJONvXn6UDhA6uZUthB7LSwKa5Tf5gz5iEEDMck
         n2TyXYEYdE+t1ibwBGQ3rL3kvjznzGqNV82ITGUkoSzOeDPtykt3Yi7Nnbymfg5pCY1F
         0QYjOKe7mzEoljjPflM+P4QlYH2Lh5+nj7DcbQgYCFs640tTzQeKVvfyL5qWyjFG20AC
         mTBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796169992; x=1796774792;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lh1jlEVoFk954ZvbgZt4JkHDaChH8q9wjEVPspmmFpI=;
        b=TEQ4jG8T/wPKTijqU0wNQl2diNTEh4ab1ZqyhcaegdjcCQfvjzzWRp0IlizR7k91bV
         vc6DAEHJwKjubqELWa2qndzjzyX3cccu2kUOybMH8FEjXuZK7sHYl1L0f0OpsABROJuT
         Eb9/FJwq3CglXUZ1X94D2OLLYQrhwcoCWSmWNmVOGKvqktHjHZ1y54N22xEkjvlhfFIt
         Uq/7nHSrBEXXLavndMR1VW/fdSTtyIOALUewbOKHd5Mz4mI3VsmW9e2uXxX0vj6f5pUl
         huku1SDsm9k9ybDIQNJIwokFt6OJfZ1z0SlvOoe/EIGZ9mOhuHalRR4J+7tqTBaUtcAi
         n/Hw==
X-Forwarded-Encrypted: i=1; AL+hErGLgz4NNjV1CUUcV8YLPns76hR2OMvX4dxsWX7beMXhqPCNO0HElA6EXtUstgU9KFuGk3acCg==@lists.linux.dev
X-Gm-Message-State: APuU4Z9MhCepaWkYF7FQnA2rBn2tklbaWz7pzyRutIQvZuAfTOfgQTrb
	3p7xpTRZXM4FC5STgRtBM1cymHZE2vXOmhYMgVe8T7kQBvtMilMGaEXTl/4zqC3D0ZiGhIKNTvo
	XJT2V+pKJSgn6QPv1cVqSovbaGRqvlrqX7UGfTYJf
X-Gm-Gg: AZFdTZd9GVqrEG30xOJlyBi9VwMTmoIDV7AGuzRUvTtMi3dAYZDoHsyCDfb6a1600cH
	ISJ9NfsG+MdLRJcr+oRqcywSDGI/gaJYkCL4fKXE9Jew2Wh/fc3jN/dmUbDbck/73ULTf4ovNxO
	J2bO1+2KfZT5U98TocO4/+0fJ/eRiVYPNFU+q46lFaAWU6HAOeka2ke1f4t2uC48HzS1tS+ZGaz
	ryuTYolKRLmHDpKlcEEBKWwjr9KJFLLFFUw2lNymSnQM0p/mt/mpLo4blbKaoLEHv9spCXQkVnF
	REAkw2BMVVd3TMLAS//LPsfe/geZ7sDgqCAa2yVh6Ot/wN7lHs/DA4lZ20h6Bwz2F9jamgQBiwK
	epuxo0hnBOmKtm24WfyGCSPIHjr9gPJ2/tKGgW4Y=
X-Received: by 2002:a17:907:9903:b0:c49:cdc8:10cf with SMTP id
 a640c23a62f3a-c513ac754cbmr2274476766b.40.1796169991523; Tue, 01 Dec 2026
 16:06:31 -0800 (PST)
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261120002311.394649-1-digonzal@google.com> <aw2I5deMbjmUbs2G@google.com>
 <20261130200022.GX114472@nvidia.com>
In-Reply-To: <20261130200022.GX114472@nvidia.com>
From: David Matlack <dmatlack@google.com>
Date: Tue, 1 Dec 2026 16:06:04 -0800
X-Gm-Features: Aa3M54oLDgGjSVsIHIumB7EkTnOSv0f9EaAhyIF8NFDns8fCdOyGMiCCq-TbpgU
Message-ID: <CALzav=fu3gb+rZvFR3vUxL2+OTS=U-AKMPytwUg9i9qh9WD5Hw@mail.gmail.com>
Subject: Re: [PATCH v3 0/2] PCI/ATS: Disable ATS when ACS TB is set upstream
To: Jason Gunthorpe <jgg@nvidia.com>
Cc: Pranjal Shrivastava <praan@google.com>, Danny Gonzalez <digonzal@google.com>, 
	Bjorn Helgaas <bhelgaas@google.com>, Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
	Robin Murphy <robin.murphy@arm.com>, "Rafael J . Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, 
	Nicolin Chen <nicolinc@nvidia.com>, Lu Baolu <baolu.lu@linux.intel.com>, 
	Kevin Tian <kevin.tian@intel.com>, decot@google.com, sheenamo@google.com, 
	linux-pci@vger.kernel.org, iommu@lists.linux.dev, linux-acpi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, skhawaja@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 12:00=E2=80=AFPM Jason Gunthorpe <jgg@nvidia.com> w=
rote:
>
> On Mon, Nov 30, 2026 at 02:32:05PM +0000, Pranjal Shrivastava wrote:
> > On Fri, Nov 20, 2026 at 12:23:09AM +0000, Danny Gonzalez wrote:
> >
> > Hi Danny,
> >
> > > This series disables ATS on endpoints when an upstream bridge has ACS
> > > Translation Blocking (PCI_ACS_TB) enabled, preventing ACS Violations =
on
> > > translated DMA requests.
> > >
> >
> > +David, Sami
> >
> > I'd like to discuss a tangential problem here.
> >
> > AFAIU, today nothing checks the upstream ports' TB before enabling ATS,
> > so once TB is set, every Translation Request and Translated TLP from th=
e
> > endpoint is blocked as an ACS Violation. TB can legitimately be set by
> > firmware or by "pci=3Dconfig_acs=3D" in the current kernel, hence ATS
> > enablement has to respect it regardless, and I agree with checking it.
> >
> > However, a case where we kexec (not Live Update) into a new kernel look=
s
> > like a separate problem though: the previous kernel set TB (e.g. it
> > booted with pci=3Dnoats, which makes pci_std_enable_acs() set it),
> > and since pci_enable_acs() keeps existing bits, the next kernel inherit=
s
> > it and can't tell it apart from a firmware setting. I don't think a
> > plain (non Live Update) kexec should hand its ACS policy to the next
> > kernel.
> >
> > I'm wondering it the outgoing kernel should restore the ACS control it
> > found at boot when shutting down for kexec? That might need
> > pci_enable_acs() to remember the value it found, but then the next
> > kernel would start from the firmware's settings, as on a cold boot.
>
> I think kexec without live update is fine to consider the predecessor
> kernel "firwmare" and inherent the ACS settings.. This seems so niche
> I wouldn't invest any code in trying to do anything about it at least.

I agree with Jason. I think it's ok inherit settings across a kexec
when there isn't a specific override like pci=3Dnoats.
