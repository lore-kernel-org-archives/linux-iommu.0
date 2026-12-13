Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797173035;
	b=SFhO4AeDVxF4r4X+BXeToFOLdJ3wlSasoSmaRtLDxEZziSE2gA3sQ6S6pK6BNmVJ50nq
	 CD6EXlrgU1eU80/8xAl2/DzQOY8e8O+o1Lvf4nzCQgKE4KpqgX41tOSvVCaKMwkzCn6Qi
	 ncSNaR9KlLoa9k/HdXIlTHSlIYhMrbVwnSzjMkYV5Oou0CWGCuEHJUGFOcOMcJSGrwKqT
	 q/1Cb8U88i1N+teLTlQeSFna8NwpKr4PgbuVQJMIMWIlW/ZxKVQJOhegP0RsOKCUJB0GF
	 xC5j0b6RnvlQa+95dD0I4vEGgPa8uvxWlLb0sGVRCZkjJh97ff1mj0yQLMo+OCbwnkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797173035;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=c8xihsEvJztK+njXIZ9RUg0FYior2+4P0pxRvd+acJQ=;
	b=kprM9/lqhhFSjGVgUgGERSL+KQB1LDa8c/vVCdQ3p10JLpfH+f5Sxn/1UomkkhDmeDhg
	 2STjyD3j4txwqCuEPcuNJp3scwSoNbA0NWxdx7RTHhj93d+TfJMD1D65jeT0EOV3RRMfl
	 z7HdpxJAzf9mzIr+31YA0XNAJsTjEVKOQqXzzqLjLwzdaGPCSqIBr13lbU6BfP6ig8JGo
	 GwjH5aJpckfhG/5WilEmdQQfXlyktjo7i7CZuImnwEjAfM2zl4mWnUcLa6C3V/QOhCz2A
	 kejBHlUeu0Jy2r/y4tzqkxy3B32PTmp5p88fpC6URL5qx20p1qCVNux45aSM27BOxBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cikXDMIr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D19FD606A31D;
	Sun, 13 Dec 2026 14:43:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cikXDMIr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF8B91F00936;
	Sun, 13 Dec 2026 14:43:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797173035;
	bh=c8xihsEvJztK+njXIZ9RUg0FYior2+4P0pxRvd+acJQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cikXDMIrTkx4dh+NDQt2LYp8ttNnouKnlloBkiCvuD3xNeAEPhAPWW+OHAIXMB/i+
	 IDbWpABH8cBP9hIAdHRV+mrLdD3b8b6vPjfthr/Tpb1uRlcZv07CzGwcIuko1a0RCS
	 fNALV2dDufhJ4+VhqCFXwK2K2OYH2QkgnOWMQwSpXCf07TbBnG8s2O8vRJEtPwXwbf
	 gOJzV9SSVhcnzZnL9tn+Qm5zHVPDUdXSj8v4EJXVbIjwoE6xxsBfr16/CqWLwz4ZB1
	 VoLlubJSV2KqsyYMo7HpIvmocwZnXZvmmMwvebHoyKEoI4rmrTvifnAfnMP5jcrkT7
	 ie8PuTS0/f9oQ==
Date: Sun, 13 Dec 2026 14:43:49 +0000
From: Will Deacon <will@kernel.org>
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Linux PM <linux-pm@vger.kernel.org>,
	Linux Driver Core Development <driver-core@lists.linux.dev>,
	Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>, iommu@lists.linux.dev,
	Brian Norris <briannorris@chromium.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Subject: Re: [PATCH v1] PM: runtime: Eliminate __pm_runtime_put_autosuspend()
Message-ID: <ax6vJShAElzxksHa@willie-the-truck>
References: <13014755.O9o76ZdvQC@rafael.j.wysocki>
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
In-Reply-To: <13014755.O9o76ZdvQC@rafael.j.wysocki>

On Tue, Nov 24, 2026 at 05:36:41PM +0100, Rafael J. Wysocki wrote:
> From: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
> 
> There are two users of __pm_runtime_put_autosuspend(),
> pm_runtime_put_autosuspend() and arm_smmu_rpm_put(), but
> the latter duplicates the code from the former.
> 
> Fold __pm_runtime_put_autosuspend() into pm_runtime_put_autosuspend()
> and make arm_smmu_rpm_put() call the latter.
> 
> No intentional functional impact.
> 
> Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
> ---
>  Documentation/power/runtime_pm.rst    |    1 -
>  drivers/iommu/arm/arm-smmu/arm-smmu.c |    7 ++-----
>  include/linux/pm_runtime.h            |   26 +-------------------------
>  3 files changed, 3 insertions(+), 31 deletions(-)

Acked-by: Will Deacon <will@kernel.org>

Will
