Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261450;
	b=uVe/DaInPJyUwsbEDmucEz2vabnDSVUPVHVxsBXjIC7nVSEJoeO4/YIqaFNai8KcvX8D
	 7wL0CVVRJ20nmg5VDasI0tNw8WLPrmm3KAKmgIB0DWm5G5QrcoWhFPMvpDFW0+u35hGlj
	 3HDsR2hi06FefbozFSMfp/sfYhppIGFJbgLRwbYFC28tlovFtfWIna7g/6t7RR/pnJs2M
	 MISf1/9Nb/Kv3i2Y4BDDHaigs5xFozmCWH0yxdM2SxliIiOPWCFgOl7LVhraFHmb0WBiB
	 ulXONuKd4WA+Irj8dsHIEe6wch/JpIp8suY5dBE95BIyENPoczi9xvoAt0fPWu8pzGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261450;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=GAg/E/bzME7aqN8KbcwKuepKaesnQ7CB1EYBod+KB7o=;
	b=o5ZTi1r7lPjAWDavFDtUjkoJ7G3v7l4P77WsMhGe9mR6IBqhgsrWweAsx4uTbD5QUnLI
	 oebENmWH0oinR3eXUaFCOgU+XBHJM7B8QAOf+5795ObHU5WhiI3JTzxhBZNyhgloZ4bgX
	 gZFI6vIXDRgnQ0wOls+8HQLik9/IFgyl08pPalhzf7B8LWZSbbg5Pc6vT75A42k1ed2M+
	 P0JwJMwZv/z7sE5LhRJzqO+FwucXclRIpZRJf9AOL7Vj5w8EM96wyA88LCtGy9wGeC5N3
	 IaYRgxzlST40oyVTgOnetRXTOQVXuWDmucLRhQuQ6uotsg1mH9V+pClDTLmCz4OjWhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JBnSDsOZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CD81606A334;
	Mon, 14 Dec 2026 15:17:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JBnSDsOZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BB7B1F00936;
	Mon, 14 Dec 2026 15:17:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261450;
	bh=GAg/E/bzME7aqN8KbcwKuepKaesnQ7CB1EYBod+KB7o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JBnSDsOZj5B5+5RJm2B9ANEkWQogM/aQSDZr/dVAPFQFXLlKPo+yDQNCX1Yw5eXuQ
	 qNi3FNNowi2I50KMxNc5+NKYHzIgG6zelz22j4zZY+//coW8b7R8zMnMwL0RmBxKW3
	 wKNOsJBOTt+I+ieoLhFsmyDDPY7vl0GxNDzhkhngyBFaPgqeOo35oqsYRWHj9NGGIh
	 eC/WJ9M8fN2fzZvx+IET7ds7zDxm9pZhqGgrDyIqszGKHdTuRCCjyZmFj1GW3BwC/+
	 COewJkXzqnSx7fDgdyroAhmU3Yl28eEcWgHOuiigQLOZSx6HQeDVlmNYTUwTOLlxdT
	 XC1KmSNddc5vA==
From: Will Deacon <will@kernel.org>
To: Amita Mishra <amitamishra@google.com>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Joerg Roedel <joro@8bytes.org>,
	Mostafa Saleh <smostafa@google.com>,
	linux-arm-kernel@lists.infradead.org,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Jean-Philippe Brucker <jpb@kernel.org>
Subject: Re: [PATCH] iommu/arm-smmu-v3: Support IOPF for masters with multiple StreamIDs
Date: Mon, 14 Dec 2026 15:16:50 +0000
Message-ID: <179725501382.436849.4177771923262854253.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261123130859.3487100-1-amitamishra@google.com>
References: <20261123130859.3487100-1-amitamishra@google.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Mon, 23 Nov 2026 13:08:59 +0000, Amita Mishra wrote:
> Currently arm_smmu_enable_iopf() rejects stall-capable master devices
> with more than one StreamID because arm_smmu_page_response() hardcodes
> master->streams[0].id when issuing CMDQ_OP_RESUME instead of tracking
> which stream originated the fault.
> 
> Save the faulting StreamID in fault_evt.fault.prm.private_data[0] in
> arm_smmu_handle_event(), use it in arm_smmu_page_response() to target
> CMDQ_OP_RESUME at the stalled stream, and drop the single-stream check
> in arm_smmu_enable_iopf().
> 
> [...]

Applied to iommu (arm/smmu/updates), thanks!

[1/1] iommu/arm-smmu-v3: Support IOPF for masters with multiple StreamIDs
      https://git.kernel.org/iommu/c/8c622927a43c

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
