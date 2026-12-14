Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262581;
	b=jKL3jeRSNOTjM5nuAlGLI1u0POnn8vJHgnlxWm7g1QNQVY9pRsuvAmnr8/ysGudyoNZq
	 ruFduW5AKGoqRq0eleS0Vx4ydjnz2me1N6hunbSYyKCmfD914V71+bXo1j9Rm6YphltER
	 vCEmfmY+69ThO9ZoGYB62q9YhLHXY9Tz2MoFQSTtKEqZC6yePdR3wBK0tiDYx79l3Piaj
	 p2Pdqld+lExeJRk/on5jBZBH++Vlai5lS4UyCY+I6sOjIGZGk+hM1Oj4Ry6GzB5J+Degn
	 GIq6g1tWCmpRe6sovalY3pQMsP5p6LTrKf0LQ1tGlu6hDOxVaRKLM0zsfvMe+/7Z23Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262581;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=7ZsF5S2yZ5crotJ6dPqIhQkdnEQSghL6m8kPrK9IvF0=;
	b=DqsS66tldRPLIy2mkFD8IBSH1OZwctsQM/aTGDVA5UiKsEHfS3QJDw1SqLCRPcDTdq2z
	 B4sMC/RFReYE/daOBE+7pdaeP2DYGJY6wufex+3l4yGf4PzOOfPzgP/vYd+ni713wzqFL
	 i1n9xSPQG3neXKY32i7AoKVD7cdgY1VdCzdE6WtVv3f6cYDPtDnE28NksTcs6eUI7y1j7
	 2WCRsX+ampYtMFCPoSuCS5I7tn0L9tUJNQ8CUqFrRtSs6t0HF9nz4Vxg//gI8dxd/Qpph
	 lpOiziIYUtY33f/A7HzNeKJlEPmTJXpBr4CbT4Dx0zvCNr4iTAwwbSur4Dey9yztI7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E3998606A329
	for <iommu@lists.linux.dev>; Mon, 14 Dec 2026 15:36:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3998606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p200300f6af176e00aca6f55f8ccdfea3.dip0.t-ipconnect.de [IPv6:2003:f6:af17:6e00:aca6:f55f:8ccd:fea3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id 1F99E242906;
	Mon, 14 Dec 2026 16:36:19 +0100 (CET)
Date: Mon, 14 Dec 2026 16:36:17 +0100
From: =?utf-8?B?SsO2cmcgUsO2ZGVs?= <joro@8bytes.org>
To: Juan Martinez <juan.martinez@amd.com>
Cc: will@kernel.org, iommu@lists.linux.dev, 
	Vasant Hegde <vasant.hegde@amd.com>
Subject: Re: [PATCH] iommu/amd: Reduce GALOG timeout from 20s to 100ms
Message-ID: <ayAMu4o9HEhjZpJc@8bytes.org>
References: <20261214081220.1418468-1-juan.martinez@amd.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261214081220.1418468-1-juan.martinez@amd.com>

Adding Vasant. Please use the get_maintainer script next time to make sure your
patches are sent to all relevant people.

Thanks,

	Joerg

On Mon, Dec 14, 2026 at 02:12:20AM -0600, Juan Martinez wrote:
> The GALOG (Guest Address Log) timeout in iommu_ga_log_enable() and
> enable_iommus_vapic() currently uses MMIO_STATUS_TIMEOUT, which results
> in a 20-second wait (2,000,000 iterations × 10μs delay). This excessive
> timeout was introduced in commit 42bb5aa043382f when the author
> attempted to create a ~2ms timeout but failed to account for an existing
> udelay(10) call. The actual timeout became 20 seconds.
> 
> This 20-second stall during S4 resume can cause cascading failures:
> the IOMMU fails to re-enable GALOG, stalls for 20s, then bails out with
> a WARN. Downstream components (GPU/display) may timeout during this
> window, resulting in blank displays or system hangs on resume from S4.
> 
> Hardware specification indicates GALOG should respond within microseconds
> to 14ms. Reduce the timeout to 100ms (7× safety margin over the 14ms
> specification) to:
> 1. Fail fast when hardware misbehaves rather than stalling 20s
> 2. Prevent cascading failures in GPU/display drivers
> 3. Still provide ample time for correctly functioning hardware
> 
> This fixes intermittent S4 resume failures with blank displays on
> Splinter-Phoenix platforms with IOMMU Dynamic Power Gating enabled.
> 
> Fixes: 42bb5aa043382f ("iommu/amd: Add support for GA log")
> Signed-off-by: Juan Martinez <juan.martinez@amd.com>
> ---
>  drivers/iommu/amd/init.c | 10 ++++++----
>  1 file changed, 6 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/iommu/amd/init.c b/drivers/iommu/amd/init.c
> index c5cd92edada06..bdc54bd488b40 100644
> --- a/drivers/iommu/amd/init.c
> +++ b/drivers/iommu/amd/init.c
> @@ -898,6 +898,7 @@ static int iommu_ga_log_enable(struct amd_iommu *iommu)
>  {
>  	u32 status, i;
>  	u64 entry;
> +	const u32 GALOG_TIMEOUT = 10000;
>  
>  	if (!iommu->ga_log)
>  		return -EINVAL;
> @@ -916,14 +917,14 @@ static int iommu_ga_log_enable(struct amd_iommu *iommu)
>  	iommu_feature_enable(iommu, CONTROL_GAINT_EN);
>  	iommu_feature_enable(iommu, CONTROL_GALOG_EN);
>  
> -	for (i = 0; i < MMIO_STATUS_TIMEOUT; ++i) {
> +	for (i = 0; i < GALOG_TIMEOUT; ++i) {
>  		status = readl(iommu->mmio_base + MMIO_STATUS_OFFSET);
>  		if (status & (MMIO_STATUS_GALOG_RUN_MASK))
>  			break;
>  		udelay(10);
>  	}
>  
> -	if (WARN_ON(i >= MMIO_STATUS_TIMEOUT))
> +	if (WARN_ON(i >= GALOG_TIMEOUT))
>  		return -EINVAL;
>  
>  	return 0;
> @@ -2831,6 +2832,7 @@ static void enable_iommus_vapic(void)
>  #ifdef CONFIG_IRQ_REMAP
>  	u32 status, i;
>  	struct amd_iommu *iommu;
> +	const u32 GALOG_TIMEOUT = 10000;
>  
>  	for_each_iommu(iommu) {
>  		/*
> @@ -2848,14 +2850,14 @@ static void enable_iommus_vapic(void)
>  		 * Need to set and poll check the GALOGRun bit to zero before
>  		 * we can set/ modify GA Log registers safely.
>  		 */
> -		for (i = 0; i < MMIO_STATUS_TIMEOUT; ++i) {
> +		for (i = 0; i < GALOG_TIMEOUT; ++i) {
>  			status = readl(iommu->mmio_base + MMIO_STATUS_OFFSET);
>  			if (!(status & MMIO_STATUS_GALOG_RUN_MASK))
>  				break;
>  			udelay(10);
>  		}
>  
> -		if (WARN_ON(i >= MMIO_STATUS_TIMEOUT))
> +		if (WARN_ON(i >= GALOG_TIMEOUT))
>  			return;
>  	}
>  
> -- 
> 2.34.1
> 
