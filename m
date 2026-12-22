Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935450;
	b=Iayd9L/u/ToXwkEyh4jzhSJ4ZI7iNI4PUw+IZVM6i6OycBuI7k+U/yaupJ3u81a5RYTg
	 8IuVw0hl2ZxCKhyXTtKZKVetJUMmXgdDFra9ZazrUGK3jKnXXu/xrPhbo6NRu4VzfBaBo
	 7BjYqgux7U07XQJrz7in9KwvSmWdjfgXgpIZe+GtKIuHOztHZS9ayzxHVSOQRoP7c1so8
	 TM/DWCikD/JcI858tnfiHdyYGZN1fSKbzmga/Lc4sV0uIMkdwvEom8IrhWeECfOCMEbWY
	 jRYIzlg9vhZZfcSlcJT/hfmwJHPkh5Zm6qlBM4mDvi9KNWrBs1n7gLsmJRRSYSwlBDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935450;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LrbLW0XP4prhXKf+YT9Bk36QMaWmZEv6tEIX7Vj9gFQ=;
	b=3dM7t2Zwj2JT842NGoe3mPXTWmrr2F7OoTTTVltEAUpQwdMJ7KrFSvnZyxclnvxi+vFd
	 xQlYwMuY3a5q/rsgNl+igGyvJ6sy9nQOyau3G8vmsS4uVoyzJp+pYZAlfhCbKLdEv+KeG
	 9SV4sgCvO0Y8j9pxOnhhbQzk8Arj6CKhjafvNrjQBpTnOYeL5uKuT12VTTvlCzMyWWDFS
	 y375twT7uu0mn9Gk7LM7BvtWgDEg2IvUb2hoUivk6MUOuGsORzvo/PBicL139MZLVyJjV
	 jIqzCCJ3902WYubtQXkG+pug6lYUxaba5p+2lPBOddN/Xn04SVhdYDmX3M/Z0iDuBuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XdhJWmV0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2811B606A339;
	Tue, 22 Dec 2026 10:30:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XdhJWmV0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E8951F000DD;
	Tue, 22 Dec 2026 10:30:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797935449;
	bh=LrbLW0XP4prhXKf+YT9Bk36QMaWmZEv6tEIX7Vj9gFQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XdhJWmV0rXb43r3E+QNE76+u2W8DJTy3CvDDfzCAEmhV5p7N07TR7ct9vbesxu986
	 innkLerRrmtQwYxy+RTkdfNUX4H7o0LONvEmR3zmVaTeVry2CCUO7+0nCvqts69wdI
	 Rq9kSLYGsoevtkD2E1ThHN3+8T/U0X9EFDnDJlJ+RMJpe0Ar9tjG+moHBkFFdSvrvL
	 Lro6aqJXX2bIFXs13D+cTJq3smf4WWJW2K7d0Gg9P3JpPw50FRg+e4zH+4n9AUO0AJ
	 Mi6UnGKZDB4xGrPruK5iuDjvgGhSXvIjrMs4FGiTtqp08Ikf+DXdVMszqYtVjv2E5x
	 HjJSVd4TFZlgg==
Date: Tue, 22 Dec 2026 10:30:42 +0000
From: Will Deacon <will@kernel.org>
To: Fabricio Akio <fabricioakio@gmail.com>
Cc: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
	Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, Val Packett <val@packett.cool>,
	linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v5 02/21] iommu/arm-smmu: Add interconnect bandwidth
 voting support
Message-ID: <aypRUlGOmcN63u9-@willie-the-truck>
References: <20261201-smmu_interconnect_addition-v5-2-4d22c4b85e30@oss.qualcomm.com>
 <20261222015853.1089366-1-fabricioakio@gmail.com>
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
In-Reply-To: <20261222015853.1089366-1-fabricioakio@gmail.com>

On Mon, Dec 21, 2026 at 10:58:42PM -0300, Fabricio Akio wrote:
> On Tue, Dec 01, 2026 at 09:01:32PM +0530, Bibek Kumar Patro wrote:
> > @@ -659,6 +699,8 @@ static const struct arm_smmu_impl qcom_adreno_smmu_500_impl = {
> >  	.alloc_context_bank = qcom_adreno_smmu_alloc_context_bank,
> >  	.write_sctlr = qcom_adreno_smmu_write_sctlr,
> >  	.tlb_sync = qcom_smmu_tlb_sync,
> > +	.runtime_resume = qcom_adreno_smmu_runtime_resume,
> > +	.runtime_suspend = qcom_adreno_smmu_runtime_suspend,
> >  	.context_fault_needs_threaded_irq = true,
> >  };
> 
> In fc543b428340 as applied, and in next-20261221, these two lines are in
> qcom_adreno_smmu_v2_impl, not in qcom_adreno_smmu_500_impl. The hunk's
> context is the same in both structs, and git apply of this mail on
> fc543b428340^ puts it in the first one (offset 27, the other hunks 33
> and 37).
> 
> So qcom_smmu_500_impl0_data gets the path in icc_init and
> qcom_adreno_smmu_500_impl never votes on it. I have no SMMU-500 board
> to test.

Thanks, this is probably due to a conflict with the identity domain stuff
which initially broke the build :(

I also can't test any of this stuff, so I'll have to rely on the Qualcomm
folks to send a fix for this if it's broken, as it's now in Linus' tree.
I'm also going to be away until the 4th.

Will
