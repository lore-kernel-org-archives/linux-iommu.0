Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268718;
	b=ah80YwhkoxG2l5YiHARQtMlpowhUfskjuomU82BKCnvXyimum1S7VoYx9wAHfKr6WA7l
	 icZ9fLpeb/zzW22BirYPcQevaNQgheGG0OaAreOf5vnuXDM/MfwGK97YQ/2K2CVfSyNB3
	 jrYTuf6tspLg/7fvQZXzkhYTZi0XxoC+ykoN3dY5kOwQ3WU6IvJ4aS9zUdOGlqaSHM5CK
	 MZPLGIQvV+UxOkm9bRgwLUM52QHHsKbZGdfMUl1PD5SCmIYwxqcOFLMq6qCsmmYSlfL/N
	 5vwNESEc6PQ1SC8AAGuKdyxRdDJuLaR9rwazQI+00JvXgHk17dieOAliQ/dF0Cjqvfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268718;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Spam-Status:X-Spam-Checker-Version;
	bh=piIQHco/72FL/3WIuW0/feMe5S+orQE6oBD440cLErM=;
	b=5Xm266OocqNxNlwgIwHwDWKoHaqSuQIDyFr0ZuLh9+0DahsZk6WuY9r2jHiDpFAsrv+b
	 oBmMC7KJRCC0Yiri6L/maNi5Ym49YDctNLO9KsKoaomhcyRzHPRsq6Wy3h9A1TIdZMCbE
	 44XnRt/R5Smbjpu9Ud70UE87osJ14Yik9rY4g/6Z17cLazodSLlvHarJP2sEyUozCr3aS
	 /f+d/IoHIght1cOQTPemQLMLGw5ip69i19vy5QAaj1ftrzn3DAjptqdlFXgckYPVB1WMV
	 cYT9kyCKDP2wYyUjewxf/Uvz++osy9u1kp8zuNwWfeumkK9IRSX0Q5Xlq+QNEw3whYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=Y43ntomO;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0DE22606A327
	for <iommu@lists.linux.dev>; Mon, 14 Dec 2026 17:18:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DE22606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=Y43ntomO
Received: from localhost (unknown [167.220.232.102])
	by linux.microsoft.com (Postfix) with ESMTPSA id C45CF20B7168;
	Mon, 14 Dec 2026 09:18:30 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com C45CF20B7168
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797268711;
	bh=piIQHco/72FL/3WIuW0/feMe5S+orQE6oBD440cLErM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Y43ntomOsaNYOO+7+S1AdH0h5roubRDz4KprRHfiaxe7Eb48esJZ2NEql1GTknwd0
	 Q4CI+Rj2ORcEt8C+O/R7G5f+Jy4dzp5MNcZ3J6dl6WTycW+QRzG37tcZdlcCxIb1ps
	 2P9IJhWQD1VdV6vfbPZ8UCOhF4pGRoO+X1ER2ifQ=
Date: Tue, 15 Dec 2026 01:18:34 +0800
From: Yu Zhang <zhangyu1@linux.microsoft.com>
To: Mukesh R <mrathor@linux.microsoft.com>
Cc: linux-hyperv@vger.kernel.org, linux-kernel@vger.kernel.org, 
	iommu@lists.linux.dev, linux-arch@vger.kernel.org, jgg@nvidia.com, 
	jacob.pan@linux.microsoft.com, haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com, 
	tglx@kernel.org, mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, hpa@zytor.com, joro@8bytes.org, will@kernel.org, 
	robin.murphy@arm.com, arnd@arndb.de
Subject: Re: [PATCH V5 5/5] x86/hyperv: Implement root partition IOMMU kernel
 only driver
Message-ID: <awo7im5i36tpiykbpwupsiabn4zxlilu4sm2zjysyklyzzxn6a@ii6p7dluonyq>
References: <20261211014556.972667-1-mrathor@linux.microsoft.com>
 <20261211014556.972667-6-mrathor@linux.microsoft.com>
 <h3sn6752hs7sszg4g25e3k2iwnrlkxslzjp7v4irshbx3xin3r@rx5eillllrtr>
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
In-Reply-To: <h3sn6752hs7sszg4g25e3k2iwnrlkxslzjp7v4irshbx3xin3r@rx5eillllrtr>

On Tue, Dec 15, 2026 at 12:18:46AM +0800, Yu Zhang wrote:
> On Thu, Dec 10, 2026 at 05:45:56PM -0800, Mukesh R wrote:
> > Add a new file to implement a kernel only virtual IOMMU that works
> > on Microsoft Hyper-V hypervisor (aka MSHV) in privileged VMs aka
> > root VMs. The hypervisor claims the IOMMU upon boot, and this driver
> > communicates with it for creating and deleting paging domains, attaching
> > of devices, mapping and unmapping of pages, etc. During boot, hypervisor
> > automatically creates identity and blocked domains, so there is no need
> > to do hypercalls to create them. This is a kernel only driver and only
> > supported on baremetal root (and not L1VH root) without any guest passthru
> 
> Nit: "baremetal root" sounds a bit contradictory since the root partition
> still runs on top of Hyper-V. Could we just use "root partition (and not
> L1VH)"?
> 
> > support. Support for guest device passthru will be added incrementally.
> > 
> > Signed-off-by: Mukesh R <mrathor@linux.microsoft.com>
> > Reviewed-by: Jacob Pan <jacob.pan@linux.microsoft.com>
> > ---
> >  arch/x86/kernel/pci-dma.c            |   2 +
> >  drivers/iommu/hyperv/Kconfig         |  13 +
> >  drivers/iommu/hyperv/Makefile        |   1 +
> >  drivers/iommu/hyperv/hv-iommu-root.c | 620 +++++++++++++++++++++++++++
> >  include/asm-generic/mshyperv.h       |   3 +
> >  include/linux/hyperv.h               |   6 +
> >  6 files changed, 645 insertions(+)
> >  create mode 100644 drivers/iommu/hyperv/hv-iommu-root.c
> > 
> > diff --git a/arch/x86/kernel/pci-dma.c b/arch/x86/kernel/pci-dma.c
> > index 75cf8f6ae8cd..560d8a4f6e1d 100644
> > --- a/arch/x86/kernel/pci-dma.c
> > +++ b/arch/x86/kernel/pci-dma.c
> > @@ -8,6 +8,7 @@
> >  #include <linux/gfp.h>
> >  #include <linux/pci.h>
> >  #include <linux/amd-iommu.h>
> > +#include <linux/hyperv.h>
> >  
> >  #include <asm/proto.h>
> >  #include <asm/dma.h>
> > @@ -103,6 +104,7 @@ void __init pci_iommu_alloc(void)
> >  	gart_iommu_hole_init();
> >  	amd_iommu_detect();
> >  	detect_intel_iommu();
> > +	hv_root_iommu_detect();
> >  	swiotlb_init(x86_swiotlb_enable, x86_swiotlb_flags);
> >  }
> 
> IIUC, on Intel platforms, even if "intel_iommu=off" is used,
> detect_intel_iommu() eventually will read the intercepted DRHD
> register in dmar_validate_one_drhd(), which returns all 0xFFs
> in the root partition). So "intel_iommu = off" does not really
> matter.
> 
> And for AMD platforms, amd_iommu_detect() only checks the ACPI
> IVRS table without probing its registers, so  "amd_iommu=off"
> may be useful - but still not kinda annoying.

Sorry for the typo. I meant still kinda annoying. :( 

B.R.
Yu
