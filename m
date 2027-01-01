Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.177.127.206
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798769724;
	b=ssl1ACL8rSIlxvBP6MNgtlIJVPNhu2mxnSL3+Mig3B2tWJh5IqjZ3NDFo+oZLD9a8pel
	 X5PdIznFNs5iegKh/MO8Pys11WWj3XJD+MjeB/nI+u9QMjmf5j/pQKlUDEvmxynrTkRHQ
	 GulkxIBPrRjkCUkpHrTAj5Lsin8JgJ7E+AXnG9MHNJeEKpp4W3C/1+uu+nWUWpnToZ9nj
	 9OvA6QX2atOHApVAgzLW2RIpbGhTlKespqbv+Sy7AuVdTtSI5tFZ2fswsEgX4Biu/xYIx
	 Yb00mdqErUNoeAZ++q6nCmEJfSnRLC2RXaKweipwU/YNs6BOlz7n3Dp0D8SR3gXiufA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798769724;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=OdjzK7Tftx9UP1EmLLrEYqWh5j1Vrhl9cwBn9IWEQ2Y=;
	b=Y2hWVYkxYJj58y/G0SlS6TNZCg/0r+VDW98cwwslraDWW33iGNaPZV8x9HKxY46H3aJ3
	 nYCXk+6w3xoR0pASxgdG4eiXJW/OOArtsYQQS+Jl64pTPs6P/an8hxwsXHEr8Vl4xhNRf
	 tbJlCEjwIQM1oKFs2btzpHK2PakRgnicMdYnnuejoB7yexvsheL8r996+pZ1jQuh5/Hgz
	 byzuNfJTq/UsWlVBLoGnYnxPu1vhd44D9cIuCmL3RvHlWOCR4FKb8rXCE4dCV4uiW/G+u
	 +5E58P6lTM1k+ndAI5keNe0TpW4WE8R2SK2fcQvm5Gj3r+PSNfeEEHk+hdisTDw2IOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eltavine.com;
	spf=pass smtp.mailfrom=eltavine.com;
	arc=none smtp.remote-ip=198.177.127.206
Received: from out-utut-a206.jellyfish.systems (out-utut-a206.jellyfish.systems [198.177.127.206])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19817606A31F
	for <iommu@lists.linux.dev>; Fri,  1 Jan 2027 02:15:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19817606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=eltavine.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eltavine.com
Received: from localhost.localdomain (unknown [64.118.140.61])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA512)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4k0nTC4h26z8sWP;
	Fri, 01 Jan 2027 02:15:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=eltavine.com;
	s=spacemail; t=1798769715;
	bh=OdjzK7Tftx9UP1EmLLrEYqWh5j1Vrhl9cwBn9IWEQ2Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=GZTy/ORwl+2rMDy3LcuMxxs3l32aTOv3R0Crd9G2zEh4WcxH+MfTEHL2fAibB0BU5
	 fgy0OVCA7EEO+WPyLzB7sVVTiNlSaJLVl87zaUyqDkdqxb/ZaXO99PKoBQJybmZ5GN
	 xHtO96iAZueB3dWz7ehVQTMh1dJeeKpkcaNDJWyHyLQCVBbmIrvQNNMrcwiJDOtprh
	 r/tLNQ7+DE2f6Sdi4UDYfSXqPcy13t2dFY59Oenlflch2k8AJ1kpieGFqyj7CHw8Jr
	 ywD1pVbc1MjBo3HDl++vNe5ar8nvsgOoiutZOAt+DopA71Li4l57p4mCCKqoZdExr6
	 RB6YcIbJJ7tdw==
From: eltavine <me@eltavine.com>
To: kernel test robot <lkp@intel.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Kevin Tian <kevin.tian@intel.com>,
	Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev,
	Robin Murphy <robin.murphy@arm.com>,
	Nicolin Chen <nicolinc@nvidia.com>,
	Lu Baolu <baolu.lu@linux.intel.com>,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] iommufd: Drop viommu refcount after unlocking in veventq destroy
Date: Fri,  1 Jan 2027 10:15:08 +0800
Message-ID: <20270101021508.13020-1-me@eltavine.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261231194604.DOlHaw5o-lkp@intel.com>
References: <20261231044508.58439-1-me@eltavine.com> <20261231194604.DOlHaw5o-lkp@intel.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Envelope-From: me@eltavine.com

On Thu, Dec 31, 2026 at 07:46:56PM +0100, kernel test robot wrote:
> cocci warnings: (new ones prefixed by >>)
> >> drivers/iommu/iommufd/eventq.c:233:1-26: __iommufd_veventq_abort() asserts &veventq->viommu->veventqs_rwsem is held but lacks __must_hold(&veventq->viommu->veventqs_rwsem)

This warning appears because the existing lockdep_assert_held_write()
was moved from iommufd_veventq_abort() (where the lock was accessed via
a local variable) into the static helper __iommufd_veventq_abort(),
making the lock expression visible to
scripts/coccinelle/locks/must_hold.cocci.

I don't think we should add __must_hold(&veventq->viommu->veventqs_rwsem)
in this fix:

- drivers/iommu/iommufd/ does not enable CONTEXT_ANALYSIS and currently
  has no __must_hold*() annotations (other lockdep_assert_held*()
  helpers in iommufd, such as iommufd_viommu_find_veventq(), trigger
  the same cocci check).
- Adding __must_hold(&veventq->viommu->veventqs_rwsem) on
  __iommufd_veventq_abort() alone would actually trigger Clang
  -Wthread-safety warnings at both call sites: iommufd_veventq_abort()
  is an iommufd_object_ops.abort callback where veventqs_rwsem is held
  by iommufd_veventq_alloc() across iommufd_object_abort_and_destroy(),
  and iommufd_veventq_destroy() locks through the cached viommu pointer.

So I plan to leave v2 as-is and keep this minimal for stable; adding
__must_hold*() annotations across iommufd would be better done as a
separate effort if/when the subsystem opts into CONTEXT_ANALYSIS.
Please let me know if you'd prefer a v3 instead.

Thanks,
eltavine
