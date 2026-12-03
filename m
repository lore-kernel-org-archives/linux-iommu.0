Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796332490;
	b=p0esvi6jJQ7Yt31yxCY5wfKFb55RFIwuKW37AFbm+adM+npzsPITRWi0lFOQYxMi1XL3
	 z7BjRmDUeSc2BqdA0lzQdXXcFXeKzTuFdexDkAi51sS17m1tXRGs5Ex9I8KU0NKp+cvx6
	 83uGXi8FMkGVq0KVGZKJxjwawCQAFWQ79tVSVKqqTNqkVci1CztrzKjBq0ZoL7D5JsUn8
	 XdpxBi+up1cVr6LL6f93XhdN06KF8cx8dEcjk2qsDPmYNJP/PPZCrFrM5QVjvnycPrYu+
	 IAtxiv+LlNQvVTKgioL4v1y3SNNtY9K08On/eDtHbpx4Kz0YLmDifey/bQwB2r8k5Lg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796332490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pKtc+JxIr7ZyqFHqENXYHKMpinXU2qgme83+EohG3F0=;
	b=YVTG1N644Pr5Of+ug7k9q5JwKuORXcInVc31VFfD2ght6dHlti4kmrjxCAXOw/ze4hJ3
	 72P/gNjQj0oPuUAudlHX33sON0Urhm0ugaQzVAUA9uNbUMBOfH+KMz6tqDsWae0JHVmXW
	 5nx/0+2aw566rD5ye2gYtpKZGyozAGGejusYgwsCakwO8zIu8OHpygWF1/3lUYqORqWes
	 APYelv61QKcSeVbx5yi4+Qyez0EYoTdowNHONOGJPjyLv2VUYP70YXQCTrBAASQVidNgB
	 7gvU0QjNXgw9+im2ElNObpe2IMsg2Q2sirkelw7WmA5ZaNSS/wIe6es5cnz2fpOB7hw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=o0NJjNVJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EC24606A32C
	for <iommu@lists.linux.dev>; Thu,  3 Dec 2026 21:14:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EC24606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=o0NJjNVJ
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-55c7445cf85so11091cf.1
        for <iommu@lists.linux.dev>; Thu, 03 Dec 2026 13:14:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796332488; cv=none;
        d=google.com; s=arc-20260327;
        b=NOJ4SAVW2LbEGdCheYJ2jN+yxcmGnxks635UH/cETb+Hyg+2GJUk7pf1zULzq7Za0M
         9VfPswtFJ+4tam33arDyAKQw3bq4eFCwKga+urJtD2xzU1PgHcUkArs2Hg1YUOgCNRri
         cydSZdfFp8sfbYS+cAUEOuENN3skz4F0Dcn/13WyxVqRVduB1PIfxAP8e2BE/VCRYXm/
         Va88ke52WbsUCXzFYPMzz3W/ScyXz00owei4nutVV04gGk3JNo2fG0zaZuxgwHyfC0g7
         6kpHQo1zlD/2YQ+xzsf6ecR3i8knjWLDIwgaefI2fOljoBtsZY8v6XerwRldltDiUl/b
         9Nxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pKtc+JxIr7ZyqFHqENXYHKMpinXU2qgme83+EohG3F0=;
        fh=JW2VjJlJ5vq8xIae0FuCGASjIGAXMPYLVYxRpe180mE=;
        b=Y9fnP4ELaXJMoc4PH/TBUT0gSNX8XqW7q6al+02C+kKob2Tn5bno8xnMAlUq+APRsP
         taNSRVMXiBP8AEyJtXwcWOT66diQkgDIKVEjdDfwehau6hhP2AWfRQ3Bkb79bTdh1ke8
         SwcaCyYOpwuqT+Ld/Sst803gZ6WI43JGhJOFuxVegc6PeAmZL+EFvb+0ALm5mAgjx7FW
         0sDDbXFklxmstxBkwxDkQjCqh26RVGVtDYi6MG6l4BefrBRCwJ4lLCs2sI43i1F6eska
         nULsIvsph8+3flMGucZMwD5TvKZMeZDCx9jlCuXxauWdbhg3n/nxGoEKnl7B3R2z2/z1
         NpmQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796332488; x=1796937288; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pKtc+JxIr7ZyqFHqENXYHKMpinXU2qgme83+EohG3F0=;
        b=o0NJjNVJGbfi+kx+w+rlJZ3Y4mYwvYUAM/PJ46WdVGQQtwACRG5yhyq+Oh5VdumnPN
         Z4i2YtEzzOLiM1aa1yWO8Ffp89AGQlsKqF0WdW+/oexJDhcaPaAKb2XKe1529323rakU
         dV7N6Ia0ZCNJkyzKgMl0VwSaFoPtBKhZhmHBwGfTs1zmf0VvMGPXDKDVDug33OjQghu8
         BCq8sO5F+Kcxl3O7+jGbkyseoZRoESUQD1a8yLsDZyrO4xMTONbSPKfbJMrOCNvkYYbR
         pFokm9MgcAgaK8AzC3vmYv2WyqnWRFTlU/Os/pYZ3qwUhNpE+68d7aY8w9AGdCII1aqh
         JoUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796332488; x=1796937288;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pKtc+JxIr7ZyqFHqENXYHKMpinXU2qgme83+EohG3F0=;
        b=eylsecJxmA+9RttVmdXaAFmbGdezaTykJIyQXFbVW4tJM6nJZGE0KcacSbkPwDlZ5d
         nGBNn7FEX4/mpb+l70hAo63PLeqyb3D2m3plQkfemSDPCwjMqjcg2m/CLCMwlJftL2b9
         dZ92QvHMWDpTB9JoUu704KwyyXCezSCIp0l9j/Rt8wZ0x6ItJVqEbn8zMQzFWrnxVolA
         FzPe1PQm0LiOPS7mSeAtrzgut22kijbwYcPbOEwiHQaucz0ggp23VIz9RnANQwF2I9wn
         GjvFwen4Fro+/L3Q8EHXBgrUnuUsnXPABS6aTgG9LFZc3xzx5Aaeh1p+1Q3Ppm62Q7vP
         VtvA==
X-Forwarded-Encrypted: i=1; AL+hErG1b3rGF2+yYIwUPA19nf89dXEskAFV+7jXhYRataNnyJTpYrGmfEPlu73gMwyPIimpYqnEBA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8YSA0czXqRYXFV3/LylGypvJM30R9fgTB7eXa5tG8noA9GnSyZ
	4IAQ1+/4U6+HiYWcYZubsL9Ejb8nvnjk7PYKX1n75an4J1lG0E5WEV/zxE0Wr0d0BLJPPl+udar
	gDCROZW2a42+ZWkIfgA2++4yshNki9ulIXf+UN1B9
X-Gm-Gg: AZFdTZchN+b6pEn8R6plNYH6KOMo0iUGQpno+mWhWFnJSnPygPCo0mhWwl3YvXDXSh+
	1Ipy0zcUFYtgMwyIm30zMt2VpOktMcGPx8/p9ztENuc1f+/vgfN2ExzOIo+urf5HhBwSd3vMAll
	bYZxy/4wFct1P2/ePO40PVjYiDzUpsEEFU3BZze63zLRduljEUyXbw8uO0EJLZsBtxSDECe6LBU
	aQ23X+Jncie1xJsFdx7k4xvCdIty2qLyStECNk0VaUPzDZWvWYXKyejRdkzPGbB61Db/EY+MxtS
	iELFV+yT9adseE9SxQik2L01xCSg8qZ3xZxquVX5ou1Kd6nqzg9/DihRxDqdSrE0FUw28N0Izpf
	LoGLXvtnbfrVZn7LwK0Tn4dbCYqVeAedUQGTNzZw6qpQW3x2q09BZMRjE+mceC+aPdgrdaUg/QY
	wWADEED7vlmYmRj3i/wEom46JZBouQofxmew==
X-Received: by 2002:a05:622a:2487:b0:55e:36fa:2730 with SMTP id
 d75a77b69052e-55e36fa283bmr112611cf.31.1796332487908; Thu, 03 Dec 2026
 13:14:47 -0800 (PST)
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261120002311.394649-1-digonzal@google.com> <20261120002311.394649-3-digonzal@google.com>
 <aw2Gvmpwj90pM5Rm@google.com>
In-Reply-To: <aw2Gvmpwj90pM5Rm@google.com>
From: Danny Gonzalez <digonzal@google.com>
Date: Thu, 3 Dec 2026 13:14:37 -0800
X-Gm-Features: Aa3M54oYaoWIPf3ALja6ujm5RZNljFI3h-PeEJI-9M_b-pIkxl8iWh5ucc6627A
Message-ID: <CAH1CuA86jWbK+ZOX3TJHBc0jVew+Je4Pws2ZDtLofP9qQ9_=DA@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] PCI/ATS: Disable ATS when ACS TB is set upstream
To: Pranjal Shrivastava <praan@google.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
	Robin Murphy <robin.murphy@arm.com>, "Rafael J . Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, 
	Jason Gunthorpe <jgg@nvidia.com>, Nicolin Chen <nicolinc@nvidia.com>, 
	Lu Baolu <baolu.lu@linux.intel.com>, Kevin Tian <kevin.tian@intel.com>, decot@google.com, 
	sheenamo@google.com, linux-pci@vger.kernel.org, iommu@lists.linux.dev, 
	linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 6:23=E2=80=AFAM Pranjal Shrivastava <praan@google.c=
om> wrote:
>
> On Fri, Nov 20, 2026 at 12:23:11AM +0000, Danny Gonzalez wrote:
>
> Hi Danny,
>
> > Enabling ATS allows an endpoint to cache translations and initiate DMA
> > requests with Translated addresses, which an upstream bridge with ACS
> > Translation Blocking (PCI_ACS_TB) set will block as ACS Violations.
> > Because pci_enable_acs() preserves existing PCI_ACS_CTRL bits (e.g., fr=
om
> > firmware, a kexec kernel, or "pci=3Dconfig_acs=3D") without relaxing th=
em,
> > PCI_ACS_TB may remain set on upstream bridges.
> >
> > Update pci_ats_supported() to walk upstream bridges and return false if
> > any bridge has PCI_ACS_TB set, leaving the endpoint to use Untranslated
> > addresses. Ignore bridges whose config read fails or returns an error
> > response (PCI_POSSIBLE_ERROR()) so inaccessible bridges are not treated
> > as having PCI_ACS_TB set.
>
> As for this approach, could this be a one-time decision instead of a
> config read on every call? E.g. evaluate the upstream TB state once the
> endpoint is set up for DMA (after its bridges' ACS has been configured)
> and record it in a separate pci_dev flag, like the no_ats bit in David's
> quirk patch [1], rather than touching ats_cap, which is still needed to
> disable and save/restore ATS.
>
> I realize that's close to what v2 did from pci_dma_configure(), but
> callers already assume pci_ats_supported() doesn't change:
>
>  - arm-smmu-v3 sizes master->build_invs from it at probe but re-checks
>    it on every attach, so a false -> true flip (which ignoring read
>    errors now allows) makes arm_smmu_master_build_invs() hit
>    WARN_ON(num_invs >=3D max_invs) and the attach fails.
>
>  - vt-d, AMD and arm-smmu-v3 decide to use ATS before they enable it,
>    and WARN_ON(pci_enable_ats()) on the assumption that it can't fail.
>    pci_enable_ats() re-checks pci_ats_supported(), so a true -> false
>    flip in between trips those WARNs. My WARN_ON in pci_prepare_ats()
>    makes the same assumption [2]
>

Hello,

Yes, I think that would be similar to the v2 patch I sent out earlier.
I moved the check into pci_ats_supported() in v3 because of v2
feedback that adding a separate hook in pci_dma_configure() made the
control flow harder to understand for pci_ats_supported(). I do think
adding a separate pci_dev flag could help make the control flow easier
to understand instead of clearing ats_cap as I was doing before. I can
look at adding the flag as it does seem to simplify things overall.


> > Tested by booting a machine with an endpoint advertising the ATS Capabi=
lity
> > behind a Root Port with PCI_ACS_TB set; verified ATS is disabled and th=
e
> > system boots cleanly.
> >
> > Signed-off-by: Danny Gonzalez <digonzal@google.com>
> > ---
> >
> > v3:
> >  - Move the upstream ACS TB check back into pci_ats_supported(),
> >    dropping pci_ats_check_acs() and changes to pci-driver.c and pci.h
> >  - Read PCI_ACS_CTRL directly and check the return value and
> >    PCI_POSSIBLE_ERROR() so inaccessible bridges are not treated as
> >    having PCI_ACS_TB set
> >  - Remove the pci_warn_once() logging and separate helper function
> >
> > v2 (based on sashiko review):
> >  - Move the upstream ACS TB check from pci_ats_supported() into
> >    pci_ats_check_acs() called after pci_enable_acs()
> >  - Use pci_acs_enabled() instead of reading PCI_ACS_CTRL directly
> >
> >  drivers/pci/ats.c | 19 +++++++++++++++++++
> >  1 file changed, 19 insertions(+)
> >
> > diff --git a/drivers/pci/ats.c b/drivers/pci/ats.c
> > index 9cb23780093d..e3c78a575800 100644
> > --- a/drivers/pci/ats.c
> > +++ b/drivers/pci/ats.c
> > @@ -40,12 +40,31 @@ void pci_ats_init(struct pci_dev *dev)
> >   */
> >  bool pci_ats_supported(struct pci_dev *dev)
> >  {
> > +     struct pci_dev *bridge;
> > +
> >       if (!dev->ats_cap || dev->untrusted)
> >               return false;
> >
> >       if (dev->is_virtfn)
> >               return pci_ats_supported(pci_physfn(dev));
> >
> > +     /* Do not allow ATS if any upstream bridge blocks translation */
> > +     for (bridge =3D pci_upstream_bridge(dev); bridge;
> > +          bridge =3D pci_upstream_bridge(bridge)) {
>
> IIRC, Leon's patch [3] has a similar walk for P2P routes in p2pdma.c
> (see pci_p2pdma_path_blocks_translation()) which also handles the Intel
> SPT/UPT root ports' nonstandard ACS Control that a plain
> acs_cap + PCI_ACS_CTRL read misses. I think we could lift out the common
> logic and use it at both places?
>

Makes sense, I can work on adding a shared helper that also handles
the Intel SPT/UPT PCH root ports. I don't think the patch mentioned
has been merged into mainline yet so I don't think it is possible yet
for me to update the logic in pci_p2pdma_path_blocks_translation()
though.

Thanks,
Danny




> > +             u16 ctrl;
> > +             int ret;
> > +
> > +             if (!bridge->acs_cap)
> > +                     continue;
> > +             ret =3D pci_read_config_word(bridge,
> > +                                        bridge->acs_cap + PCI_ACS_CTRL=
,
> > +                                        &ctrl);
> > +             if (ret || PCI_POSSIBLE_ERROR(ctrl))
> > +                     continue;
> > +             if (ctrl & PCI_ACS_TB)
> > +                     return false;
> > +     }
> > +
> >       return true;
> >  }
> >  EXPORT_SYMBOL_GPL(pci_ats_supported);
> > --
> > 2.56.1.708.g77570a6a1d-goog
> >
>
> Thanks,
> Praan
>
> [1] https://lore.kernel.org/all/20261110003353.1824793-1-dmatlack@google.=
com/
> [2] https://lore.kernel.org/all/20261001233338.918408-2-praan@google.com/
> [3] https://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git/commit/?h=
=3Dnext&id=3D9469bccaa3526dc3896cd59d4f25093fa1ae9a65
