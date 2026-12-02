Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200852;
	b=Ao0ndPXLg8D5fP6n9fE8uq0/3pVqVqNM1M1CVF+PcPmtBHZD90JpjsOrlup8nz1Yo4CG
	 q5kupp+aWJxuYoPmaJ1Pt4lEGKGoPZ0wzlB7zLUc+61DGsRDXIt13VYkLnZc+5hYvzb4m
	 B6ylrIfsweGOoOQfHx0kyzcYXpUJV+U76JlfIrS/v/2dN1K7tg1XYBAnyTkEazxzf2vRq
	 MU0GARmoZyNjtPkCTGko6Y4lj3gQe6XLpQLNzPkRsmxtqLq1r9DgYO5pQtBSA5O3Rqac9
	 KT+ljDGDIIDMQcnbkQjg3T4UGnNZ9jewfRIIIJiGbF4ghBcHtoRPyCaEC0gjcgIUTjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200852;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=DckWBcW5BpADznt43YS5bRwcTLJysOXPQHnwQuAHjL4=;
	b=DOCSYp2BMzpB81aOXrafPyBhBQtDL/thgZu0yc/YSlOKICgPU3KARDAlLSwjGZKhp8qs
	 Hb97ZmkwNXHoqrXy3afMblWGvxEPcQLaarCxjocZL4Eu3OdHWKYMuUxejViU/+PT+XyVP
	 YqeI4hc1un86ozLUMdwIUWo6kT3Nl19EMqrdRwQaTVZPRLz5O1BFrsucao7/2byNApoQ+
	 BSeis0YK5lZvJYMvMqMs7a5Ov13XGEuA/Odx6p1wMmeeDZqj5G0zyAvHQNLNZPtsu8LR+
	 ag9SgO1qjBkUp5pWnQV1ALqBgDEZyEEdXknhBdvwTe9fyTq1cJXormrALV3/aMlnlSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9F216606A6B1
	for <iommu@lists.linux.dev>; Wed,  2 Dec 2026 08:40:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F216606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p549216fa.dip0.t-ipconnect.de [84.146.22.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id D5768245A06;
	Wed,  2 Dec 2026 09:40:49 +0100 (CET)
Date: Wed, 2 Dec 2026 09:40:48 +0100
From: =?utf-8?B?SsO2cmcgUsO2ZGVs?= <joro@8bytes.org>
To: Robin Murphy <robin.murphy@arm.com>
Cc: will@kernel.org, heiko@sntech.de, iommu@lists.linux.dev, 
	linux-rockchip@lists.infradead.org
Subject: Re: [PATCH v2] iommu/rockchip: Clarify of_xlate
Message-ID: <aw_ZePNJT_FjgxB4@8bytes.org>
References: <ff3f2a5137ae91b5519ffef242837cc7a8abf87c.1796130963.git.robin.murphy@arm.com>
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
In-Reply-To: <ff3f2a5137ae91b5519ffef242837cc7a8abf87c.1796130963.git.robin.murphy@arm.com>

Applied, thanks Robin.
