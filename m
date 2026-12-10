Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796889717;
	b=eYbXcaZaOKujokT3+XVSbKtfhCpEUeAh8SK2KpUcQdfd9LGJYVYW0Cy+oXJnqvVc4jo9
	 o6xvaxJ8NKkpTV17Bx3I5fBIc7TvEVFFATmRr0sgLDKNNSOCZL+xJ13zSeDueqDXcUJ8j
	 b3LHdIhWpGv3voi7dYN9/5+t3+9NrU74XM2RLug8ZB+wvnagEzP4mnMC8eFyD+TFlcG4W
	 JWze17bXHH6n60F+jqIqJ49z/xLDvHm8s4ir4mm04YklQbPKx6kZhw7umTR9XwMn04mfw
	 BP+p7qWNE3bY/+RTh8u79PVNjTbwDLTtHNAdu7MZV9sIxROE5TpS4ZBIwEEMIEaYKlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889717;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Ob3eBE8daXJ6JL8kT9wpxeuBDp2fZdwU+Jqb19n6bJw=;
	b=wmibGesUtq6ipJZsHPvjA9+p7RAFBS3HxATf7jaDnoDNMfNONpxe9GWStD2886RIn8Is
	 1o4LuUhHXO5c0cMui9doMyBOxl4zzGFHEU4O+3lvjQ0QnfAq4J1pJnGP7YzCprPHd/yBC
	 UseZibGLLIUlSehmv71UP+7DpDzQl/hsPYVpVibpB1GqYUeoz5yx+dFh+iKuSizJEGAip
	 F9kxa6aUBQ4kTUlsY/nx0cRx7VzCzpIAg1lXxXf+WVnOxvB3wKZumwDmjQUCqABhcrPxQ
	 8hm55qjI75qdt53yLWAdsxDsXc9gKibIH5fhV5uSN7192oQPsVxwf2c8VGV2IIivybA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 536C6606A31D;
	Thu, 10 Dec 2026 08:01:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 536C6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p549216fa.dip0.t-ipconnect.de [84.146.22.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id 3B46A24282A;
	Thu, 10 Dec 2026 09:01:56 +0100 (CET)
Date: Thu, 10 Dec 2026 09:01:55 +0100
From: Joerg Roedel <joro@8bytes.org>
To: Ashish Kalra <Ashish.Kalra@amd.com>
Cc: Herbert Xu <herbert@gondor.apana.org.au>, 
	Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>, Vasant Hegde <vasant.hegde@amd.com>, 
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	"David S . Miller" <davem@davemloft.net>, Tom Lendacky <thomas.lendacky@amd.com>, 
	Michael Roth <michael.roth@amd.com>, Borislav Petkov <bp@alien8.de>, linux-coco@lists.linux.dev, 
	iommu@lists.linux.dev, linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/3] Fix SNP shutdown failure in amd_iommu_snp_disable()
Message-ID: <axpcXciIZwJ47k4K@8bytes.org>
References: <cover.1796672218.git.ashish.kalra@amd.com>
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
In-Reply-To: <cover.1796672218.git.ashish.kalra@amd.com>

Applied patches 1 and 2, thanks.
