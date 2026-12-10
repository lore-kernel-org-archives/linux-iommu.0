Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934338;
	b=CnKNoDLxh5s/2zwi6M7m8C8LiF2DY5A0LK2VZ1KGiRXxNlf2Hfs4rtXOLiYoA28BvO4L
	 K7rZbkdk0hQl87DpDlw1WYugOW7++dcib0bSjcZcVruV9P5OzaueYmd/RJaNEuQ71hXTN
	 iGhff5zLz8Jg+S+vhYTto6fc/v/QJX49C9CWVbv875g7V56HaDXOmz1xkZGhfm4lgG+I5
	 1NtXrhDzusYLngDIrGGP1aPsfryHZAauMI2+ak22zTdNT0B5/UeEbe9cY6x7ajRuNBGB2
	 NOEB5WmdTmCdRjX5cJ7zCrj3IYYq/2qrLU5KOdA+ZSbjdnH3DHkhjybtd+erz/XThsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934338;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=wEnQUAf6xxO0ih1H0vE7PzaBraG2UBSM9d6hneUmN5w=;
	b=OBwdTB7VQIWXOfxazJAm1yIzzIOOC2rXphytJpDNwW62NcnuZ0orjJkiZpVO9dyB+A9e
	 ZYZq+VF3xl7vgFxxuhf36aqL2YkcVVaJmQIVOqUEXTMHKBcuBzg9yiVH2Q9/g5KMLAz88
	 belCdlyuBBVuENtOrXTJF+IaPYG4RpHHjX7nwi/ZBfeX4eqciEOt8TLsxbPaEDK+aAzXV
	 K0PXmaPDpbCVTve/iPdmgHvn625Ca3ONPVZCunPWjGzfN7aRSR2JaP+P5hS7Ysj0HlW0+
	 vYKz1XVD9mc396kqlbE/Ph7oIx26i7HBxqvzLno3Fjv41VsvsCEs3L4R+pRwOPDmX2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XnubXSM9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACA30606A336
	for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 20:25:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XnubXSM9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 224311F00A06;
	Thu, 10 Dec 2026 20:25:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796934338;
	bh=wEnQUAf6xxO0ih1H0vE7PzaBraG2UBSM9d6hneUmN5w=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=XnubXSM9ePvZ8ieBhu+IMhqszwLwfCSfEG022DnzHAPiGyRI+fhvPAzcqvcLIqpuf
	 AEs1ocCCLqmUFRr74HHlg6+pwQvVw1Qw2RSjj1jNeBs2U2CDxjJ1Msjtfn8zz2xoUe
	 IRhWqY1d36ukTW+QntHJZaCSv6NMCO3xTFemiQVr6q5q9PeZAfKyXkkk+iImfFMwbK
	 /k48PkYck3qKmcPot32Yk56br2opJR04H37Qor3G/K6tFGC9BUvmikImujlQGDI+9k
	 ARNKPnmKtROnNaRSPVPElwr+N7LxEkVe8eKzR6O7FqcYxUN995AAYvUsU93eY21x9d
	 9zM/qB5DgjTdg==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 83C92780043;
	Thu, 10 Dec 2026 15:25:37 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Thu, 10 Dec 2026 15:25:37 -0500
X-ME-Sender: <xms:wQoba3xlvWTOIWWkHMw1loOduzpKTS2zVT_bsw3QT03NWArYYuFD_Q>
    <xme:wQoba6FxsP9rPi9wMTURe7z9xqwfVUzIAo88Gi4WOQfYflMtdk09Euvipl5AIso1K
    _AUH3ltZR1VVOHkQ-pQaIWm5dRCPFEVd0Stqc8-EWNTaAebkbH5O5B3>
X-ME-Proxy-Cause: dmFkZTEmO+Etn6zLIP3gnUtbHU8SHMNTFtJh30N7Cp7Kgs7Arhz3B+JY2lJJ/e/e8MewDp
    rrSqlgz6W8kM3KVA5sudPeO/Q1befRBqyxLom2ZSyr46bbrdUmiyDXCDMCzs27tVWcU1Bs
    uJcXKBb5gQDxCv2hHcpOUSQC9Q8V0Df15EcMKiQuzPU7nxsO/mXfPep1dxhLn65BaPNK+l
    lBi3QPhYGBZtZ4ERDuc6MzxrfnMmq9EOq9jwjwIctogPF1m4TKMbb6ORQyYSQEcUpTHDHT
    30pqk4Kq48eRLpLH62xjXqG/gY+wcl7fRcAuiOT6WLYChpO3gwDPjbJkow2aejvp67bpIR
    EUcZRldQXpf3DvfqGtoQwjUZpZU5a9UED+bhK3g78jxcFUM/qfsEubdYTFIIBjvpkPOcQD
    dcwblxlETBbnZbj2jRCbmB+MBhldBkYn64D0jxxji3wAz9GwafKLwAPUEUM1zXeDxY5z80
    tOldW0VltsM2qD93kpBSGWuoL0LeQzU8hvw9677vZ9P/78iPsIWkFiFRvS31wuvWfyz8mf
    dXmnqerHFpSbIhR7KNi3zTH7dZvl2lsKYqnMSesodAura8PyHHGtoMKjaqd1rDlhUzwMSu
    pPzxNORstTKd7Tcb43BZHRQPWeie6FXqLQaLhFMOU7H+AKWMFbmRPgJiM/Zw
X-ME-Proxy: <xmx:wQobazfrEUV00vN-2hwV-L4_pJtKtAothBr6yjp-JoFfZbYZkGMonw>
    <xmx:wQoba_MHq-Pk_Ubuqbp2h3SvHSnxzn45A15IJoFexfqgNODEZw8DrQ>
    <xmx:wQoba3Uduzodp77-hVHIg6RuiiCYV3uva2vewx-7NOQgyvAI10D2pQ>
    <xmx:wQoba3y5cH7ZH4jhohp-gxsTEZGDrc-goVSwi8C7bp0pXRz3EJVlwQ>
    <xmx:wQoba-8jbyweXbZ6p0KRTkdidb-5fAkXA-lHMl5qMi9S43NvK1-79jxC>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 48313F6008B; Thu, 10 Dec 2026 15:25:37 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AhJsTuRoKwKR
Date: Thu, 10 Dec 2026 15:25:17 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Mario Limonciello" <mario.limonciello@amd.com>
Cc: "Joerg Roedel" <joro@8bytes.org>, "Vasant Hegde" <vasant.hegde@amd.com>,
 iommu@lists.linux.dev,
 "Suravee Suthikulpanit" <suravee.suthikulpanit@amd.com>,
 "Alex Deucher" <alexander.deucher@amd.com>, "Jason Gunthorpe" <jgg@ziepe.ca>,
 "Will Deacon" <will@kernel.org>, "Robin Murphy" <robin.murphy@arm.com>,
 linux-kernel@vger.kernel.org
Message-Id: <1796933048.1.46616.0@kernel.org>
In-Reply-To: <63e39c22-8bdf-4923-8dac-0bb6833456b9@amd.com>
References: <20261210190452.31717-1-mason@kernel.org>
 <63e39c22-8bdf-4923-8dac-0bb6833456b9@amd.com>
Subject: Re: [PATCH] iommu/amd: Keep PerfOpt off while an iGPU is assigned
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Thu, Dec 10, 2026, at 2:43 PM, Mario Limonciello wrote:
>> +static bool is_apu_gpu(struct pci_dev *pdev)
>> +{
>> +	switch (pdev->device) {
>> +	case 0x3000 ... 0x743f:
>> +	case 0x9400 ... 0x95ff:
>
> Where did this range come from?  Even if it's true today (I'm not sure),
> I would worry it might not be true in the future.

It's from the PCI ID tables in radeon and amdgpu, but your ROM BAR
check is better.

The bots couldn't find a real card without a ROM BAR, but the
FirePro S7150 does have virtual functions (1002:692f), and a VF has no
ROM BAR?  It looks like this would cover them in your patch:

-	if (gpu_has_rom_bar(pdev))
+	if (pdev->is_virtfn || gpu_has_rom_bar(pdev))
 		return false;

That's untested, but hopefully it makes sense.

-chris
