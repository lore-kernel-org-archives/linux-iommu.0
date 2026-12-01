Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.48.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796138844;
	b=uHVDp03c2Lb+o2Cb+ftpYcpTxOCTWglQaPYxgfQan/6fAYVHUt6GQeoTpfGZtkzHCCR5
	 QKS1YZQJGXA1Cx6++/Fd0920VJa5wnGlUmkNrROpwWCzrHv7Cf7T+ZCTda5QdhqSKnfw4
	 tzNnaQY8IrBgfeiBrHetEYGjY91Tx5J02SL8Hvdi+1jVlE+R6l5Xkb8suGFLY19MThobC
	 7A64S0PWBJHjKDFcutfYRa2v2yG2ARPDB5HiPozKKU3cCeucAWSXKe+Wxv9IDgNaV0RPh
	 HhWQDTzWZRSSSl6ot+pJNWMmowrrpj52aOdrSmBM1PB077bm5ulYuQRaHkVffWDSm8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138844;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:
	 MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=lpTOyWuoLAqpT8mJSE1JegeZMRbjuycRibG45HkE68c=;
	b=BdSMJZr/oRCQ4ZnEic5faLd0H3A3iwEOw2rO11zogjbIDRzP97QAGhHTBLJRJdhG7EYF
	 s0TejaVQ6GftsW25vjdAj94rVo0f5w5b0T28dvD68kcxlwdq+FASi6xzF36rXo62D2cq7
	 okRoGBjbjCXLELxP57XFuMX5wvBDkMXkh+YGY9U6TgZ8xCJS6TCEJ6YW3Sk5yC9UX6des
	 oM6CACjOW/mlMlLeH6Y3LNqm8nVYAHxhTElw1oQn2TMrYxX1L17T94U/9BmPSYR6N9fkX
	 PD65TEx1JmwihQR9zkMSsWV4KpgM4wSF2S8ylKqEBG47XBgEtAS38mUZjklqwYAJQ0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ahmedabdelfattah.dev;
	spf=pass smtp.mailfrom=send.ahmedabdelfattah.dev;
	dkim=pass header.d=ahmedabdelfattah.dev header.i=@ahmedabdelfattah.dev header.a=rsa-sha256 header.s=resend header.b=jKhy3Sjz;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=bk7+wmsQ;
	arc=none smtp.remote-ip=54.240.48.64
Received: from a48-64.smtp-out.amazonses.com (a48-64.smtp-out.amazonses.com [54.240.48.64])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A99A7606A325
	for <iommu@lists.linux.dev>; Tue,  1 Dec 2026 15:27:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A99A7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ahmedabdelfattah.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=send.ahmedabdelfattah.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ahmedabdelfattah.dev header.i=@ahmedabdelfattah.dev header.a=rsa-sha256 header.s=resend header.b=jKhy3Sjz;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=bk7+wmsQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=ahmedabdelfattah.dev; t=1796138837;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=lpTOyWuoLAqpT8mJSE1JegeZMRbjuycRibG45HkE68c=;
	b=jKhy3SjzgHwgwGfKNz1Wuhw4b3KnJWngxNnYzJ3IwJCIh1DKan/cb1NDmeLJM4es
	s9mB4fzuyIghh8CwH6Ing24HzqbbpJxXuj2jRTRMsr5kTkvTvFsk+JzDLy3XzMG2cpv
	2YE12q0x2Hl4Y5lDn+hCtN2hN2WF9h1Z+leFrLw4=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796138837;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=lpTOyWuoLAqpT8mJSE1JegeZMRbjuycRibG45HkE68c=;
	b=bk7+wmsQQ37dmiLdL12tzmwIGnckhJ92ALI0dzHaSjglAlT/1Ci/gJCIjgi+ah7C
	gNDLixIexf2LPqbsyIXQEeO/jcjvIW/ENoypG4x+pfbRcVJ8ypU2cPwocBg9sggR51i
	LN6ig7//VzF/XqBsYtAC/uFgl82i46una1fg5Ev8=
In-Reply-To:
 <20261109-iommu-vtd-sm-bridge-alias-v1-1-76704f658dc3@ahmedabdelfattah.dev>
References:
 <20261109-iommu-vtd-sm-bridge-alias-v1-1-76704f658dc3@ahmedabdelfattah.dev>
From: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
To: Lu Baolu <baolu.lu@linux.intel.com>, 
	"Joerg Roedel (AMD)" <joro@8bytes.org>
Cc: David Woodhouse <dwmw2@infradead.org>, Will Deacon <will@kernel.org>, 
	Robin Murphy <robin.murphy@arm.com>, 
	Kevin Tian <kevin.tian@intel.com>, iommu@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iommu/vt-d: Set up scalable mode context entries for
 DMA aliases
Message-ID: <010001a23237a5a4-49acd4c9-6364-4bb2-9399-86acf089e022-000000@email.amazonses.com>
Content-Transfer-Encoding: 7bit
Date: Tue, 1 Dec 2026 15:27:17 +0000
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
Feedback-ID: :1.us-east-1.uCKvsN4fow5iTxhgdfCiLkD52dLS8e5zeZeNIHIyObThYgWj6io55JEpA9Lr59BibvMHOQwybONW0pi/CZ0koY1A1i17AG2yWEV8SeTaUDUkRN5zlcaoQEhviEafOoOqtPZhQs319GE3nsx7+JZeBdmAUyq6td6+kg0Qy2oXHvo=:1.us-east-1.pAEstvQcjyhQNKGKcgSlzI7SVR8ZSG5wSmKwiz/A8Dg=:AmazonSES
X-SES-Outgoing: 2026.12.01-54.240.48.64

On Mon, Nov 09, 2026 at 03:20:52PM +0200, Ahmed Abdelfattah wrote:
> In scalable mode, devices behind a PCIe-to-PCI bridge can't do DMA at
> all. Their requests carry the bridge's alias requester ID, and the
> context entry for that ID is never written, so every request faults:

Gentle ping. The check in pci_pasid_table_setup() is still there in
v7.4-rc5 and in linux-next, and the patch still applies to both as is.

Is there anything you would like me to change?

Thanks,
Ahmed
