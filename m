Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796393142;
	b=PHnrMMTszA7PV/kiMaHvK9oHpLRWEGxvc0Bn3Vv+u3i/baiJxPnTDV8oYKn3wnAa6s0E
	 l+i9h0vVpDGd9Px8qUTsnb8N5LJacBbxzwiz0mExbLtF5nldtm0dXiI4eZpjMH/NrXVaG
	 HA0o9ZN0ytjP2LbI3iYzKpr/ogfnc3am10g/01QqF4MFFiUV4ih9GpksPM4imZuYuW9lI
	 dEkK7hOONiXuYBerJBiiNSmc48S/cyb+SO5l/teGewRCSDqYoeAnDVrPNv8zlmDuWHOrn
	 WCJJvWhRZFios9gBiLyAqH2AdcrAiN3YjjvFpKlm+2npH/4fK1u3xs8aQ4C+VraaV4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393142;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:User-Agent:MIME-Version:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=4H1qlpVUnaqOKhF4b9i4pugD6KxJVaAJtZPF0/t3QIw=;
	b=tyBKy4RT4T+25FB2LxMPyMgTHLubLGozazGp5cNJVAG7SL0wgVHcePArpCes0GSZOQvp
	 ewyscWH92w6VKf0RNXZKVmIGvqDMWQUDZVUW5wsvAPjrFX0gvygTA7EEBjBxO+UtVJixL
	 WCaDQqv8nYTyyqMcjgqs3KaM8fZaTw7JDedMHckOguwxyTk5Iwl8AyNFlT+NQO6bhLej6
	 AOmIWKAEtO8rb7d0zaCiiGCl2VyqrDlrE+pFGhnCB6avfhL8cSc8RoIo6bHs7naQvfKCq
	 FXUxbYdF7lyG05IxbSm652q9xoBJKJfxR6hPv6phLlVGPUf4BpzUPIEgbEcxnWQ4ctA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZjQUKa0H;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70EE4606A322
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 14:05:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70EE4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZjQUKa0H
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796393140;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4H1qlpVUnaqOKhF4b9i4pugD6KxJVaAJtZPF0/t3QIw=;
	b=ZjQUKa0HSUvdB7kXGfx151oKtO9+o32zee0kbTmrwLooS0EBdk7SFF1Er2oZ/RJJHMy368
	/IwoeGih5ephtQknh3POoZ+zgfzWLMMwiLZdcuV1F1HfB+T7JyheHEAVENY3RHbWkbdaA8
	aod1UnXye/yqc+2GrvqKWy8/epbP1Aw=
X-MC-Rep: binary re single
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com
 [209.85.214.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-81-NGmlcmvXOmG7wE0FG6R9qQ-1; Fri, 4 Dec 2026 14:05:38 +0000
X-MC-Unique: NGmlcmvXOmG7wE0FG6R9qQ-1
X-Mimecast-MFC-AGG-ID: NGmlcmvXOmG7wE0FG6R9qQ_1796393137
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f19a986336so6533995ad.2
        for <iommu@lists.linux.dev>; Fri, 04 Dec 2026 06:05:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796393137; x=1796997937;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/dZzOZZHXjgpm/NxX/vth0jWmDCwcNIlvOcen25n0h4=;
        b=EtUjHfxN133vMStmrqZVPWKIsXt/jaUjQFHXLlUDx0Br3C7lmOrCEI6WdivBeAo4Ts
         9SjPz8sfNEWPMoKFmu5effnItdVYUDYt+dj/DjhgC11nzKbjJda2ShTMGCNWGCnXclOb
         kmtmh7UbbsUQdEsEmJMPtpN48S9WW5EEvLmgpqlo6yPnvaY7lYh0gOI4WaplS3chkvfv
         VnyTd086O6/hTnRCHRYJdOs6dGpObnnQC48WWptFdOlXNJXqxEW/koVsglixS4pINwH5
         +WDiSfBshmsac5mkNgdWctoKBOolObaFFPIhV+SIfhOG/4i9/6oaiy5T7ECdL0akyEOA
         SHyQ==
X-Forwarded-Encrypted: i=1; AL+hErHY6c9qQipkSXXPN5QFwQwgbvLZAUPnC64gMgKB4t0zqutef2ahnMRFA3CRe4WUW4xl/c7JFw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEwVcyy1HkKqPWQW+XZspPvs7lQa+/SAV0X3rNsPhV33Cdl6jLx
	GYrxuiYUuytmpim8H4LDWXY+k8VL72LNm2IBsWO6K92uHhI2qnZ1TO/pdo3akNpKtnZFQ067/Ga
	O7Y8MygfbHjdDg8rumFbsmXfM6p4UNkuKH0byaAAlMD9cUAVaYeY9Z8NF
X-Gm-Gg: AZFdTZcCBF4+vvOXIIJ+74oIL63qRQCgleP8ZvcC+L/oEui8s4Hkib/8UQ42JosgMmk
	kP3dmxu/9ZeCewL7zMlQ2Bhg4OUGA2ODzB3qfnX9ogTH/pEtVD10hdnLYFn7RitKlgIZ2wRRvWe
	BahGZ+XCG14GQ5/IzwasW42UVZbSRLf2RxC9Nms5OLnFVD2LlqKEx18h8aza8qX5+WtwxP0sqAn
	jle4rav9hvsYGfZ6jQZrozAAPNj2dyzpbxZDacdmuLZRgFyfIEu/iZAmHtq350tfCVn4ImeonfN
	WI2h4fXKNtAVfg1gFNiHgipujpJTcwMJ7cvYJRAdcnrAUh5+ytvcfMa5OHFXpa0TmQI4OTT2BHq
	U23bmO7VO8Bbsn0Asl7g03I9PR8km0CytzSz4NIu6TBNbAhQoNmJE/3VYDW4805OC5BrP+QvScU
	/otnzspZ5ZmN5vPgbVbsueeN83jVHQGaW0zjfXrssby5W20XNi0LZeJxht9omMoFt/uvCy1Uk=
X-Received: by 2002:a17:902:c409:b0:2f1:70a4:7ce with SMTP id d9443c01a7336-2f1ba1f17a9mr20134455ad.48.1796393137269;
        Fri, 04 Dec 2026 06:05:37 -0800 (PST)
X-Received: by 2002:a17:902:c409:b0:2f1:70a4:7ce with SMTP id d9443c01a7336-2f1ba1f17a9mr20133985ad.48.1796393136701;
        Fri, 04 Dec 2026 06:05:36 -0800 (PST)
Received: from loberman-thinkpadp16gen3.rmtusma.csb ([2600:6c65:2440:d8c:aa2b:ddff:fe88:da74])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791d292sm12396255ad.38.2026.12.04.06.05.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:05:35 -0800 (PST)
Message-ID: <988593f8f1fd0936d145895ed06b2de34f63225c.camel@redhat.com>
Subject: Re: [REGRESSION] DMAR fault by Intel H97 SATA controller since
 "block: Increase BLK_DEF_MAX_SECTORS_CAP" (6.17-rc1)
From: Laurence Oberman <loberman@redhat.com>
To: Bart Van Assche <bvanassche@acm.org>, 70sp <70sp@protonmail.com>
Cc: Lu Baolu <baolu.lu@linux.intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Joerg Roedel <joro@8bytes.org>, Thorsten Leemhuis
 <regressions@leemhuis.info>, Tobias Laas	 <tobias.laas@posteo.de>, Damien
 Le Moal <dlemoal@kernel.org>, Jens Axboe	 <axboe@kernel.dk>,
 regressions@lists.linux.dev, linux-block@vger.kernel.org, 
	linux-ide@vger.kernel.org, iommu@lists.linux.dev,
 linux-kernel@vger.kernel.org,  David Woodhouse <dwmw2@infradead.org>, Will
 Deacon <will@kernel.org>, Niklas Cassel <cassel@kernel.org>
Date: Fri, 04 Dec 2026 09:05:28 -0500
In-Reply-To: <0318408a-20b8-4237-85b2-e522883f5436@acm.org>
References: <5ad27a97aafbc08a8702d5b90d09cd59@posteo.de>
	 <awSs5Cw3hFkf4O4T@ryzen>
	 <ec36d13e-e4c2-4bfb-8b50-69d4a1628839@leemhuis.info>
	 <87b1bbd8-8113-4890-8623-738b19a9cc7b@leemhuis.info>
	 <a0ff3156-add0-4f7d-8373-09f95bd7036b@acm.org>
	 <2adaf0ef9e1a2fa18590f7d8dbf203c0f7de2be7.camel@redhat.com>
	 <uJluFNYGCCrdvnYT3MatN_4Om8UczTJX_dzxumJxyCAC7F-Ubrekb7LPwlRxhCW0J91UBf-TqeRoJQfgYIYBRvMsPmE-Qs1eAg5zbDP0s58=@protonmail.com>
	 <0edb9525-5068-42e6-b6c3-a1dcebcbcea7@acm.org>
	 <f323c3d62265dfe90fa71514028af4d35f6e2420.camel@redhat.com>
	 <e_efhbm0Vxq0FxO3-QqPkyhGrjzTvBDYmUOsGgmebVSyd0qsXXxYFXwC9sSjRAP06gcpsttHunBLtc0Mmt0cIjEI_0sDXL61lnxHhmuaxWs=@protonmail.com>
	 <l7ImnFzOgVkMzGhZoxCBcI1dAbMnO2NlsstuK-4sh3CyOpWhWAC1RqFIr4CW82iTy3FZe2r1k4EFFtecv5PClmy_mvh10vI9W_W5Z5p-jlo=@protonmail.com>
	 <0318408a-20b8-4237-85b2-e522883f5436@acm.org>
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44)
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 7LYkoUQ3TYxR02YpG6XrnTvib9-4EZ5tI6wte3TO2Kg_1796393137
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, 2026-11-27 at 07:56 -0800, Bart Van Assche wrote:
> On 11/27/26 5:57 AM, 70sp wrote:
> > I have taken a look at the patches and the entire problem much more
> > in depth, and there probably isn't a significantly better variant
> > to
> > do this.
> >=20
> > In the state before the regression, the kernel was assigning
> > smaller
> > page sizes for some cases, so it wasn't ideal as I thought. I also
> > haven't found a better place for the quirk to belong as there are
> > already exemptions for specific platforms in the code (I thought
> > there weren't). This one is probably fine.
> >=20
> > I am sorry to Bart and Laurence who had to handle this. I thought
> > my
> > patch was bad, so I thought the same about Barts, but it looks like
> > it's the correct way to approach it.
> >=20
> > I was told to repost my patch formally by Lu Baolu ( https://
> > lore.kernel.org/regressions/d931a389-c143-4a6a-931c-
> > bc7025bcefb9@linux.intel.com/ ), probably because it fixes at least
> > my case.
> >=20
> > I think we should wait for confirmation from Tobias and if it's
> > positive, we can send out the final patch closing both cases.
> My LLM came up with the (entirely untested) patch below after I asked
> it to generalize an earlier patch:
>=20
> Subject: [PATCH] iommu/vt-d: Disable superpages when legacy IGD
> engine=20
> lacks them
>=20
> Disable Intel VT-d superpages on bare-metal systems when the Intel
> integrated graphics device (0000:00:02.0) is behind a dedicated
> legacy
> (non-scalable-mode) VT-d engine that reports CAP.SLLPS =3D=3D 0 while an
> active remapping unit advertises superpage support.
>=20
> Per Intel Core processor datasheets (e.g. document 328897, section
> 3.1.2
> for 4th Generation Core / Haswell), the integrated graphics VT-d
> engine
> does not support super-pages and BIOS must disable super-pages in the
> default VT-d engine while integrated graphics is enabled. Several
> BIOSes
> leave CAP.SLLPS set on the default engine (dmar1). Whenever Linux
> installs
> a 2 MiB or 1 GiB leaf entry (PS=3D1) on dmar1, hardware aborts DMA with
> fault reason 0x0c ("non-zero reserved fields in PTE"), breaking VFIO
> passthrough, discrete GPUs, audio, and AHCI storage (exposed by
> default
> once BLK_DEF_MAX_SECTORS_CAP increased to 4 MiB in v6.17).
>=20
> Prior to commit c376a3456d8b ("iommu/vt-d: Remove
> domain_update_iommu_cap()"), domain_update_iommu_superpage()
> intersected
> superpage support across all active IOMMUs, so the IGD unit (SLLPS=3D0)
> masked off superpages on dmar1. After that commit, dmar1 domains
> started
> honoring dmar1's advertised CAP.SLLPS.
>=20
> Check the hardware capability directly instead of matching hardcoded
> CPU
> model IDs. During intel_iommu_init(), look up the Intel integrated
> graphics device at 0000:00:02.0, find its matched non-INCLUDE_ALL
> DRHD
> unit, and clear intel_iommu_superpage before allocating any paging
> domains if that unit is a legacy engine (ECAP.SMTS =3D=3D 0) without
> superpage support (CAP.SLLPS =3D=3D 0) while an active IOMMU advertises
> CAP.SLLPS. Skip virtualized guests, untrusted PCI devices, systems
> without integrated graphics, and newer generations whose IGD VT-d
> engine
> supports superpages or scalable mode.
>=20
> Fixes: c376a3456d8b ("iommu/vt-d: Remove domain_update_iommu_cap()")
> Reported-by: Tobias Laas <tobias.laas@posteo.de>
> Closes:=20
> https://lore.kernel.org/linux-block/5ad27a97aafbc08a8702d5b90d09cd59@post=
eo.de/
> Reported-by: =C5=A0imon Posp=C3=ADchal <70sp@protonmail.com>
> Closes:=20
> https://lore.kernel.org/r/HYhMd0Klo0XE_yiVY7XmsgyKKFDwKHfKRy22KrycLcYd0V_=
ykA4xdbBMJXkA07YX3os6qK-NhMIVi6ITo-CkNIIF0e-GcI0UwwZmdDhAJ0I=3D@protonmail.=
com
> Cc: stable@vger.kernel.org
> ---
> =C2=A0 drivers/iommu/intel/iommu.c | 48
> +++++++++++++++++++++++++++++++++++++
> =C2=A0 1 file changed, 48 insertions(+)
>=20
> diff --git a/drivers/iommu/intel/iommu.c
> b/drivers/iommu/intel/iommu.c
> index 5a2e705a2f2e..d2c03bec22e9 100644
> --- a/drivers/iommu/intel/iommu.c
> +++ b/drivers/iommu/intel/iommu.c
> @@ -43,6 +43,7 @@
>=20
> =C2=A0 #define DEFAULT_DOMAIN_ADDRESS_WIDTH 57
>=20
> +static void __init check_igfx_superpage(void);
> =C2=A0 static void __init check_tylersburg_isoch(void);
> =C2=A0 static int intel_iommu_set_dirty_tracking(struct iommu_domain
> *domain,
> =C2=A0=C2=A0=09=09=09=09=09=C2=A0 bool enable);
> @@ -2762,6 +2763,7 @@ int __init intel_iommu_init(void)
> =C2=A0=C2=A0=09=09pr_info("No SATC found\n");
>=20
> =C2=A0=C2=A0=09init_no_remapping_devices();
> +=09check_igfx_superpage();
>=20
> =C2=A0=C2=A0=09ret =3D init_dmars();
> =C2=A0=C2=A0=09if (ret) {
> @@ -4266,6 +4268,52 @@ static void __init
> check_tylersburg_isoch(void)
> =C2=A0=C2=A0=09=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 vtisochctrl);
> =C2=A0 }
>=20
> +/*
> + * Per Intel Core processor datasheets (e.g. document 328897,
> section=20
> 3.1.2),
> + * when the integrated graphics VT-d engine does not support super-
> pages
> + * (CAP.SLLPS =3D=3D 0), BIOS must disable super-pages in the default
> VT-d=20
> engine
> + * while integrated graphics is enabled. Some BIOSes leave CAP.SLLPS
> set on
> + * the default engine, causing fault reason 0x0c (non-zero reserved=20
> fields in
> + * PTE) when a 2 MiB or 1 GiB superpage mapping is used.
> + */
> +static void __init check_igfx_superpage(void)
> +{
> +=09struct dmar_drhd_unit *drhd, *igfx_drhd;
> +=09struct intel_iommu *iommu;
> +=09struct pci_dev *pdev;
> +
> +=09if (!intel_iommu_superpage ||
> +=09=C2=A0=C2=A0=C2=A0 cpu_feature_enabled(X86_FEATURE_HYPERVISOR))
> +=09=09return;
> +
> +=09pdev =3D pci_get_domain_bus_and_slot(0, 0, PCI_DEVFN(2, 0));
> +=09if (!pdev)
> +=09=09return;
> +
> +=09if (pdev->vendor !=3D PCI_VENDOR_ID_INTEL ||
> !IS_GFX_DEVICE(pdev) ||
> +=09=C2=A0=C2=A0=C2=A0 risky_device(pdev)) {
> +=09=09pci_dev_put(pdev);
> +=09=09return;
> +=09}
> +
> +=09igfx_drhd =3D dmar_find_matched_drhd_unit(pdev);
> +=09pci_dev_put(pdev);
> +=09if (!igfx_drhd || !igfx_drhd->iommu || igfx_drhd-
> >include_all)
> +=09=09return;
> +
> +=09if (ecap_smts(igfx_drhd->iommu->ecap) ||
> +=09=C2=A0=C2=A0=C2=A0 cap_super_page_val(igfx_drhd->iommu->cap))
> +=09=09return;
> +
> +=09for_each_active_iommu(iommu, drhd) {
> +=09=09if (cap_super_page_val(iommu->cap)) {
> +=09=09=09intel_iommu_superpage =3D 0;
> +=09=09=09pr_info("Disabling superpages because
> integrated graphics VT-d=20
> engine lacks superpage support\n");
> +=09=09=09break;
> +=09=09}
> +=09}
> +}
> +
> =C2=A0 /*
> =C2=A0=C2=A0 * Here we deal with a device TLB defect where device may=20
> inadvertently issue ATS
> =C2=A0=C2=A0 * invalidation completion before posted writes initiated wit=
h=20
> translated address
>=20
>=20
>=20
Hi Bart,

Tested-by: Laurence Oberman <loberman@redhat.com>

Tested your generalized version (check_igfx_superpage) on v7.4-rc5 on
a non-affected platform, to check it does not misfire: Coffee Lake
i7-8700, Cannon Lake PCH AHCI, intel_iommu=3Don.

  dmar0 (igfx): cap 1c0000c40660462 ecap 19e2ff0505e  (SLLPS =3D 2M|1G)
  dmar1:        cap d2008c40660462  ecap f050da       (SLLPS =3D 2M|1G)

As expected, the quirk does not trigger (the igfx DRHD reports
superpage support, so it returns early). Superpages remain in use:
domain_translation_struct shows 2 MiB leaf PDEs (e.g.
0x0000000136a00082) during 2M O_DIRECT reads from hugepage-backed
buffers against a SATA SSD, with no DMAR or ATA errors.

I don't have affected hardware, so Tobias's results (iGPU enabled and
disabled) are what confirm the fix itself.

Regards,
Laurence
