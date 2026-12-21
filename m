Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857633;
	b=fsSommDgvuK4JNRAW2ZMXT9bUoyfM5oaOhmzt/KyDNlPGx8Y57t3IfF8d1/o52jrqiih
	 EfDMJEdCaRiy4BJugrfBgNaOW0HSpFi6MbqdqDCWNMbg09SZoUAq3ucucd12Y2G+QLEmS
	 OoOUCMPtLnvJLWdZtbWDt97Nt53IffttwhCLTqIvZpYk4UGl12kJNF8R+UAfoi4OoP/k8
	 P54ZxEQBFIRv+fE6QoiCgfFQ2v8H7Ppmrg2hcT8dfYr1x+VlPJYF1b348HaMGMAgCZmlk
	 IKrAvgWvVmGmbMEo5SOCHX39GmDoAlvnu8baJKCLFpBFwaF7rI0IROWpU1pFaP0jo6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857633;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=9i3NeeJ1hoz2oyrSWYuOyuPQBCp3BiB685P5YT6ucWo=;
	b=iLEmsotpugWWf59lKr3Xm0oxZQ+pyQTa53oB8Dc6nP1B4bl33jQ4h9fkw+XjnR6BV5UP
	 0gDFkAKu8qbNBLWFDyBO45EKeRO0DgdTtMEbG158EbUVy4ghUzoYxCMpxVNfMh0qi9FeK
	 PMKFVDezaDEn8pX1weqhSidbS4gAV6n8phUCmEfvQ3p17UCNqJttHralN77tvbyPC65ph
	 HB30UyEbozhV2UAHOfSANNZ4F8lvMDE85uFGp9oFXuGKiAO4zBgH/x6ZfHylNrdpS3cQv
	 JVciKVwTs2e/TLHIhUOckd6rMWOqQ+b7NcGobL9ycigFXEhZ9jQrXD++ueg/lIFyxPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BQFduIKM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53B1F606A333;
	Mon, 21 Dec 2026 12:53:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BQFduIKM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA2471F000DC;
	Mon, 21 Dec 2026 12:53:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797857632;
	bh=9i3NeeJ1hoz2oyrSWYuOyuPQBCp3BiB685P5YT6ucWo=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=BQFduIKMHWUlApeXCGESMrzkXRJH6Yuv3z5KGt6PbKb27HR/r0xyvrXaemfh53wdO
	 oB8kQhv6N2AmthbJoT06KVKT7U59MtLWZNtZpPia6kDFT2CkTDNsfZVF4L/yIo6BwW
	 PnsMJY/0VdvkeDMTWAOSC3xZvlf0rcNo5xKaDGD5zgIFDICefQab/5Y88Y1SOKgju2
	 TKI4P4/LfWk/z390GOpRuJTI6++rKq7EOXCwdre7bJITUn51RhRa3jQEnUKPh7NjBS
	 9RxmK8S+cLGJzeLZJvUSTHmozwYV5ZNfAM03LjAcnnKxlc6W7Aei3m7yEScYCywsRP
	 npR7uzRatUR2g==
From: Pratyush Yadav <pratyush@kernel.org>
To: Samiullah Khawaja <skhawaja@google.com>
Cc: Joerg Roedel <joro@8bytes.org>,  Will Deacon <will@kernel.org>,  Lu
 Baolu <baolu.lu@linux.intel.com>,  Jason Gunthorpe <jgg@ziepe.ca>,  David
 Woodhouse <dwmw2@infradead.org>,  Vipin Sharma <vipinsh@google.com>,
  Pranjal Shrivastava <praan@google.com>,  David Matlack
 <dmatlack@google.com>,  Robin Murphy <robin.murphy@arm.com>,  Kevin Tian
 <kevin.tian@intel.com>,  Alex Williamson <alex@shazbot.org>,  Shuah Khan
 <shuah@kernel.org>,  iommu@lists.linux.dev,  linux-kernel@vger.kernel.org,
  kvm@vger.kernel.org,  Pratyush Yadav <pratyush@kernel.org>,  Pasha
 Tatashin <pasha.tatashin@soleen.com>,  Andrew Morton
 <akpm@linux-foundation.org>,  Ankit Soni <Ankit.Soni@amd.com>,  Nicolin
 Chen <nicolinc@nvidia.com>,  John Starks <dev@jstarks.net>
Subject: Re: [PATCH v9 01/18] liveupdate: Export symbols needed by modules
In-Reply-To: <20261214011648.1324877-2-skhawaja@google.com> (Samiullah
	Khawaja's message of "Mon, 14 Dec 2026 01:16:31 +0000")
References: <20261214011648.1324877-1-skhawaja@google.com>
	<20261214011648.1324877-2-skhawaja@google.com>
Date: Mon, 21 Dec 2026 12:53:43 +0000
Message-ID: <2vxzik0m6bhk.fsf@kernel.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Mon, Dec 14 2026, Samiullah Khawaja wrote:

> From: Vipin Sharma <vipinsh@google.com>
>
> Export liveupdate_register_file_handler() and
> liveupdate_unregister_file_handler() so live update file handlers can
> be registered from modules. iommufd uses them in a subsequent commit,
> and it can be built as a module.
>
> Reviewed-by: Samiullah Khawaja <skhawaja@google.com>
> Reviewed-by: Pranjal Shrivastava <praan@google.com>
> Signed-off-by: David Matlack <dmatlack@google.com>
> Signed-off-by: Vipin Sharma <vipinsh@google.com>
> [skhawaja: reworded the commit message for iommufd]
> Signed-off-by: Samiullah Khawaja <skhawaja@google.com>
> Reviewed-by: Lu Baolu <baolu.lu@linux.intel.com>

Acked-by: Pratyush Yadav (Google) <pratyush@kernel.org>

[...]

-- 
Regards,
Pratyush Yadav
