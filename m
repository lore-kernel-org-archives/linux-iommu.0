Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796371904;
	b=hUaqwTg+4ql45RXOK4m/pyBLIvoblcXI+tEwui7JrhDc/KPCddyXtaaovWMnbbgm2WNW
	 DRydYbWXIRvNfMaVEdrVnFUcCK9S4bYa1CNGKrg1Cq3gT9wVwBPdpMZpj738o/A5d9uWT
	 wWAq9unDlg+hnlYPODjReyvR6C8dRSUr+Q76j6+OF5NkzoXfT+HC5cSxHyKNjsocHfHh/
	 Mg0au3Pdc7sF7xq3KsBoO9gWWcaTpa2zWXiGa19FjXyOwCjmB1unJWsacYfoqflxf3Ypu
	 HiIUEpJvA2OjOWinDONMCX6IorpEHS0knRiObF32pVuH0OT20QWfpVeeQPiXcZoCd/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796371904;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZGMq6n/XGb+X1TLj9g63BYm3MsP6SckHqaQSCFGPBd0=;
	b=cIqyTrMk1Ea5gUJYIx1Lc6eThI51I/TSnUteRV3jCWfzogXLunosMwHRBTvECgLcI48e
	 p2voimAB35dWkwCXcxcUHlXnLUs6ZgIKRXV5Ppfp3/E2NBNAzeYKiB3GCloDWFT2M/sb0
	 NXvzFN0U50KpTyEGmAmGDst138mhQ7G7RV3noekm2M5UPCsArgrYEx/b7SJD0CwJ7pjBK
	 em956SNAZhSkcLjBbJb505BiJ1vR+B6xZ4gBWakWG/wdFjBLAxycxWpEYn37zBN06xbaR
	 L44wr9SiTps54A28HIRuybGQp7aIIvfG2/qTGPEjncLsV5V/bjL4H0PSra3n2MwRZjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B2FE9606A322
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 08:11:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2FE9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p549216fa.dip0.t-ipconnect.de [84.146.22.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id 4E89A245923;
	Fri,  4 Dec 2026 09:11:42 +0100 (CET)
Date: Fri, 4 Dec 2026 09:11:41 +0100
From: "Joerg Roedel (AMD)" <joro@8bytes.org>
To: aiyengar1990@gmail.com
Cc: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	Heiko Stuebner <heiko@sntech.de>, Jeffy Chen <jeffy.chen@rock-chips.com>, 
	Tomasz Figa <tfiga@chromium.org>, Simon Xue <xxm@rock-chips.com>, iommu@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/3] iommu/rockchip: Don't skip a bank whose state
 differs from the others
Message-ID: <axJ1ldC2ycfD9sIs@8bytes.org>
References: <20261203-iommu-rockchip-faults-v2-0-40e11e3132ef@gmail.com>
 <20261203-iommu-rockchip-faults-v2-3-40e11e3132ef@gmail.com>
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
In-Reply-To: <20261203-iommu-rockchip-faults-v2-3-40e11e3132ef@gmail.com>

On Thu, Dec 03, 2026 at 02:38:03AM +0000, Arun Iyengar via B4 Relay wrote:
> From: Arun Iyengar <aiyengar1990@gmail.com>
> 
> The state helpers AND the status of all banks, and the callers skip a
> command when the banks disagree: no DISABLE_PAGING unless every bank
> pages, no ENABLE_STALL when one bank is in bypass, no DISABLE_STALL
> unless every bank is stalled.

This doesn't make much sense to me. Please write a proper commit message with a
clear problem statement and how this patch fixes it.

-Joerg
