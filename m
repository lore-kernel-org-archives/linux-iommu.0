Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579097;
	b=2lnR2PLUIcrsENIPcO+H2i0yNEkfUW+byMqOaaD6DezfEXVy6oN7MU9z8sce37enyofX
	 SbkenfaxxwB2Uho5CpT4FuFqXvZvw3cIF0E8l+kbeq5+gn1dIzHBlaoq087+mGnP67mPi
	 wnCJQcm1xAIuqhIfvK5Y3m59aa/jcF8OfInhVTaUd0uB6UfqBAOagZExgyL+W7KCuJ3lR
	 Z2x6oBS8T231KP0OAUWO+p5NqZVAyzExSZxI1hAgXlFe6FVTT1RP6vS6OzKkZLyQHxItu
	 ipWwA3oWMu9FDcw8SYjY+X1wLrxCYVTogbXfsM3pCXNgHg9Puf673EHLZuYKzLlur0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579097;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Cc:Subject:To:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Spam-Status:X-Spam-Checker-Version;
	bh=dKzoN91bB4CrDTjU2MimQ5kp2PpeJvP3tlKrmfjoVM0=;
	b=VEZtrAZBex6eLpootkgoT40I0FNugz6Tstl4ypTJTkJjjwId5/QKA9zN0ukBsAejewjU
	 cFoHChjrcHkKS/4xhec2r/Sb+RTf/FQadOeY6USzI0pdGubzr2/8gSHpBng8JsiXk3hS/
	 agIT+WSEIzx1MA59vSQcdJxYRgM66eOabnN94KSVwzvYpd4Y8paXdLnFauZKtYmPMhgP+
	 2KyiZ5/mRNz6JCfCpc557/4wFZwxQ+GmmFpW3MhF6CXpEk75h0GtsEUtmi1vRPPEV7c1n
	 +0tiyc77UoCm0fHD+mvzoTN+dNpCslwANYbtKLAwhJ8yRgm5xpSw6YENWTDtW5sHijQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=gHmSRUhE;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B88E2606A32D
	for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 07:31:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B88E2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=gHmSRUhE
Received: from [192.168.166.159] (unknown [4.194.122.162])
	by linux.microsoft.com (Postfix) with ESMTPSA id 7A6F920B716D;
	Thu, 17 Dec 2026 23:31:25 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 7A6F920B716D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797579095;
	bh=dKzoN91bB4CrDTjU2MimQ5kp2PpeJvP3tlKrmfjoVM0=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To:From;
	b=gHmSRUhEwPlzN300PVh2QV6ZIQWJiHw8XzZKXk+lTFSlOKM8QHsRaDDLjHdkBHu41
	 ajfrN8fZq+VBFdKFnnc2ZBSKLsmDuTt1l5QaD8AQSQQu//HvIh0c40XSDT14arisjP
	 QCP/KLUj9I6vZxpG9PL+fBnbyPxHsGbMmok5aJuk=
Message-ID: <79b70687-54c5-43e9-bbea-1e801aaeaa07@linux.microsoft.com>
Date: Thu, 17 Dec 2026 23:31:22 -0800
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>,
 Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
 easwar.hariharan@linux.microsoft.com, tgopinath@linux.microsoft.com,
 mhklinux@outlook.com, wei.huang2@amd.com, nathan.lynch@amd.com,
 linux-hyperv@vger.kernel.org, linux-kernel@vger.kernel.org,
 iommu@lists.linux.dev, Haiyang Zhang <haiyangz@microsoft.com>
Subject: Re: [PATCH RFC 0/3] Hyper-V: Add SVA support for Linux guests
To: "Joerg Roedel (AMD)" <joro@8bytes.org>, jacob.pan@linux.microsoft.com,
 zhangyu1@linux.microsoft.com
References: <20261218-hyperv-pviommu-gsva-v1-0-4e3501505ea1@linux.microsoft.com>
From: Easwar Hariharan <easwar.hariharan@linux.microsoft.com>
Content-Language: en-US
In-Reply-To: <20261218-hyperv-pviommu-gsva-v1-0-4e3501505ea1@linux.microsoft.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/17/2026 23:20, Easwar Hariharan wrote:
> Linux guests on Hyper-V can use assigned PCI devices for DMA, but the
> guest IOMMU driver cannot bind those devices to a userspace address
> space. As a result, a device cannot use the same virtual addresses as
> the process that submits its work.
> 
> This patch series adds Shared Virtual Addressing (SVA) support for
> PASID-capable PCI devices assigned to a Hyper-V guest. Using the guest
> process's CPU page tables for stage-1 I/O translation, the device can
> DMA directly to and from userspace buffers using the process's virtual
> addresses.
> 
> Patch series structure:
> * Patch 1 defines the Hyper-V PASID hypercall interface.
> 
> * Patch 2 share the x86 Hyper-V guest virtual address list helper with
> the IOMMU driver.
> 
> * Patch 3 is the meat of this series and uses the hypercalls to manage
> PASID bindings and forwards range-selective and PASID-selective
> IOTLB invalidations from the guest's MMU notifiers to Hyper-V, which
> owns the hardware IOMMU.
> 
> Testing:
> * This series has been validated with the following devices:
>   - Intel DSA devices assigned to the child partition
>   - SDXI VF devices assigned to the child partition on AMD platforms. This
>     was based on v2 of the SDXI kernel driver[1] combined with an
>     LLM-assisted implementation of userspace character device access.
> 
> [1]
> https://lore.kernel.org/all/20260511-sdxi-base-v2-0-889cfed17e3f@amd.com/
> 
> Future work:
> - Page Request Interface (PRI) is not supported, so workloads must not
>   rely on device page requests to fault in missing mappings. This will
>   be addressed in subsequent updates.
> 
> - Only userspace SVA is supported. Both kernel-mode SVA as used by Intel
>   DSA and gIOVA with Pasid is not currently supported. Work on this is
>   in progress.

- Also work in progress is hitless replacement/attach-on-attach binding
of page tables to Pasids without transitioning through a DMA blocked
state.

Thanks,
Easwar (he/him)
