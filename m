Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796121363;
	b=o7s5APYH8uUWuMI5YxMi7P5pO2lHIhwMPyu76QkcOkMPv/a5R8AHESkA/dEDqCzqPdvA
	 /t5yljUtqDZTuoZp9ld/Lq0VDfpdoPtgt5CnCFweLwGsBSWrCmRfjSueiFE7NzfX58Uqi
	 DLYtX09TzgXEN4jSs8y3ZhnYTRV7+zkJbX7HZGlUAKlkLxIQNF8tOq2k1NS8JbEUuCazO
	 LIyDpkmdBipJG2ozC+5FUuHfQqYIoplZmaRvF/CF3e5Dvq8FFQJ64uIq2K6vn9qZHKJOA
	 4VC9wzjT6NtRKA5faELaugYAPifqMSsugRSWMCcvAK+TgVz1Ka6AQa/4V/kJvOIF8cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121363;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xxsAHKMHJWK58UiZMm16UUz4TrVBFAkfqth6fzPcWpQ=;
	b=sLU58+ztrGlFG7QZWaCy+GlF1ICmmmcr7ua64gKsVivf5IirnYbQdegrnFXK42Tz+rWq
	 IhjeDpW4UTZShY1Cs6t9Bn5xQPoaw+nTeXqd5bU+jbwxqPNOf3yxYN1qp3xYZBHTDcd4d
	 Fky3GO0uQH13XphIvo957q3jvrczctbhoBgMtyMgijbOWmAec9Qd35dfMlsNPgBthH/ka
	 DC1mtN99vBfLdMyQtAlYWpXOh3HrNLKG8Nyd+ZCJAWQiKLZHqvnHSVMgCAZuNE37elS27
	 vOYuqI8+SAU+4V5d3F6atjyGc/q4DZEyy+sugPry8S0rIu3+ph/TC74UNSP3aHGKGLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3204B606A31A;
	Tue,  1 Dec 2026 10:36:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3204B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p549216fa.dip0.t-ipconnect.de [84.146.22.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id 30994240D1F;
	Tue,  1 Dec 2026 11:36:02 +0100 (CET)
Date: Tue, 1 Dec 2026 11:36:01 +0100
From: =?utf-8?B?SsO2cmcgUsO2ZGVs?= <joro@8bytes.org>
To: Jean-Philippe Brucker <jpb@kernel.org>
Cc: Cam Miller <cam@linux.ibm.com>, will@kernel.org, robin.murphy@arm.com, 
	iommu@lists.linux.dev, virtualization@lists.linux.dev, linux-kernel@vger.kernel.org, 
	schnelle@linux.ibm.com, mjrosato@linux.ibm.com
Subject: Re: [RFC linux v2 0/3] iommu/virtio: Fix remove
Message-ID: <aw6i94BG8bKBZsCQ@8bytes.org>
References: <20261129164704.279261-1-cam@linux.ibm.com>
 <20261130130339.GA2216821@myrica>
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
In-Reply-To: <20261130130339.GA2216821@myrica>

On Mon, Nov 30, 2026 at 01:03:39PM +0000, Jean-Philippe Brucker wrote:
> Reviewed-by: Jean-Philippe Brucker <jpb@kernel.org>

Applied, thanks.
