Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635927;
	b=MKmGgDG3PlO4Rsuu6Yi9CQFM30ajC9tMGavYwnw5BJ8mIK4ysxrHai1T7jpWIqbaCRa1
	 rTCB45f8QggtKgzFkuAsdPROVyjiupI7p5B2FYbQmayLiWYmM2B5DVbTfghU+NZGAKA8Y
	 fJBfeu8RTgPHCI3p1L1+LfshKt3L40QuxCOXOBwF9ImhXd0tcd75SrZDR7UMwDooOk66P
	 owVMF6HU6AWOrO7QiSOZMvfcK8QleoKHbvmemWOiHrbeEPcHnAvH88jR4TRTLe3S3CRlU
	 5F0bfqtivgSZZxQBD6n4nMgf7hl7OP2mBxjmZ41i7jBef/JVCK28Ilf/FVu4qMlHhSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635927;
	h=Received:DKIM-Signature:X-Mailer:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type;
	bh=6gKGtZWXuP+eiZVR+VCejUKY9zb2N7pZUw1BfnkIHio=;
	b=XhuUgQBZEiP2bNRy63Rj8/qDW2vCp0MmBxAwfrbE42xsEs7JTLxS3peUtgNdBawoduC6
	 ePVsQw2X9IHuhrFBpt1llSPVzDpjr1zfcZlFVJS8+ZZPHJ4EeVOUOORB+XiYQ2cbPPsEH
	 eMo13Maspo2IpWZxaF4cKjQEX+PN2NQvUC23v2Jdj5ggZrFf7uN1qx4Xp1CZDEE4nRYC+
	 8D7Jv/8GHTnvx+dms1O/S5aG4Tk7ZjBFLqLZTE+cWG00FAfneBdAbpr96EmXaV2uFY1nq
	 GeZr47yRRDItVYxIWOjU4/RikS2KYU1BrbKgwDbtaNqHlr6BQsxBzi9bPXW357q8yKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fJdStcyh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52144606A338;
	Mon,  7 Dec 2026 09:32:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fJdStcyh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35DD31F00A18;
	Mon,  7 Dec 2026 09:31:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796635926;
	bh=6gKGtZWXuP+eiZVR+VCejUKY9zb2N7pZUw1BfnkIHio=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=fJdStcyh27e7q1A2ePItNKDMZ5uqIJi6YDhcapvcdbiCIDD8iOr4NebhXRRBm505e
	 j0k4+Vw03oC33x/oGQBVAQoBcA4xsWXe+dPbTbXtg1SWkXAK8ymY0pNzdYNfLwSodS
	 cEIkWSeoMjugIM2WD5vM324G5fndRnIdjKCYBm0cV0wSuPxCpGYzaEb5TijqwO9Vnq
	 q+xLD0Z3fs7QUCNmzbY6T7PdS5qMUY1DTw/tn16GN0aROVGxAshbq+qLu0ia5uKDln
	 SIWAX++YdnK+Ny8gl1zvywFqIHU40T+wE2uKqZII2r9cOoraASNpTNJDG9RrS1GkY4
	 nV7EIgUNxN8fg==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Leon Romanovsky <leon@kernel.org>, Jason Gunthorpe <jgg@ziepe.ca>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
	Vasant Hegde <vasant.hegde@amd.com>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	David Woodhouse <dwmw2@infradead.org>,
	Lu Baolu <baolu.lu@linux.intel.com>,
	Johan Hovold <johan@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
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
Subject: Re: [PATCH 17/17] PCI: Replace untrusted state with device trust
In-Reply-To: <20261116144103.GU11319@unreal>
References: <20261105-device-trust-core-v1-0-1e536825b4eb@nvidia.com>
 <20261105-device-trust-core-v1-17-1e536825b4eb@nvidia.com>
 <yq5amrr8yldi.fsf@kernel.org> <20261116132046.GI2532299@ziepe.ca>
 <20261116144103.GU11319@unreal>
Date: Mon, 07 Dec 2026 15:01:52 +0530
Message-ID: <yq5a33s9cu7r.fsf@kernel.org>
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

Leon Romanovsky <leon@kernel.org> writes:

> On Mon, Nov 16, 2026 at 09:20:46AM -0400, Jason Gunthorpe wrote:
>> On Mon, Nov 16, 2026 at 06:38:25PM +0530, Aneesh Kumar K.V wrote:
>> > > +static inline bool
>> > > +pci_dev_default_is_restricted(const struct pci_dev *pdev)
>> > > +{
>> > > +	enum device_trust_policy policy = READ_ONCE(pdev->dev.trust_policy);
>> > > +
>> > > +	return policy == DEVICE_TRUST_POLICY_DISABLED ||
>> > > +	       policy == DEVICE_TRUST_POLICY_ADVERSARY;
>> > > +}
>> > > +
>> > 
>> > Could you clarify how this series will work alongside device acceptance
>> > and private-memory access?
>> > 
>> > In particular, what should callers of device_cc_accepted() use under
>> > this model?
>> 
>> Who is calling device_cc_accepted? I thought we were keeping that
>> internal to the DMA PI?
>> 
>> > My understanding is that trust describes the operating
>> > policy, not TDISP acceptance or DMA access to private memory.
>> 
>> Right.
>> 
>> > Therefore,
>> > neither FULL nor ADVERSARY alone indicates whether a device can access
>> > private memory?
>> 
>> Right.
>> 
>> Once you turn on TDISP you effectively activate DMA, just like turning
>> on the IOMMU.
>> 
>> Userspace then gets to choose how the rest of the system behavess. You
>> can still run a strict viommu with an adversarial driver even if you
>> enabled TDISP and can DMA to all memory.
>> 
>> I don't know if many people would choose that combination, but it is
>> there.
>> 
>> > You also mention that once a trust level other than DISABLED is set, it
>> > cannot be changed during the device's lifetime. If a device initially
>> > operates in ADVERSARY mode and later attestation justifies FULL
>> > operation, is that transition intentionally unsupported for the existing
>> > device object? As documented, unbind/rebind and reset preserve the
>> > committed level.
>> 
>> I think it should only be for the duration of a bound driver?
>
> For now, I decided to disallow state changes because the IOMMU may outlive the
> bound device. Unbinding does not fully reset the device, so we must quiesce it
> to ensure complete security.
>

Can we allow this when the guest has no IOMMU and uses dma-direct instead?

-aneesh
