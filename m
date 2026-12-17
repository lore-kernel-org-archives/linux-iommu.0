Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532733;
	b=LuhwXQ9jljY609aKE+Z/DgDYgBpPBj6d7QDHRtw49WRsBj0nEBRh6DTNsokI7oVgcgPc
	 T5kXIT8bZEn1S7RTHkj62+s5A8b20jAVmzWil39meR7C4IKZ12gwT+CkwoQc8s3Qsx5st
	 qg11bj4oZTxi0Q7NN4QdNQQr080db2TKBXD0m78pJ0+Yyq9XRmXjGSSd29OhIiHQJiYGz
	 19S99FwFRD7v9kDo6NBU/i3MH9cu2IVkhHYzR9PGJcB1FE20d3amdPD/AjRiAJgJZ4Q+F
	 3po2pTCFHBapKqTZ2hz2djn++OSs5fLkglEozkTEStMJyb1JEvAz8q6P2Qt6NPHTB8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532733;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=MYPrz08ltiMkKSsxTT+NFadbPZuOPx9nUhljBjAZgA4=;
	b=IzizGolp5053m+OWVd0rRyq6a+swY/Jc0EEChTCoA44arluIxljg1gL+rcF392OeAs87
	 dMN3rsA+FqeTnRUKd+eijtD66W2nXgubihTi28mV6mS7Cz54PEMtmQxapnCmidJvPVzRs
	 mQlguktNKA6QDg9J8rd8DACHy+N9V5NStyLS3aoMAqMfoH1Egop9OIh86RhFj07ehIv1+
	 0+Lajw9whHMiTWVrJyIH8XgZ6Zd6znqXVrA1LYxDnbziQXiyfT2X6F7HUratb+0ahrWjK
	 TGH0SLOTG5L4XkAjAlk+O3kOzezpgkhUaTfIG70GfEqgzxfa6DI+IUcUgOmJzxeXNng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3CD13606A31D
	for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 18:38:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CD13606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p200300f6af176eecb558410b75dbdea2.dip0.t-ipconnect.de [IPv6:2003:f6:af17:6eec:b558:410b:75db:dea2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id 8F45C1C7A6F;
	Thu, 17 Dec 2026 19:38:51 +0100 (CET)
Date: Thu, 17 Dec 2026 19:38:50 +0100
From: Joerg Roedel <joro@8bytes.org>
To: Lu Baolu <baolu.lu@linux.intel.com>
Cc: Peter Nouza <pe3cek@gmail.com>, Tobias Laas <tobias.laas@posteo.de>, 
	Laurence Oberman <loberman@redhat.com>, iommu@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/3][PULL REQUEST] Intel IOMMU fixes for v7.5-rc1
Message-ID: <ayQsLtyd0l_o_Dxp@8bytes.org>
References: <20261216075524.2117895-1-baolu.lu@linux.intel.com>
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
In-Reply-To: <20261216075524.2117895-1-baolu.lu@linux.intel.com>

Applied, thanks Baolu.
