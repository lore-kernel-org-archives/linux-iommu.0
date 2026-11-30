Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041897;
	b=YI4WC0jW4xRvOj3Hw1J8UpJVYfe5EdCrBDycbFYkRTJCZPw/itATuGUvG34qSHCsgOIE
	 m9VFiMn0/xEyFQ8cyYCo3niTeiWhyuho2/8jHE2rGZZ8yI+ppfDPqY16w6kVKzf2VhiSG
	 EFEwDrLuiIBZjuXR9wfm7Bx7lBT4siuGvSvUEYGzw1Tsap1So5AQxbmYfF6SiFvRiKnp3
	 5+vydZaBnnjH16vMkT8EtRIpwnMn0ho2oomGWamlj1YrGcBLgsxQM1dwvaS3DaNmNuHTh
	 MCMwu6b+XH7iFV8VaYoKlTDeTRKV5KDF8s+fkdX+aGH5cIvwMdreztVngdG14ihysrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041897;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qodQuDQ+tMeHxQRTrjErif+aGGcVopO9JAlF8cviP8U=;
	b=mEpY57M/fVYhm7C+1NxV01tEs1X3boCVe00wE3z6lZWESNMwUIlPvXF7cWz9VaakanFq
	 Cspsmuc1Je227Q5ELft2Oud7Mz6kdfwpdVppW59lGXUmfzUa6O6B2yvqTcHz+w/PM8Hl7
	 jgd57Ku0BYTPFNDSCnQQqz0BTpTRfzQyKLJ+EuwKzgr/M70FU2aTW5cNlmS1T4iQTYj5H
	 Ia02cd0IAR9fsL7JmG2vKpRZZp8gfDC7h3lwbB/rrYrgAJr7x32Tl9xeZlRkXRfPh8tD1
	 Hmob/t7jxVDa36YSEKZ7ap4xZ91m52zf1LG7PQeg6Pm7U8MZ3D2eN2gg/MhnMgEwCeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lSG58fM5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97AD0606A31C;
	Mon, 30 Nov 2026 12:31:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lSG58fM5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C9681F00896;
	Mon, 30 Nov 2026 12:31:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796041897;
	bh=qodQuDQ+tMeHxQRTrjErif+aGGcVopO9JAlF8cviP8U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lSG58fM5IDVwsTh1pwYfdgFq8Gu4f/oVnibn7oMs9TKuAVrGaNs3ixCd2F6RzKsdM
	 msTQ0w3fpPgLJNX5vBD5YFIhAeXanteHLDJtM5S5l2OmSGX7jwbEQ+xJ1FZyxVY7b6
	 BFUp/bKglPxYyqfB2QhjM/FoLLm8ZDpL7B2m+pzJ2BcaZKFGyETnSexjM+vxM5Vsjp
	 +rWCOG/BKhOw014gTidGogEFfkb1EUHg/xbgqsLBK4vCszCmCEwKndIJTAwfjVCwf7
	 5xA4GqdhRvK4he8/HkuuZ+rrTp4f/dY8fMt6nkhn3mf0mQYHSvff26X2a7KoX5u/SN
	 b3TG8Z5RDRyfw==
Date: Mon, 30 Nov 2026 14:31:33 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Zhenzhong Duan <zhenzhong.duan@intel.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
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
	iommu@lists.linux.dev, Jason Gunthorpe <jgg@ziepe.ca>
Subject: Re: [PATCH 16/17] driver core: Document trust admission and initrd
 authorization
Message-ID: <20261130123133.GB31440@unreal>
References: <20261105-device-trust-core-v1-0-1e536825b4eb@nvidia.com>
 <20261105-device-trust-core-v1-16-1e536825b4eb@nvidia.com>
 <awzfVpjr0UWk5PJD@gnr-sp-2s-612>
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
In-Reply-To: <awzfVpjr0UWk5PJD@gnr-sp-2s-612>

On Mon, Nov 30, 2026 at 10:28:38AM +0800, Zhenzhong Duan wrote:
> On Thu, Nov 05, 2026 at 01:42:29PM +0200, Leon Romanovsky wrote:
> > From: Leon Romanovsky <leonro@nvidia.com>
> > 
> > Policy agents and bus drivers need a shared definition of authorization,
> > commitment and active trust across boot and device lifetime.
> > 
> > Document the admission state machine and disabled-to-authorized initrd
> > sequence, including built-in probes and pending work. Explain DMA domain
> > preparation, binding restrictions, device replacement and current userspace
> > integration requirements. Distinguish attestation and containment from the
> > permission to bind a functional driver.
> > 
> > Signed-off-by: Leon Romanovsky <leonro@nvidia.com>
> > ---
> >  .../driver-api/driver-model/device-trust.rst       | 294 +++++++++++++++++++++
> >  Documentation/driver-api/driver-model/index.rst    |   1 +
> >  2 files changed, 295 insertions(+)

<...>

> > +``device_trust.driver=`` sets policy by driver name::
> > +
> > +  device_trust.driver=pci:e1000=disabled,pci:nvme=full
> > +
> > +Each entry is ``<bus>:<driver>=<policy>``. Use exact names from
> > +``/sys/bus/<bus>/drivers/<driver>``, not module names or aliases. The name
> > +restrictions and list handling are the same as for device entries. The
> > +two lists are independent. Driver rules cover built-in drivers, modules,
> > +and hotplug.
> > +
> > +The first bind attempt with a matching driver rule applies it before
> > +resolution and setup. It overrides bus and global defaults, including
> > +global disabled. It cannot override a per-device entry, any successful
> > +sysfs policy write, or an existing authorization or commitment. It applies
> > +only once per device object, even if resolution or setup fails.
> 
> In a corner case, if two drivers matching a device, first failed probe and
> next driver inherits a policy that was chosen for a different driver.
> E.g., device_trust.driver=pci:drvA=full,pci:drvB=adversary
> 
> drvB's policy is ignored, and drvB runs at FULL instead of the ADVERSARY level
> it was configured for.
> 
> Do we allow driver policy outlive beyong that driver's binding lifetime.

Yes, we need to do this until ATS and IOMMU support is changed. These
settings cannot be changed after the device has selected them. Once the
support is extended, we can relax the policy and reset it on failure or
unbind.

However, we can improve command-line parsing and reject the second driver
if the first has already been committed.

Thanks

> 
> Thanks
> Zhenzhong
> 
> > +
> > +After a disabled driver rule applies, rejected probes and driver changes
> > +leave the device in WAITING until userspace authorizes it. Before any rule
> > +applies, a driver with no matching rule may still bind. Use global or
> > +per-device disabled to block every driver.
> > +
> > +For example, an initrd can hold all devices except one needed at boot::
> > +
> > +  device_trust.default=disabled device_trust=pci:0000:00:01.0=full
> > +
> > +Include exceptions for every device and supplier needed to reach the
> > +initrd and perform attestation. These exceptions allow operation before
> > +fresh initrd attestation. Unlisted devices stay disabled even if their
> > +bus would normally choose adversary or full.
> > +
> > +Global and per-device rules apply before device registration. Buses that
> > +need policy earlier call ``device_trust_init()`` after setting the bus,
> > +name, and initial policy. PCI does this during discovery, before header
> > +fixups, ACS setup, and IOMMU configuration. PCI applies topology and
> > +removability defaults only to default policy. A child's explicit boot
> > +entry overrides inherited policy. Driver rules wait until a candidate
> > +driver is known and cannot change these earlier discovery choices.
> > +
> > +All boot rules remain available for newly discovered devices. Reapplying
> > +initialization to an already registered device does not reset its state.
> > +These options are not runtime controls or proof of hardware identity.
> > +Disabled blocks early binding and allows later authorization. Adversary
> > +and full permit early binding without fresh initrd attestation.
> > +
> > +DMA containment
> > +===============
> > +
> > +Disabled blocks driver binding, not DMA that hardware starts on its own.
> > +The bus and IOMMU must provide containment while a device waits for
> > +authorization.
> > +
> > +For PCI devices whose policy is disabled or adversary at discovery, the
> > +IOMMU core selects a strict translated default domain for the whole group.
> > +AMD domain selection and Intel bypass checks apply the same restriction.
> > +This prepares a disabled device for later adversary authorization without
> > +granting permission to bind. Later full authorization may keep these
> > +restrictions. PCI does not record the ATS capability of such a device, even
> > +after a later full authorization, and sets ACS Translation Blocking for it
> > +where the path supports it.
> > +
> > +Adversary does not require an IOMMU. Without an IOMMU group, or with IOMMU
> > +support compiled out, binding uses the platform's normal DMA configuration.
> > +Adversary policy alone does not provide DMA isolation.
> > +
> > +Binding does not check the IOMMU domain. Neither a driver rule nor a sysfs
> > +policy write reconfigures it, so a policy selected after discovery may
> > +bind with an identity or deferred-invalidation domain. Select the policy
> > +with ``device_trust=`` or ``device_trust.default=`` for it to apply at
> > +discovery. Outside PCI, discovery does not select a domain. Changing a
> > +group's domain type through sysfs is not checked against trust. A setup
> > +failure after commitment leaves the chosen mode fixed; it cannot fall back
> > +to full.
> > +
> > +Adversarial IOMMU mappings that are not aligned to IOMMU pages need an
> > +active SWIOTLB bounce-buffer pool. Low-memory x86 systems may need
> > +``swiotlb=force`` to keep this pool available. Without it, mappings can fail
> > +even after the driver binds.
> > +
> > +Drivers marked ``driver_managed_dma`` bypass the kernel DMA API's default
> > +domain handling and must provide their own DMA containment. Drivers that
> > +do not use DMA need no domain.
> > +
> > +Initrd attestation sequence
> > +===========================
> > +
> > +For a device that uses normal driver attachment, such as a PCI function:
> > +
> > +1. Boot with ``device_trust.default=disabled`` to hold all devices, or
> > +   ``device_trust=pci:0000:01:00.0=disabled`` to hold one. Add exceptions
> > +   needed to reach the initrd and provide DMA containment while waiting.
> > +   ``device_trust.driver=pci:e1000=disabled`` can instead hold a known
> > +   driver; global disabled also covers other drivers. Disabled attempts
> > +   remain in WAITING, including attempts by built-in drivers.
> > +2. In the initrd, control probing and attest the current device through a
> > +   transport that works without its functional driver. Keep policy disabled
> > +   during verification and preparation. Leave it disabled if verification
> > +   fails or is unavailable. Removal or replacement invalidates the result;
> > +   a reused bus address is not proof of identity. Repeat attestation if a
> > +   reset or preparation step invalidates the evidence.
> > +3. Once all checks and preparation are complete, write adversary or full
> > +   to ``trust_policy``. This locks the choice and allows binding.
> > +4. Request binding through ``drivers_probe`` or another attach path. The
> > +   kernel commits the operating level before setup. Retries keep the same
> > +   policy and level. An attachment deferred before the driver's probe
> > +   callback returns ``-EAGAIN``; retry later. A successful write does not
> > +   guarantee that a driver bound, so check the device's ``driver`` link.
> > +
> > +Queued or concurrent probes may start as soon as step 3 completes, before
> > +step 4. Evidence must still be valid when authorizing the device.
> > +Boot exceptions that permit adversary or full allow early operation
> > +without fresh initrd attestation.
> > +
> > +The kernel interface provides neither an attestation transport nor a verifier.
> > +
> > +Driver use and independent properties
> > +=====================================
> > +
> > +Drivers read active trust with ``device_get_trust_level()`` or
> > +``device_is_adversarial()``. They may cache it while bound, but must not
> > +change requested policy or treat trust as proof of other security
> > +properties. Use the adversary check for features such as peer-to-peer DMA,
> > +device memory, PASID/SVA, or paths that bypass the DMA API. General DMA
> > +containment belongs in bus and IOMMU code.
> > +
> > +Discovery code uses ``device_policy_is_adversarial()`` to check requested
> > +policy before binding or after unbind. This helper does not resolve
> > +default policy or report active trust.
> > +
> > +Code that needs the level fixed for the device's lifetime can use
> > +``device_get_committed_trust_level()``. It returns disabled before
> > +commitment and the fixed level afterwards, including after failed setup
> > +or unbind. It does not permit operation while unbound.
> > +
> > +Trust does not describe transport protection, TDISP T=1/RUN, link
> > +encryption, private MMIO, verified evidence, or access to private versus
> > +shared memory. T=1 can use either adversary or full. In particular,
> > +``force_dma_unencrypted()`` describes DMA addressability and must not be
> > +derived from trust.
> > +
> > +Policy writes cannot revoke authorization or switch an operating device
> > +between adversary and full. Stopping it requires a separate procedure to
> > +quiesce the driver, tear down DMA, and contain the device on its bus.
> > diff --git a/Documentation/driver-api/driver-model/index.rst b/Documentation/driver-api/driver-model/index.rst
> > index abeb4b36636b6..af547cd13b2c4 100644
> > --- a/Documentation/driver-api/driver-model/index.rst
> > +++ b/Documentation/driver-api/driver-model/index.rst
> > @@ -9,6 +9,7 @@ Driver Model
> >     bus
> >     design-patterns
> >     device
> > +   device-trust
> >     devres
> >     driver
> >     overview
> > 
> > -- 
> > 2.56.0
> > 
> 
