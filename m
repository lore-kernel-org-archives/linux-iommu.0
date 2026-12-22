Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932480;
	b=0rEDyI3mBAPqLlOsSFekulDv91EbUw0s7OEg6+IpA8YyaLXyPeSavGCk07kHQEqJcoRC
	 kA26VJrP7NZjkGPIzIcfU1MTUhPMCemYKPFaNCnv303zCNZ6H981nYPczZ8uKUprcUWEc
	 BJH60zBokm2KyxIgtwnJJAovdxWNLUTjIAqolNLuTDPKiFR3VUCMP/5nsfWN9B2L6rRXT
	 8LX+Z95Yf2kFjQdec1OZrJNL83FHoApI8PY9L90Usm0Vs2r6M1vNWASFFqYkGuZTr3myg
	 g7DUtrhceLH+0ufSzmSI0ZBI+XFddXrZqlBJu5OpX4mOGLGWQavfHPt99occE4WIGQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932480;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=MQWCqAvsmR+xLJRKiit+WcIqbs9laVD3KZJgrP5zaHg=;
	b=fpNqyeju5IsnzkOpwGNC06QFFBOTgk1hTj0Y3vSZzNmXMXop9FDq/tm67CjIT7Ozg9eI
	 KgwTMo15j2SdaqwlCQ1eX7lLw4QllM8uGQYFtF51nif9xD24yFSgMyuCmxh17RlzBBv/2
	 3i+ixW67qPzNVDZ3Uj0FXnWd62diB+XyPFB0Y9deSZCu8b0sawnHpHBq/s3P3ZGyWlDMl
	 GA+vrpawnAmfRMCujUDzSo4VjRpdC72VwjkD09Nd9yrBL7u4WnB5m8A5OERCIeSAaDhBF
	 5E4zSRSlWAzj1X+VYDFGrqfHJecZ88ovQVucZq88FOYA4xtopBb5mMTv2RfyaNd2Jvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DOnfDtE3;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C528606A31A;
	Tue, 22 Dec 2026 09:41:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C528606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DOnfDtE3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797932479; x=1829468479;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=MQWCqAvsmR+xLJRKiit+WcIqbs9laVD3KZJgrP5zaHg=;
  b=DOnfDtE3+AqjlQP/nl3qFuwFqMZaTALmAz8IlWUlx2qsscSMWzdjIlXZ
   /N0RhoQl6++p5miNRNShWp4xKBcwitzNXTx1YG6JTsn7Do9dRlG5bkIjE
   eMn15FocikImprms6Kc3dCGL1Qjy2j0tqmw0dp3S+w3NrAZFY+kcDdiKb
   oHdb4M7cVLmzAQOst0ESVgFcbi7zCsSqifhj3OYF2jPKK0tPVKI/tlSjL
   sAYR7L+BQzR1ofrQaPjcukkKGlfrKOhsHWIH2BMNJ0d5NWLf0kP8XBWTw
   /oHrhImOEEqP2AtJB+BvL6L41oTUKtm7vhc3zsO3mAxDs7Z+HFVxgt+co
   w==;
X-CSE-ConnectionGUID: E+U+lvZ4SAGyaR4cpNAvDg==
X-CSE-MsgGUID: HfjA+KeeTVqweVDxcfJjXw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7037650"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7037650"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 01:41:19 -0800
X-CSE-ConnectionGUID: CYfMGe7gT8OBkezCXXaocQ==
X-CSE-MsgGUID: yii0re5/TpS6e/gCaVIYBg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="20956238"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO localhost) ([10.239.47.46])
  by fmviesa013.fm.intel.com with ESMTP; 22 Dec 2026 01:41:13 -0800
Date: Tue, 22 Dec 2026 17:27:29 +0800
From: Xu Yilun <yilun.xu@linux.intel.com>
To: Baolu Lu <baolu.lu@linux.intel.com>
Cc: "Tian, Kevin" <kevin.tian@intel.com>,
	"iommu@lists.linux.dev" <iommu@lists.linux.dev>,
	"x86@kernel.org" <x86@kernel.org>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	Jason Gunthorpe <jgg@ziepe.ca>, Kiryl Shutsemau <kas@kernel.org>,
	"Edgecombe, Rick P" <rick.p.edgecombe@intel.com>,
	"Li, Xiaoyao" <xiaoyao.li@intel.com>,
	"Gao, Chao" <chao.gao@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H . Peter Anvin" <hpa@zytor.com>
Subject: Re: [PATCH v4 5/6] coco/tdx-host: Add skeleton to support PCI link
 encryption
Message-ID: <aypCgX4Bk1mJ1rAY@yilunxu-OptiPlex-7050>
References: <20261212035940.504658-1-baolu.lu@linux.intel.com>
 <20261212035940.504658-6-baolu.lu@linux.intel.com>
 <SA2PR11MB4844685096F3EC7949A03EA68C5C2@SA2PR11MB4844.namprd11.prod.outlook.com>
 <22469b1d-7a79-4fe4-b32b-40f9931bf971@linux.intel.com>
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
In-Reply-To: <22469b1d-7a79-4fe4-b32b-40f9931bf971@linux.intel.com>

On Mon, Dec 21, 2026 at 03:00:57PM +0800, Baolu Lu wrote:
> On 12/18/2026 4:09 PM, Tian, Kevin wrote:
> > > From: Lu Baolu <baolu.lu@linux.intel.com>
> > > Sent: Saturday, December 12, 2026 12:00 PM
> > > 
> > > +static bool tdx_supports_tdisp(const struct tdx_sys_info *sysinfo)
> > > +static void tdx_tdisp_init(struct device *dev)
> > 
> > why 'tdisp'? it's never mentioned or explained in any patch...
> 
> Fair point. 'tdisp' is beyond this series. These helpers actually gate
> and register the link TSM, so I'll rename them to
> tdx_supports_link_tsm() and tdx_link_tsm_init().

Previously Kevin suggests we call this feature Trusted I/O. I'm good to
it. So if everyone agree, we name it tdx_supports_trusted_io()?

> 
> Thanks,
> baolu
