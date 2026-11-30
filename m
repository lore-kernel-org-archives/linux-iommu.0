Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796064011;
	b=GnYhtOydQiAI5s42L/nkqqurH860fRAcZyiAQ8CTRrJCsrFyo0YB7ttu+ZVUvnobpJCi
	 w904+NYzISF5lbVpfUDLBj3MfMD37NnyTqL11JZgJO6Kj+U2eNB7ce9CetHCswJdbxf5S
	 vPlLIiI1ZXsiEuu6hp/Thjqc1sfGreO5TEI4djgOWnjFP6buWwbBy58zot6svCP39GOOa
	 STXx7FIuI47Qr89Mom+c5czXiDlIfuoGHLg3QhsMTKgslZ0Tyj/AJ0iV2felNWptn5FcR
	 vqtE2dTedrDG5NdFC9WTWf+UCNJcwipVWXRXvcRazruhnjr4iUNGy6qUIgHBMlyQqhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796064011;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=41rjoILwOTAc8iw7kU53bhwUNgLb4+1a32u6uorAvKo=;
	b=SdezmFYpnFa0LGtEaIuTr9Akizp9pWg9pP4lQPRXo2PQ4nvCMbGoPJWvoGomNU0vosie
	 FTEkiIXhVrGpfL8aD4jDiQ3sv8TKsTotR3oFqNfpEMXuGZoj1t9fl8FYJqKgHebRgMsF5
	 ZznM7YqqsVHPtDKDqQFn8NGda7005jN6Yj7D5xNWGn+3Gy8Q1wCH5HlcL0xiWK9zNilD8
	 5cwPJi1DLdks94KRA8qpvJ0/baz1LlxvpXUCoqLEu/oTVTSBlPRbMWYpDD5U5a23ab53M
	 FzWEo1+utUqw0ecfGZSRFpJxObNOlnEwysFIyhnSDLArk8Xw9FJgfmEipz8XeNK5RXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3D9D6606A31C
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 18:40:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D9D6606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p549216fa.dip0.t-ipconnect.de [84.146.22.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id 78DFB24566E;
	Mon, 30 Nov 2026 19:40:09 +0100 (CET)
Date: Mon, 30 Nov 2026 19:40:08 +0100
From: =?utf-8?B?SsO2cmcgUsO2ZGVs?= <joro@8bytes.org>
To: fuwh1120 <fuwh1120@163.com>
Cc: will@kernel.org, robin.murphy@arm.com, jroedel@suse.de, 
	iommu@lists.linux.dev
Subject: Re: [PATCH] iommu/pamu: Free slab caches in pamu_domain_init()
Message-ID: <aw3C6Aiqfg01j6Pp@8bytes.org>
References: <20261126085926.3866382-1-fuwh1120@163.com>
 <aw1Gcg-Rt9ML6oah@8bytes.org>
 <5896ef05.a8d1.1a22ce919ad.Coremail.fuwh1120@163.com>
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
In-Reply-To: <5896ef05.a8d1.1a22ce919ad.Coremail.fuwh1120@163.com>

On Mon, Nov 30, 2026 at 10:43:23PM +0800, fuwh1120 wrote:
> Thanks for the feedback! Since the patch has been applied, should
> I resend an improved version soon, or wait until this patch is merged
> into the mainline before submitting it?

You can send a follow-on based on this patch.

-Joerg
