Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650646;
	b=EFvSl7G5RBYSR11teA+kK4CvBXFgi5Svw7s2YmKx/6R3xK8Ql69WCV0+vFQjdbTLabv4
	 S2PzsXgXGFw4dP+M4MyboaBsEloC2Dh/mvHAIczCpV/Z6qzIS33+hojbH1CpbITjBozzY
	 nh7vE66e7ZMN3Ppagj5JPICW8mvFM1+rpiZFoKXZqMmKKvVPHxsvxe5/xSJlqGv1656Dd
	 nfCmV6sOFqGFTtjllEhUX1dcvxhDX+ImLHTjjrwqm5IMCpHHi+F89lOoiWnBBoIkYgkH1
	 raipSqPI53lJZ7ZdO92P6Jo/4GXAhSDaN7sXopFXml+i/QQT7e4Rds+KWDoWuTU5+5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650646;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=fopdSLjUahFpA9/2RzQXfBMLWAz5Gz7bmrXSp6lvjEk=;
	b=oZaDxRspityrnDxWw/q7gK3CorTgW1h8QdGmR0BCXzcYZFtISlI59U4ASE9zy4WfOVvm
	 Nv6lCQ1JxCM8WR3RiLc2W3Y/lh45EweVNGMq393p9p0qyLaPSbFIZ2pJ3raP276SjkqTq
	 VojoyUQ3p+yBjJq1lg2Ll3CkrSRnDUxaFfHUIJ3HzQclQLTQegD/NlKr62fGXhwJnvgms
	 YDBxXVtEpvTXaNh6t1LakhQGuTZPRJt/jOnt2JGbblVU93U13QdXf0gJvwp1UmrfotGPg
	 TYnUVPqYZNjFZkhGktfpx7NGwXkpIuHtuOEkMNsHSH0wVVVLF1PNS051OjZS09EUkTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=USub02OG;
	arc=none smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 827EC606A326
	for <iommu@lists.linux.dev>; Mon,  7 Dec 2026 13:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 827EC606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=USub02OG
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-921cf98f9e4so18801176d6.3
        for <iommu@lists.linux.dev>; Mon, 07 Dec 2026 05:37:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796650645; x=1797255445; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fopdSLjUahFpA9/2RzQXfBMLWAz5Gz7bmrXSp6lvjEk=;
        b=USub02OGE71LYsZb7Lq+p1voFytEdyG28+U0JtflhQI8F8UCu3WO8rPwoMybkvUAs9
         zNtc8PCQZemx3JcwX4gDPBP4UADLnlW9/CX2+0/yXQJ18SnFq5c9Cgy8jmzE6L+6uRep
         ia7lOLi2YmSkOyUchugY3PluG5b/vVouxxxpqFf/0GIuAkEBwzBkfiKJ/T42AEAbnq21
         AcGCSsrC8gMugDctenRE76IctDin1LtEYUKOvMZDWD2bk/Y06OetUohIQr000+Md+4FV
         8tsxt8PHNh400Y9+2i5brA3G34B1q5FV9U9zAx1leivSpjLdplk7xEb5cgI+who0u71N
         RTQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650645; x=1797255445;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fopdSLjUahFpA9/2RzQXfBMLWAz5Gz7bmrXSp6lvjEk=;
        b=iWCUYHASmNpK3lkhrP0M75/qlhBH8IqC4OpEPDhn3PU+k13FDE152ZPJ+skCdUv49J
         DgTW3sh3kv4Oqbhd9GxJAtEU3IqWtE9Jot1vmsGHoiG40mzeQezHgpUaodqHzealSLSM
         qptHO0WkahJ0tuUe+yKBqos7kKNJqrQlXQvNDX7ZNcyoG2dZ1uhfMBTbLwCnmimJ0AUq
         TwOS7iBzOcqg3PgLKaM9SNVoeMOEJItm+gPM84kcHNJ9s0k0jBdz2CspWIzXBJF4l53d
         TL78TuQBC6qrT8dVdlgW8lP25GdPQ79BpG9S5SVXoIl73fR5Z6AyIqLtHaEBVy8Ca/xF
         I+fw==
X-Forwarded-Encrypted: i=1; AL+hErHwJHbdwIeYafutCTxe76Fv05Ll1NAFfuv136Ftu4oUSsppGnTyVkRrYHJAJIfRicWd6h2qWQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEKsDlbqb8ubrnNhpliObRX/s11sBlCGb48FDsVFJ82uWs45qAf
	7KxIBDCrXWEUH9VirIwtKgRJ6Iibrrf4EB0f1oW6npIe+QgY9jEd9zX9+u9QsnZ8S24=
X-Gm-Gg: AZFdTZeuy8pTDMRPiKhAbCWYOg2j3TSd4lyUbN6G2PAnjfgnkUZd1Je08gVjtNzIra9
	5Vv+HAr3AcjWZpxsgssmiR4YTap869XqkI33yZVDst8yeSnF7cEHSvSjaliqUyJoI5luxGeIrAz
	pF1bWn7xCLXyl3kPcnv5LsNazOO/M0pDxpuUwqIm/yLF8NsdUuWJ02jrOB9tJR7l2h6NPqPYuqt
	ggsMhUAKymitwbLIJiPWF2IqrWuzcxMvmtxdMTOqLt9aAorol9jdwTETKhyNMY3oShFMpYnpl+O
	R0PcMFGEZz+euyDgdtc3Cy3l09f0Zi/S+jiIPsjbFosxPdTN577oVVR6RQ6MUs7eXT3bb1eRVBD
	I67D62Zs4UQNvLyfyYTrh5155CddLs2XfO4tb2vMI693I9k70ohh/PTZJSGY3/X1VoWV7mZrDsZ
	L4TAmgP4CVjbW0iZKBjmEX0JE2HxeEz1dyvLLqGEFzBTNgg/U2BXt5YXI0kHa3IZVf585s5mGqW
	elEjNkLHp/7Fru4AaiCzA99L1FpqS4+jxXXZqHVHIkKbPoLdWL9Do2sYR/S+wxsMwQycq498Qeg
	BHe+1we9gNy//hrn4LQeZAALV0/jd4+V//tyA7pqPVlndqHNHjn/1ds7LJRJGT/ig+Gs9KB/IWf
	U3PRFT1z+yoLPkf+JX5rJ2kzn91K1Ga0=
X-Received: by 2002:a05:6214:dae:b0:91f:3230:2a4 with SMTP id 6a1803df08f44-921e2686ab6mr157828926d6.53.1796650645444;
        Mon, 07 Dec 2026 05:37:25 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e04e24efsm90464566d6.6.2026.12.07.05.37.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:37:24 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xaYuC-0000000HZtm-0vp5;
	Mon, 07 Dec 2026 09:37:24 -0400
Date: Mon, 7 Dec 2026 09:37:24 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: Leon Romanovsky <leon@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
	Vasant Hegde <vasant.hegde@amd.com>, Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	David Woodhouse <dwmw2@infradead.org>,
	Lu Baolu <baolu.lu@linux.intel.com>,
	Johan Hovold <johan@kernel.org>, Eric Dumazet <edumazet@kernel.org>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Nipun Gupta <nipun.gupta@amd.com>,
	Nikhil Agarwal <nikhil.agarwal@amd.com>,
	Pieter Jansen van Vuuren <pieter.jansen-van-vuuren@amd.com>,
	linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
	linux-input@vger.kernel.org, netdev@vger.kernel.org,
	linux-wireless@vger.kernel.org, linux-usb@vger.kernel.org,
	linux-bluetooth@vger.kernel.org, linux-acpi@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-pci@vger.kernel.org,
	iommu@lists.linux.dev
Subject: Re: [PATCH 10/17] driver core: Expose device trust authorization
 through sysfs
Message-ID: <20261207133724.GM1074888@ziepe.ca>
References: <20261105-device-trust-core-v1-0-1e536825b4eb@nvidia.com>
 <20261105-device-trust-core-v1-10-1e536825b4eb@nvidia.com>
 <yq5a33s9pogf.fsf@kernel.org>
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
In-Reply-To: <yq5a33s9pogf.fsf@kernel.org>

On Mon, Dec 07, 2026 at 12:27:52PM +0530, Aneesh Kumar K.V wrote:
> Leon Romanovsky <leon@kernel.org> writes:
> 
> > From: Leon Romanovsky <leonro@nvidia.com>
> 
>  [ ... 249 lines skipped ... ] 
> 
> > +static ssize_t trust_policy_store(struct device *dev,
> > +				  const struct device_attribute *attr,
> > +				  const char *buf, size_t count)
> > +{
> > +	int policy, ret;
> > +
> > +	policy = sysfs_match_string(device_trust_policy_names, buf);
> > +	if (policy < 0)
> > +		return policy;
> > +
> > +	ret = device_trust_set_policy(dev, policy);
> > +
> > +	return ret ? ret : count;
> > +}
> > +static DEVICE_ATTR_RW(trust_policy);
> > +
> 
> Should we have a bus-level callback here? For example, for a PCI device
> in a confidential-computing guest, the callback could reject a
> transition to the fully trusted state unless the device has been
> accepted through TDISP and is in the TDISP_RUN state.

Why?

It is a weird choice, but there is no technical reason to prevent a
user from selecting that configuration.

Realistically there won't often be a difference between adversarial
and full in a CC VM unless there is special driver support. There is
rarely a vIOMMU in a CC VM, and we already have forced swiotlb
protections.

Jason
