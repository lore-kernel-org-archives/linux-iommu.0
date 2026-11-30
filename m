Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048583;
	b=LYRtJgP/5gEykK5edqsUW2wq+pRjs+AjCoBvPESmE2aN+LnPigcH6wHITlLulQXAuzt8
	 AaxUo/9hKm9u+ay8WjxxRoq6eAVF5RangAZ+8rBGASjqir4Lu8MYl4wt7NW9pSdMjUI6x
	 GjhcD8Ba1OIsrOV56IKvb6WCI4bZC9WPuMSKjl6mUr0XfwcGx5fhk4TDjHildCdHDN+Wg
	 LXYdoYqQzdYdvuEekLPkzBB2QbXS1E/Qufj8euPWrPBrYKxuZ6Tdr6anS4Xc2oQOQXj0K
	 TpqZwg/qW4fj7qLiQwzFi+N9hUr+jmsNlZ5ePpyMWqg7cPpf2r0mfEbGNJ3JFuuGx5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048583;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=eh6VXMoSqMq7CH3QbLANiOHbhSbiiiZv9WvN1NMqPus=;
	b=ImpdmyiWI4jhTP4KAKcTxfKPNXzzX8QUhj0fwmsg++2NcPkujfqwDxiQuGhinGkh4hxu
	 xPBW1nnRAFWsP88H+0i/qXTS/6Zf5PUnkbjrHjG95sCGQ71qEWymh6goCLkR03HaEokHl
	 hbJH8XMI00A43aoh6/YsX1FAeuounhC98w9P3AJoT7ea3bPOvXefqWB+VCpN3XgOUhyu1
	 fsjeFA8tEtEt27rhJwpXtQOYZjHGrIbkON/zeg1KWS32t3sKnIDRk4+jrVe/w9ZqyetUJ
	 QcPK4yxOFdpTb0zL9DQd6IKY8iN7JaRJRSBnt8hjsx+ZsFifGxidILpFdknL7GiKcHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=heaBFwtv;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B770F606A31C
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 14:23:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B770F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=heaBFwtv
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so228155ad.1
        for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 06:23:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796048582; x=1796653382; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eh6VXMoSqMq7CH3QbLANiOHbhSbiiiZv9WvN1NMqPus=;
        b=heaBFwtvroz4Huw1nTcF92dpj/WxML0rjmNS3Jgm2ZAQpSQ7GQ36hdjDmHIgHl/j3n
         EzSYVqFAJb1vQQGynE9l9ZpAgXurhDv2PgsxX88LGm1F5yVEOCZPyXNtpXv5V4hVMO9n
         r2pgwkMsxMAkokjWMBrPdQxGpl1aDwbRl3ojcQBie126iFp0uuFodtWGAGVoKP3ldq93
         GQMaF5mE1h8WQyBZPVD5tuBEZwx3SHp/x4kz3Cag2XxHMbUTgfM5XI1iyXFgf0I2QBod
         ofCaaAJZn/xIVW4U11Aopu14TOZPNoXgT1pxO7hW6CI60tC45HMKTXldDCr7jyXFLscI
         Ggvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796048582; x=1796653382;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eh6VXMoSqMq7CH3QbLANiOHbhSbiiiZv9WvN1NMqPus=;
        b=hNxOHRIv8Yt7SVXIGxx3OdkztVruafayAkOQdbPZSqWxBOAmGadqLACqkTGDy3IC1d
         qnzVbCvWDRLZdm3MZA8EOHd9blOzQ2ochGMFVi0nHS8wASAljjm3BbueBVGPHUZKY0d7
         H7lcdTtqO6Z1CwcdbtrwLdchD8lQ0qN51ces5JoFv9Z7TM+hqAu69aIKd7jWyakTLQ0G
         s4ALIwgmawbuQ4avwpg8fZaxZRRLvdrDtCT5h1RNIGsgX0U8iLuX0XOmNVVU2OZjKf+m
         9vhpW66bSH9l7TCv/VCpoUCDoybS6ac5mgBqC4V+oE3BHcIgZUnDkdfBNFo8uSrHNF3V
         RhhQ==
X-Forwarded-Encrypted: i=1; AL+hErGwz8yNA/6HymZtnkD3b1sRFLYeokx6Phn4Tukj3NTnkpMVEOoPvDsxGcH/GEyJ1OOZ1iPhiA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+QAg+z1Dk1j4HCR/15hfQM5pXdHiUM4oFxFpTLGes1F8SkgJYK
	tFTYXD8cgsdDs3gj3K+QmRua79TmUgLcJ/ZalvWEYICWPvjm2JvjQE7Tj4UnXJoC6Q==
X-Gm-Gg: AZFdTZfDfdmO7y3GFTRx2tzgWLQsnQHgtEt61oRZko0dgb7cRzpMv9Ea4ZDCEDLxn5c
	JqWD9JudWBrB43U/ZTuKEz8gGourNYKOM9lqTv2vJNWU92LPJwiWYQN2LI2kR2F9WH2Np1srkh1
	4HAffRLhDFQX5tP4iwlDErGodJz3+rjR7rjSKnNiDpm8SjxFnGU6+XY+FFE1yTVD5ezkH4vxDAv
	GaPzvQwqWhxB8euDBQFteePze+uvkRDZ3G9Z9W4z/JaxwG9+f3US8I/+NuvVNuxnjIZpfeIZek2
	xj1cssmHpCl4df7tLM59is5LNIcDZ43sfvKIiJ+e/1LvxbwwFO7tjDiA2o4awpaL2D2XkPNsQeR
	30IRTvH8egb/3JeBCHUQxQoi4JQbt41lJsVQ1tSuuIPyMNp3PX6mJUuOMUdy+ndZufLCUm0LZs8
	byOPRjGM1HwmLRRPD+cY+giQyNRjy0FsHiTxNxvyuD8Si8kkNJLma/pNygJsJN4zQmwW1pTuyjp
	HiT8csubQg1tXcKtc1Gct2FX8zrcuYTjHcgElHB9XJ9yh3JMQBfKd+OnlpKOE1wFlYJfEe0uAEC
	Y0zFaSuz8eTDayjD1yOaPkhDzvPJH52FAa3EdOoKbRkkTLxsdjoTVr8aVovHdmLz78Y=
X-Received: by 2002:a17:902:e950:b0:2e6:12af:5b04 with SMTP id d9443c01a7336-2f0615b8824mr32121495ad.0.1796048581455;
        Mon, 30 Nov 2026 06:23:01 -0800 (PST)
Received: from google.com (105.211.142.34.bc.googleusercontent.com. [34.142.211.105])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405ffa98esm55436680a91.17.2026.11.30.06.22.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:23:00 -0800 (PST)
Date: Mon, 30 Nov 2026 14:22:54 +0000
From: Pranjal Shrivastava <praan@google.com>
To: Danny Gonzalez <digonzal@google.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>, Jason Gunthorpe <jgg@nvidia.com>,
	Nicolin Chen <nicolinc@nvidia.com>,
	Lu Baolu <baolu.lu@linux.intel.com>,
	Kevin Tian <kevin.tian@intel.com>, decot@google.com,
	sheenamo@google.com, linux-pci@vger.kernel.org,
	iommu@lists.linux.dev, linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] PCI/ATS: Disable ATS when ACS TB is set upstream
Message-ID: <aw2Gvmpwj90pM5Rm@google.com>
References: <20261120002311.394649-1-digonzal@google.com>
 <20261120002311.394649-3-digonzal@google.com>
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
In-Reply-To: <20261120002311.394649-3-digonzal@google.com>

On Fri, Nov 20, 2026 at 12:23:11AM +0000, Danny Gonzalez wrote:

Hi Danny,

> Enabling ATS allows an endpoint to cache translations and initiate DMA
> requests with Translated addresses, which an upstream bridge with ACS
> Translation Blocking (PCI_ACS_TB) set will block as ACS Violations.
> Because pci_enable_acs() preserves existing PCI_ACS_CTRL bits (e.g., from
> firmware, a kexec kernel, or "pci=config_acs=") without relaxing them,
> PCI_ACS_TB may remain set on upstream bridges.
> 
> Update pci_ats_supported() to walk upstream bridges and return false if
> any bridge has PCI_ACS_TB set, leaving the endpoint to use Untranslated
> addresses. Ignore bridges whose config read fails or returns an error
> response (PCI_POSSIBLE_ERROR()) so inaccessible bridges are not treated
> as having PCI_ACS_TB set.

As for this approach, could this be a one-time decision instead of a
config read on every call? E.g. evaluate the upstream TB state once the
endpoint is set up for DMA (after its bridges' ACS has been configured)
and record it in a separate pci_dev flag, like the no_ats bit in David's
quirk patch [1], rather than touching ats_cap, which is still needed to
disable and save/restore ATS.

I realize that's close to what v2 did from pci_dma_configure(), but
callers already assume pci_ats_supported() doesn't change:

 - arm-smmu-v3 sizes master->build_invs from it at probe but re-checks
   it on every attach, so a false -> true flip (which ignoring read
   errors now allows) makes arm_smmu_master_build_invs() hit
   WARN_ON(num_invs >= max_invs) and the attach fails.

 - vt-d, AMD and arm-smmu-v3 decide to use ATS before they enable it,
   and WARN_ON(pci_enable_ats()) on the assumption that it can't fail.
   pci_enable_ats() re-checks pci_ats_supported(), so a true -> false
   flip in between trips those WARNs. My WARN_ON in pci_prepare_ats() 
   makes the same assumption [2]

> Tested by booting a machine with an endpoint advertising the ATS Capability
> behind a Root Port with PCI_ACS_TB set; verified ATS is disabled and the
> system boots cleanly.
> 
> Signed-off-by: Danny Gonzalez <digonzal@google.com>
> ---
> 
> v3:
>  - Move the upstream ACS TB check back into pci_ats_supported(),
>    dropping pci_ats_check_acs() and changes to pci-driver.c and pci.h
>  - Read PCI_ACS_CTRL directly and check the return value and
>    PCI_POSSIBLE_ERROR() so inaccessible bridges are not treated as
>    having PCI_ACS_TB set
>  - Remove the pci_warn_once() logging and separate helper function
> 
> v2 (based on sashiko review):
>  - Move the upstream ACS TB check from pci_ats_supported() into
>    pci_ats_check_acs() called after pci_enable_acs()
>  - Use pci_acs_enabled() instead of reading PCI_ACS_CTRL directly
> 
>  drivers/pci/ats.c | 19 +++++++++++++++++++
>  1 file changed, 19 insertions(+)
> 
> diff --git a/drivers/pci/ats.c b/drivers/pci/ats.c
> index 9cb23780093d..e3c78a575800 100644
> --- a/drivers/pci/ats.c
> +++ b/drivers/pci/ats.c
> @@ -40,12 +40,31 @@ void pci_ats_init(struct pci_dev *dev)
>   */
>  bool pci_ats_supported(struct pci_dev *dev)
>  {
> +	struct pci_dev *bridge;
> +
>  	if (!dev->ats_cap || dev->untrusted)
>  		return false;
>  
>  	if (dev->is_virtfn)
>  		return pci_ats_supported(pci_physfn(dev));
>  
> +	/* Do not allow ATS if any upstream bridge blocks translation */
> +	for (bridge = pci_upstream_bridge(dev); bridge;
> +	     bridge = pci_upstream_bridge(bridge)) {

IIRC, Leon's patch [3] has a similar walk for P2P routes in p2pdma.c
(see pci_p2pdma_path_blocks_translation()) which also handles the Intel
SPT/UPT root ports' nonstandard ACS Control that a plain 
acs_cap + PCI_ACS_CTRL read misses. I think we could lift out the common
logic and use it at both places?

> +		u16 ctrl;
> +		int ret;
> +
> +		if (!bridge->acs_cap)
> +			continue;
> +		ret = pci_read_config_word(bridge,
> +					   bridge->acs_cap + PCI_ACS_CTRL,
> +					   &ctrl);
> +		if (ret || PCI_POSSIBLE_ERROR(ctrl))
> +			continue;
> +		if (ctrl & PCI_ACS_TB)
> +			return false;
> +	}
> +
>  	return true;
>  }
>  EXPORT_SYMBOL_GPL(pci_ats_supported);
> -- 
> 2.56.1.708.g77570a6a1d-goog
> 

Thanks,
Praan

[1] https://lore.kernel.org/all/20261110003353.1824793-1-dmatlack@google.com/
[2] https://lore.kernel.org/all/20261001233338.918408-2-praan@google.com/
[3] https://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git/commit/?h=next&id=9469bccaa3526dc3896cd59d4f25093fa1ae9a65
