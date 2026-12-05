Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796456229;
	b=0M9YU0sQ+4mtA7MVRmhc6safntRxw5PxaP+DeRQW3YBLmZcPY0t7dw3/tuHy4t0Q1okk
	 Lno2v6B+XaRfE0zAVYvvfCgGFGXssYufMiqIO7KDWIVp/bFZkxTfkT124schGC6Fdt/gZ
	 T5H/IOwhEG7XRQqER7cQ4xzyolpkcQ50uN9bZiEwIy/PRdhDowUpsYhvhCoD9dADuUCxv
	 Lwjbcj6vHclALoJEg5hkgxVN4oNfgDsSKAn39Ce52KSdqrAEkzTo1BOf+TJoZuMRCfI+G
	 UKczvsrNq8pZqQ7UdkSZi/s01v2SbOmsA/gQqgAc5ub0+OS1dXQslfEL5XMHanzs1yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796456229;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=T+GS6h6jHePxmIZPwewYrjdNnkyXnSQYwJyX5lS7vlw=;
	b=KvZgkklNniHg2r0S2+boH2lsZ4QHrHeGyzQGzYonNa6x2KgP2PVHUOEPzB+qnAAp/Y+L
	 5UNPC5LwP2LdqI+J3/GqVbn4TGLS417nk0bRX/HM/tM8KrkFdKISNgI5ldQiuykeIyfm+
	 JNVJwoti1vq/dJu2HIM90ATpjtb4soSOjyvBoxp9hMoCny+OwpmHWJuYn5Ps2ObjSijf+
	 mhzUSULvqtXUMwjaGlo42r9ByoHr0dUs4RtfuSDFxmz+MA68hSfTCR8TPeRIT9WOHugiB
	 0cfglpYfsxPbagn8Ip4/faMUK+7Nmqq7nmmArIjmcLpaPwdwHWwaRYtxusnT38m3OXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5DE10606A322
	for <iommu@lists.linux.dev>; Sat,  5 Dec 2026 07:37:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DE10606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p549216fa.dip0.t-ipconnect.de [84.146.22.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id D402D245C68;
	Sat,  5 Dec 2026 08:37:00 +0100 (CET)
Date: Sat, 5 Dec 2026 08:36:59 +0100
From: =?utf-8?B?SsO2cmcgUsO2ZGVs?= <joro@8bytes.org>
To: Vasant Hegde <vasant.hegde@amd.com>
Cc: iommu@lists.linux.dev
Subject: Re: [PATCH 00/38][PULL REQUEST] AMD IOMMU Updates for v7.5
Message-ID: <axO_Ct-edkeyhWvZ@8bytes.org>
References: <20261204095636.335222-1-vasant.hegde@amd.com>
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
In-Reply-To: <20261204095636.335222-1-vasant.hegde@amd.com>

Applied and pushed, thanks Vasant.
