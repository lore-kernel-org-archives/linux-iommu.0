Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514048;
	b=PEm9Dj4rD1JM4txRFoaVqyjcH+OEPXJYytf8wvewH6i/4YJPyXAwa8NTdbOMKey1MbGc
	 nYjQqCvp9i/5634/pDuA6t9JTle67m4cFIRiRT+HBk9ARfNujmaK9+VFw/B4hIBV7cxnN
	 m3labL36T5xApEAoNtF6V4BJa8Qk9IeZ1pfob5JsG0rJEtqEGAwawp6C+56uBVyGO8tYq
	 SPU81dxxrna68Dq9pgBLFLQc5Pi9TjciRhGyTvmmDwbPUI34yJdGLA2r+ximyLfFJfWJq
	 bjpStX2o9MMr2HUcpnRaKsjtKR1grFHaqD0ElL4oTNWhzn4PPuSm/Hl80VxyIQO6L/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514048;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=+EHxkhIfJNVYAhT48qNOL64Ul3RGbC6oqF0veQVXGP8=;
	b=C+Pzupk+vUxQl53SlYUSliFAQOahEPaSmYv/ifRmpTPdXHDeqjuLw/kX0q+dKVAUHn3T
	 4nX1Pm1ZjysHo2Vb/eOHzWae53Ww9LZmgyGNKNgnQtqURM+ulAwxTgIh/X+VVsS9wxzoq
	 ByKfNZH74vyN1SLQ8aFIQsZrj3ssW7IAfmbduYxI8Jx9etOPIt1hsRbDHgzZtDI8kqeSN
	 T7V2SXMS359NuCB9VnjW3X/qMfLCZnLyNVlczJZx39zffus44Wd/ozZZxA9k6JYRKuqEF
	 nUUu5EtN3IudFJedZmz41MMtieRao9LLaJJlzg8bg4mJFqJoG/x67BBN7ePRr5G/riA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KnLndzqz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5998B606A31D;
	Thu, 17 Dec 2026 13:27:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KnLndzqz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 650AE1F0156B;
	Thu, 17 Dec 2026 13:27:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797514048;
	bh=+EHxkhIfJNVYAhT48qNOL64Ul3RGbC6oqF0veQVXGP8=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=KnLndzqz74kFgKYLSWCuzQyWUNOgqGolottFKZxJnAvmE4/CLuLVVSKuoDzbo8CM5
	 Q7rHDrC2+kLLKWIVovNMPnrGvdB0uFOdYMgViHLTZ/bVzekXCW26VF7+7EbQo6+Yq7
	 9/XaZRsxhyHSl3xsRRH9YaHB+rnkIoUWJ+6Mws8voz8kUc8E8N6sZ86les0YpsQ5LN
	 qgGsfX9MQGeUL1X0AfVxvZhKjYOPyfo+XWED+f3PixQ1Kgiif+2Wn9q+0YWzd7WZ0e
	 mCHvIS6ZYYTbEZsZyt+A4ssYdHS1sQQmx0z8T/4SDseIXOUMTVknzPzlQ+tmYbGPRk
	 wX6f2YwWba/4Q==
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
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 0/8] arm64: Unmap FF-A lent memory from direct map
From: Sumit Garg <sumit.garg@kernel.org>
To: Vincent Donnefort <vdonnefort@google.com>
Cc: Sumit Garg <sumit.garg@kernel.org>, catalin.marinas@arm.com, 
 will@kernel.org, rppt@kernel.org, akpm@linux-foundation.org, 
 m.szyprowski@samsung.com, jenswi@kernel.org, robh@kernel.org, 
 krzk+dt@kernel.org, conor+dt@kernel.org, mark.rutland@arm.com, 
 robin.murphy@arm.com, hch@lst.de, ryan.roberts@arm.com, 
 sudeep.holla@kernel.org, ardb@kernel.org, thierry.reding@kernel.org, 
 david@kernel.org, danielmentz@google.com, 
 linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, 
 iommu@lists.linux.dev, op-tee@lists.trustedfirmware.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <aw_sAlZK4LKIF2BN@google.com>
References: <20261111110738.872947-1-vdonnefort@google.com>
 <179578166371.172025.10770561998032628043.b4-review@b4>
 <aw_sAlZK4LKIF2BN@google.com>
Date: Thu, 17 Dec 2026 18:57:14 +0530
Message-Id: <179751403402.126338.14852118337622651501.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2944; i=sumit.garg@kernel.org;
 h=from:subject:message-id; bh=/l2jN4ksfR5Y7ylcv2P6ftvLYIpQTA6FAuL6HSuOwho=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVH5vstHtdyHLD9kfr67Lv2x8oV83sPTbVX41ZpvWDv
 teUeD3FjlIWBjEuBlkxRZbUr9+mbRP6VxtqdYIHZg4rE8gQBi5OAZjIAV1GhuuBwrtf9gQ1/lXP
 NNrJd4Znzss7CwKj2Ra7/ptbcDSrJpXhn8IMlQ8+f7/um5NlwsF7MannSlBpkuDT/dtKywWWn1s
 ezQcA
X-Developer-Key: i=sumit.garg@kernel.org; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C

On 2026-12-02 09:59 +0000, Vincent Donnefort wrote:
> On Fri, Nov 27, 2026 at 05:44:23PM +0530, Sumit Garg wrote:
> > > This series is a follow-up to the discussion that has started here [1].
> > > 
> > > When memory is lent to the Secure world via FF-A, CPU speculative
> > > accesses from NS to the lent pages can still occur as long as it retains
> > > a cacheable mapping to it.
> > 
> > One thing I forgot to ask during last review, in case of hypervisor
> > support like pKVM how are going to handle unmap from stage-2? As I can
> > see from code pKVM doesn't support FF-A lend calls to unmap pages from
> > stage-2.
> > 
> > I think overall it is important to unmap memory from both stage-1 and
> > stage-2 to avoid CPU speculative accesses from NS when memory is lent to
> > the secure world. Is there plan to support stage-2 unmapping like in
> > case of pKVM?
> 
> Unmapping from the stage-1 is enough to protect against speculative accesses.
>

That's fair, I went through the Arm ARM and agree. For the host's own
speculation, the stage-2 is only reached via a valid stage-1 translation.
So with all stage-1 aliases gone, a stage-2 unmap doesn't add anything
there.

It would be good to capture the reasoning and the ordering requirements
in the zap_direct_map() kernel-doc or the commit message though, since
the speculation part is the actual motivation here:

- A speculative read that hits memory firewalled off from NS after the
  lend can raise an SError, so this is a real host stability issue and
  not just a theoretical one.
- The PTE invalidate + TLBI + DSB and the clean+invalidate to PoC have to
  complete before FFA_MEM_LEND, as valid entries can be cached
  speculatively at any time.

> Android's pKVM has an option to unmap from the stage-2 and getting rid of it was
> the original intent for this series. The hypervisor really isn't the place to do
> the unmapping. The platform should be able to work without the need for a
> hypervisor.
> 

Agree for the speculation part, and the series is what FF-A expects from
a Lender when there's no hypervisor: lent memory must not be mapped in
the Lender's translation regime.

However, with a hypervisor as the Relayer the stage-2 unmap isn't really
optional. FF-A spec [1] makes the hypervisor responsible for the stage-2
of a Non-secure EL1 endpoint, and on FFA_MEM_LEND the Relayer must:

"Unmap the memory region from the translation regime of the Lender, if
managed by the Relayer"

including any DMA capable devices assigned to it. So that's an isolation
requirement for pKVM's FF-A proxy rather than something this series should
handle, but it shouldn't be dropped either.

Also note that at EL2 the EL1&0 regime is out-of-context, so the hypervisor
still has to make sure lent memory isn't left mapped in its own EL2
stage-1.

[1] https://support.arm.com/documentation/den0140/k/?lang=en

-Sumit

